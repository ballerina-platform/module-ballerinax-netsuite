// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/crypto;
import ballerina/http;
import ballerina/lang.array;
import ballerina/url;

const MOCK_PORT = 9595;
const MOCK_URL = "http://localhost:9595";
const MOCK_ACCOUNT_ID = "1234567_SB1";
// The URLs of the account, which the client signs also when it sends the requests to another URL
const MOCK_ACCOUNT_SERVICE_URL = "https://1234567-sb1.suitetalk.api.netsuite.com";
const MOCK_ACCOUNT_RESTLET_URL = "https://1234567-sb1.restlets.api.netsuite.com";
const MOCK_CLIENT_ID = "mock-client-id";
const MOCK_CERTIFICATE_ID = "mock-certificate-id";
const PRIVATE_KEY_PATH = "tests/resources/private.key";
const ENCRYPTED_PRIVATE_KEY_PATH = "tests/resources/private-encrypted.key";
const ENCRYPTED_PRIVATE_KEY_PASSWORD = "changeit";
const PUBLIC_CERT_PATH = "tests/resources/public.crt";

final TokenBasedAuthConfig & readonly mockTbaConfig = {
    consumerKey: "mock-consumer-key",
    consumerSecret: "mock consumer/secret",
    tokenId: "mock-token-id",
    tokenSecret: "mock+token&secret"
};

// A request that the mock service received.
type ReceivedRequest record {|
    string method;
    // Path and query string exactly as they were sent
    string rawPath;
    string path;
    map<string> headers;
    json body;
|};

// State of the mock service that the tests read and change.
isolated class MockState {
    private ReceivedRequest[] requests = [];
    private int tokenRequests = 0;
    private string validToken = "";
    private boolean expireToken = false;
    private string[] tokenScopes = [];

    isolated function reset() {
        lock {
            self.requests = [];
        }
    }

    isolated function addRequest(ReceivedRequest request) {
        lock {
            self.requests.push(request.clone());
        }
    }

    isolated function lastRequest() returns ReceivedRequest {
        lock {
            return self.requests[self.requests.length() - 1].clone();
        }
    }

    isolated function requestCount() returns int {
        lock {
            return self.requests.length();
        }
    }

    isolated function issueToken(string[] scopes) returns string {
        lock {
            self.tokenRequests += 1;
            self.validToken = string `mock-access-token-${self.tokenRequests}`;
            self.expireToken = false;
            self.tokenScopes = scopes.clone();
            return self.validToken;
        }
    }

    isolated function tokenRequestCount() returns int {
        lock {
            return self.tokenRequests;
        }
    }

    isolated function lastTokenScopes() returns string[] {
        lock {
            return self.tokenScopes.clone();
        }
    }

    // Makes the mock service reject the current access token, as NetSuite does when a token expires.
    isolated function expireCurrentToken() {
        lock {
            self.expireToken = true;
        }
    }

    isolated function isValidToken(string token) returns boolean {
        lock {
            if self.expireToken {
                self.validToken = "";
                self.expireToken = false;
            }
            return self.validToken != "" && token == self.validToken;
        }
    }
}

final MockState mockState = new;

listener http:Listener mockListener = new (MOCK_PORT);

service / on mockListener {

    isolated resource function default [string... segments](http:Request request) returns http:Response|error {
        string rawPath = request.rawPath;
        int? queryIndex = rawPath.indexOf("?");
        string path = queryIndex is int ? rawPath.substring(0, queryIndex) : rawPath;
        string method = request.method;

        if path == TOKEN_PATH {
            return handleTokenRequest(request);
        }

        http:Response? unauthorized = check authorize(request, method, path, rawPath);
        if unauthorized is http:Response {
            return unauthorized;
        }

        string|http:ClientError text = request.getTextPayload();
        json body = ();
        if text is string && text.trim() != "" {
            json|error parsed = text.fromJsonString();
            body = parsed is error ? text : parsed;
        }
        map<string> headers = {};
        foreach string name in ["Prefer", "Accept", "Content-Type", "X-NetSuite-Idempotency-Key",
            "X-NetSuite-PropertyNameValidation", "X-NetSuite-PropertyValueValidation", "Authorization"] {
            string|http:HeaderNotFoundError value = request.getHeader(name);
            if value is string {
                headers[name] = value;
            }
        }
        mockState.addRequest({method, rawPath, path, headers, body});

        if path == RESTLET_PATH {
            return handleRestlet(request, method, body);
        }
        if path.startsWith(RECORD_PATH + "/metadata-catalog") {
            return handleMetadata(request, segments);
        }
        if path.startsWith(RECORD_PATH + "/") {
            return handleRecord(request, method, segments.slice(4), body);
        }
        if path == QUERY_PATH {
            return handleSuiteQl(request, body);
        }
        if path.startsWith(ASYNC_PATH + "/") {
            return handleAsync(segments.slice(5));
        }
        if path == SYSTEM_PATH + "/serverTime" {
            return jsonResponse(200, {serverTime: "2026-03-26T16:21:00.000Z"});
        }
        if path == SYSTEM_PATH + "/governanceLimits" {
            return jsonResponse(200, {
                accountConcurrencyLimit: 5,
                accountUnallocatedConcurrencyLimit: 3,
                integrationConcurrencyLimit: 2,
                integrationLimitType: "integrationSpecific"
            });
        }
        return errorResponse(404, "Not Found", "The requested resource does not exist.", "NONEXISTENT_URL");
    }
}

// Issues an access token if the client assertion is a valid PS256 JWT of the test certificate.
isolated function handleTokenRequest(http:Request request) returns http:Response|error {
    if request.method != "POST" || !request.getContentType().startsWith("application/x-www-form-urlencoded") {
        return oauthErrorResponse("invalid_request");
    }
    map<string> form = {};
    foreach string pair in re `&`.split(check request.getTextPayload()) {
        int? index = pair.indexOf("=");
        if index is int {
            form[pair.substring(0, index)] = check url:decode(pair.substring(index + 1), "UTF-8");
        }
    }
    if form["grant_type"] != "client_credentials" || form["client_assertion_type"] != CLIENT_ASSERTION_TYPE {
        return oauthErrorResponse("invalid_request");
    }
    string assertion = form["client_assertion"] ?: "";
    string[] parts = re `\.`.split(assertion);
    if parts.length() != 3 {
        return oauthErrorResponse("invalid_request");
    }
    map<json> header = check (check string:fromBytes(check base64UrlDecode(parts[0]))).fromJsonStringWithType();
    map<json> claims = check (check string:fromBytes(check base64UrlDecode(parts[1]))).fromJsonStringWithType();
    if header["typ"] != "JWT" || header["alg"] != "PS256" || header["kid"] != MOCK_CERTIFICATE_ID {
        return oauthErrorResponse("invalid_request");
    }
    json iat = claims["iat"];
    json exp = claims["exp"];
    json scope = claims["scope"];
    if claims["iss"] != MOCK_CLIENT_ID || claims["aud"] != MOCK_ACCOUNT_SERVICE_URL + TOKEN_PATH || iat !is int || exp !is int
            || exp - iat <= 0 || exp - iat >= 3600 || scope !is json[] || scope.length() == 0 {
        return oauthErrorResponse("invalid_request");
    }
    crypto:PublicKey publicKey = check crypto:decodeRsaPublicKeyFromCertFile(PUBLIC_CERT_PATH);
    boolean valid = check crypto:verifyRsaSsaPss256Signature((parts[0] + "." + parts[1]).toBytes(),
        check base64UrlDecode(parts[2]), publicKey);
    if !valid {
        return oauthErrorResponse("invalid_grant");
    }
    string[] scopes = from json item in scope
        select item.toString();
    return jsonResponse(200, {access_token: mockState.issueToken(scopes), expires_in: 3600, token_type: "Bearer"});
}

isolated function base64UrlDecode(string value) returns byte[]|error {
    string standard = re `-`.replaceAll(value, "+");
    standard = re `_`.replaceAll(standard, "/");
    while standard.length() % 4 != 0 {
        standard += "=";
    }
    return array:fromBase64(standard);
}

// Returns a 401 response unless the request carries the current access token or a valid OAuth 1.0 signature.
isolated function authorize(http:Request request, string method, string path, string rawPath)
        returns http:Response|error? {
    string|http:HeaderNotFoundError authorization = request.getHeader("Authorization");
    if authorization is string && authorization.startsWith("Bearer ") {
        if mockState.isValidToken(authorization.substring(7)) {
            return;
        }
        http:Response rejected = errorResponse(401, "Unauthorized", "Invalid login attempt.", "INVALID_LOGIN");
        rejected.setHeader("WWW-Authenticate",
            string `Bearer realm="${MOCK_ACCOUNT_ID}", error="invalid_token", error_description="Invalid login attempt."`);
        return rejected;
    } else if authorization is string && authorization.startsWith("OAuth ") {
        string nonce = headerParam(authorization, "oauth_nonce");
        string timestamp = headerParam(authorization, "oauth_timestamp");
        [string, string][] queryParams = [];
        int? queryIndex = rawPath.indexOf("?");
        if queryIndex is int {
            foreach string pair in re `&`.split(rawPath.substring(queryIndex + 1)) {
                int? index = pair.indexOf("=");
                if index is int {
                    queryParams.push([
                        check url:decode(pair.substring(0, index), "UTF-8"),
                        check url:decode(pair.substring(index + 1), "UTF-8")
                    ]);
                }
            }
        }
        string expected = check buildTbaAuthorization(mockTbaConfig, MOCK_ACCOUNT_ID, method,
            (path.startsWith("/app/site/hosting/") ? MOCK_ACCOUNT_RESTLET_URL : MOCK_ACCOUNT_SERVICE_URL) + path,
            queryParams, nonce, timestamp);
        if nonce != "" && timestamp != "" && authorization == expected {
            return;
        }
    }
    return errorResponse(401, "Unauthorized", "Invalid login attempt.", "INVALID_LOGIN");
}

isolated function headerParam(string header, string name) returns string {
    string prefix = name + "=\"";
    int? startIndex = header.indexOf(prefix);
    if startIndex is () {
        return "";
    }
    int valueStart = startIndex + prefix.length();
    int? valueEnd = header.indexOf("\"", valueStart);
    return valueEnd is int ? header.substring(valueStart, valueEnd) : "";
}

isolated function handleMetadata(http:Request request, string[] segments) returns http:Response|error {
    string accept = check request.getHeader("Accept");
    if segments.length() == 5 {
        return jsonResponse(200, {
            items: [
                {name: "customer", links: [{rel: "canonical", href: MOCK_URL + RECORD_PATH + "/metadata-catalog/customer"}]},
                {name: "salesorder", links: []},
                {name: "customrecord_project_risk", links: []}
            ],
            links: [{rel: "canonical", href: MOCK_URL + RECORD_PATH + "/metadata-catalog/"}]
        });
    }
    string recordType = segments[5];
    if accept == "application/swagger+json" {
        return jsonResponse(200, {openapi: "3.0.1", paths: {[string `/${recordType}`]: {}}});
    }
    if accept == "application/schema+json" {
        return jsonResponse(200, {'type: "object", properties: {companyName: {'type: "string"}}});
    }
    return errorResponse(406, "Not Acceptable", "Unsupported media type.", "INVALID_HEADER");
}

// Handles the requests below `/services/rest/record/v1/`. `segments` starts with the record type.
isolated function handleRecord(http:Request request, string method, string[] segments, json body)
        returns http:Response|error {
    string recordType = segments[0];
    string recordUrl = string `${MOCK_URL}${RECORD_PATH}/${recordType}`;
    string accept = request.hasHeader("Accept") ? check request.getHeader("Accept") : "";
    string prefer = request.hasHeader("Prefer") ? check request.getHeader("Prefer") : "";
    string contentType = request.getContentType();
    if recordType == "unknownType" {
        return errorResponse(404, "Not Found", "Record type 'unknownType' does not exist.", "NONEXISTENT_RECORD_TYPE");
    }

    if segments.length() == 1 {
        boolean isBatch = contentType.includes("type=collection") || request.getQueryParamValue("ids") is string;
        if isBatch {
            if !prefer.startsWith("respond-async") {
                return errorResponse(400, "Bad Request", "Batch operations must be asynchronous.", "INVALID_HEADER");
            }
            if method == "GET" && request.getQueryParamValue("expandRecords") != "true" {
                return errorResponse(400, "Bad Request", "expandRecords is required.", "INVALID_PARAMETER");
            }
            if method != "GET" && method != "DELETE" && (body !is map<json> || body["items"] !is json[]) {
                return errorResponse(400, "Bad Request", "The items array is required.", "INVALID_CONTENT");
            }
            if request.hasHeader("X-NetSuite-Idempotency-Key")
                && check request.getHeader("X-NetSuite-Idempotency-Key") == "already-used-key" {
                // NetSuite does not start a second job for a key that it has seen
                http:Response duplicate = errorResponse(400, "Conflict", "A job with the given idempotency key "
                    + "was already submitted. See the \"Location\" header for a link to the previously "
                    + "submitted job.", "IDEMPOTENCY_ERROR");
                duplicate.setHeader("Location", ASYNC_PATH + "/55");
                return duplicate;
            }
            http:Response response = new;
            response.statusCode = 202;
            response.setHeader("Preference-Applied", "respond-async");
            response.setHeader("Location", ASYNC_PATH + "/77");
            return response;
        }
        if method == "GET" {
            int offset = check int:fromString(request.getQueryParamValue("offset") ?: "0");
            return jsonResponse(200, {
                links: [{rel: "self", href: recordUrl}],
                count: 2,
                hasMore: false,
                offset,
                totalResults: 2,
                items: [
                    {links: [{rel: "self", href: recordUrl + "/101"}], id: "101"},
                    {links: [{rel: "self", href: recordUrl + "/102"}], id: "102"}
                ]
            });
        }
        if method == "POST" {
            if accept.includes("type=create-form") {
                return jsonResponse(200, {entityStatus: {id: "13", refName: "CUSTOMER-Closed Won"}, isInactive: false,
                    received: body});
            }
            if accept.includes("type=select-options") {
                return jsonResponse(200, selectOptions());
            }
            if body is map<json> && body["companyName"] == "" {
                return errorResponse(400, "Bad Request",
                    "Error while accessing a resource. Please enter value(s) for: Company Name.", "USER_ERROR",
                    "companyName");
            }
            http:Response response = new;
            response.statusCode = 204;
            response.setHeader("Location", recordUrl + "/647");
            return response;
        }
        return errorResponse(405, "Method Not Allowed", "Method not allowed.", "INVALID_METHOD");
    }

    string id = segments[1];
    if segments.length() == 2 {
        if method == "GET" {
            if id == "999" {
                return errorResponse(404, "Not Found",
                    "The record instance does not exist. Provide a valid record instance ID.", "NONEXISTENT_ID");
            }
            return jsonResponse(200, sampleCustomer(id, recordUrl));
        }
        if method == "PATCH" {
            if accept.includes("type=edit-form") {
                return jsonResponse(200, {id, companyName: "Glenrock General Hospital", received: body});
            }
            if accept.includes("type=select-options") {
                return jsonResponse(200, selectOptions());
            }
            return emptyResponse(204);
        }
        if method == "PUT" {
            if !id.startsWith("eid:") {
                return errorResponse(400, "Bad Request", "Upsert requires an external ID.", "INVALID_ID");
            }
            http:Response response = new;
            response.statusCode = 204;
            response.setHeader("Location", recordUrl + "/648");
            return response;
        }
        if method == "DELETE" {
            return emptyResponse(204);
        }
        return errorResponse(405, "Method Not Allowed", "Method not allowed.", "INVALID_METHOD");
    }

    string action = segments[2];
    if method == "POST" && action == "!transform" && segments.length() == 4 {
        string targetType = segments[3];
        if accept.includes("type=create-form") {
            return jsonResponse(200, {createdFrom: {id}, recordType: targetType, received: body});
        }
        http:Response response = new;
        response.statusCode = 204;
        // NetSuite does not document a Location header for a transformation, so cover both cases
        if targetType == "invoice" {
            response.setHeader("Location", string `${MOCK_URL}${RECORD_PATH}/${targetType}/801`);
        }
        return response;
    }
    if method == "POST" && (action == "!attach" || action == "!detach") && segments.length() == 5 {
        return emptyResponse(204);
    }
    return errorResponse(404, "Not Found", "The requested resource does not exist.", "NONEXISTENT_URL");
}

isolated function sampleCustomer(string id, string recordUrl) returns map<json> {
    return {
        links: [{rel: "self", href: string `${recordUrl}/${id}`}],
        id: id.startsWith("eid:") ? "647" : id,
        companyName: "Glenrock General Hospital",
        email: "alan.smith@example.com",
        externalId: id.startsWith("eid:") ? id.substring(4) : (),
        isInactive: false,
        isPerson: false,
        balance: 1250.75,
        dateCreated: "2026-01-15T08:30:00Z",
        fax: (),
        entityStatus: {links: [], id: "13", refName: "CUSTOMER-Closed Won"},
        subsidiary: {links: [], id: "1", refName: "Parent Company"},
        addressBook: {links: [{rel: "self", href: string `${recordUrl}/${id}/addressBook`}]},
        custentity_loyalty_tier: "Gold"
    };
}

isolated function selectOptions() returns map<json> {
    return {
        _selectOptions: {
            entityStatus: {
                links: [],
                count: 2,
                hasMore: false,
                offset: 0,
                totalResults: 2,
                items: [{id: "13", refName: "CUSTOMER-Closed Won"}, {id: "6", refName: "LEAD-Unqualified"}]
            }
        }
    };
}

// Returns pages of five rows, and fails a query that selects from the table `missing`.
isolated function handleSuiteQl(http:Request request, json body) returns http:Response|error {
    if !request.hasHeader("Prefer") || check request.getHeader("Prefer") != "transient" {
        return errorResponse(400, "Bad Request", "The Prefer: transient header is required.", "INVALID_HEADER");
    }
    if body !is map<json> || body["q"] !is string {
        return errorResponse(400, "Bad Request", "The query is required.", "INVALID_CONTENT");
    }
    string query = <string>body["q"];
    if query.includes("missing") {
        return errorResponse(400, "Bad Request",
            "Invalid search query. Detailed unprocessed description follows. Search error occurred: Record 'missing' was not found.",
            "INVALID_PARAMETER");
    }
    int total = query.includes("emptytable") ? 0 : 5;
    int 'limit = check int:fromString(request.getQueryParamValue("limit") ?: "1000");
    int offset = check int:fromString(request.getQueryParamValue("offset") ?: "0");
    json[] items = [];
    int index = offset;
    while index < total && index < offset + 'limit {
        items.push({links: [], id: (index + 1).toString(), companyname: string `Customer ${index + 1}`});
        index += 1;
    }
    return jsonResponse(200, {
        links: [],
        count: items.length(),
        hasMore: offset + 'limit < total,
        items,
        offset,
        totalResults: total
    });
}

// Handles the requests below `/services/rest/async/v1/job/`. `segments` starts with the job ID.
isolated function handleAsync(string[] segments) returns http:Response|error {
    string jobId = segments[0];
    string jobUrl = string `${MOCK_URL}${ASYNC_PATH}/${jobId}`;
    if jobId == "404" {
        return errorResponse(404, "Not Found", "The job does not exist.", "NONEXISTENT_ID");
    }
    if segments.length() == 1 {
        return jsonResponse(200, {
            links: [{rel: "self", href: jobUrl}],
            completed: jobId != "78",
            id: jobId,
            progress: jobId != "78" ? "succeeded" : "pending",
            task: {links: [{rel: "self", href: jobUrl + "/task"}]}
        });
    }
    if segments.length() == 2 {
        return jsonResponse(200, {
            links: [{rel: "self", href: jobUrl + "/task"}],
            count: 2,
            hasMore: false,
            offset: 0,
            totalResults: 2,
            items: [
                {links: [{rel: "request", href: MOCK_URL + RECORD_PATH + "/customer"}, {rel: "self", href: jobUrl + "/task/1"}]},
                {links: [{rel: "request", href: MOCK_URL + RECORD_PATH + "/customer"}, {rel: "self", href: jobUrl + "/task/2"}]}
            ]
        });
    }
    string taskId = segments[2];
    if segments.length() == 3 {
        return jsonResponse(200, {
            links: [{rel: "related", href: string `${jobUrl}/task/${taskId}/result`}, {rel: "self", href: string `${jobUrl}/task/${taskId}`}],
            completed: true,
            endTime: "2026-12-09T12:04:40Z",
            id: taskId,
            progress: "succeeded",
            startTime: "2026-12-09T12:04:28Z"
        });
    }
    if taskId == "2" {
        // The result of a task whose request returns no body, such as a create
        return emptyResponse(204);
    }
    return jsonResponse(200, {companyName: "Glenrock General Hospital", email: "alan.smith@example.com"});
}

isolated function handleRestlet(http:Request request, string method, json body) returns http:Response|error {
    string script = request.getQueryParamValue("script") ?: "";
    string deploy = request.getQueryParamValue("deploy") ?: "";
    if script == "customscript_text" {
        http:Response response = new;
        response.setTextPayload("plain text reply", "text/plain");
        return response;
    }
    if script == "customscript_empty" {
        return emptyResponse(200);
    }
    if script == "customscript_fail" {
        return jsonResponse(400, {'error: {code: "SSS_MISSING_REQD_ARGUMENT", message: "orderId is required"}});
    }
    return jsonResponse(200, {method, script, deploy, 'order: request.getQueryParamValue("order"), received: body});
}

isolated function jsonResponse(int statusCode, json payload) returns http:Response {
    http:Response response = new;
    response.statusCode = statusCode;
    response.setJsonPayload(payload);
    return response;
}

isolated function emptyResponse(int statusCode) returns http:Response {
    http:Response response = new;
    response.statusCode = statusCode;
    return response;
}

isolated function errorResponse(int statusCode, string title, string detail, string errorCode,
        string? errorPath = ()) returns http:Response {
    map<json> errorDetail = {detail, "o:errorCode": errorCode};
    if errorPath is string {
        errorDetail["o:errorPath"] = errorPath;
    }
    http:Response response = new;
    response.statusCode = statusCode;
    response.setJsonPayload({
        'type: "https://www.rfc-editor.org/rfc/rfc9110.html#section-15.5.1",
        title,
        status: statusCode,
        "o:errorDetails": [errorDetail]
    });
    return response;
}

isolated function oauthErrorResponse(string code) returns http:Response {
    return jsonResponse(400, {'error: code});
}
