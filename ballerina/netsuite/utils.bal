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

import ballerina/http;
import ballerina/lang.regexp;
import ballerina/url;

const RECORD_PATH = "/services/rest/record/v1";
const QUERY_PATH = "/services/rest/query/v1/suiteql";
const ASYNC_PATH = "/services/rest/async/v1/job";
const SYSTEM_PATH = "/services/rest/system/v1";
const TOKEN_PATH = "/services/rest/auth/oauth2/v1/token";
const RESTLET_PATH = "/app/site/hosting/restlet.nl";

const EXTERNAL_ID_PREFIX = "eid:";
const MEDIA_JSON = "application/json";
const MEDIA_COLLECTION = "application/vnd.oracle.resource+json; type=collection";
const MEDIA_CREATE_FORM = "application/vnd.oracle.resource+json; type=create-form";
const MEDIA_EDIT_FORM = "application/vnd.oracle.resource+json; type=edit-form";
const MEDIA_SELECT_OPTIONS = "application/vnd.oracle.resource+json; type=select-options";

const HEADER_ACCEPT = "Accept";
const HEADER_PREFER = "Prefer";
const HEADER_IDEMPOTENCY_KEY = "X-NetSuite-Idempotency-Key";
const IDEMPOTENCY_ERROR_CODE = "IDEMPOTENCY_ERROR";
const HEADER_NAME_VALIDATION = "X-NetSuite-PropertyNameValidation";
const HEADER_VALUE_VALIDATION = "X-NetSuite-PropertyValueValidation";
const PREFER_ASYNC = "respond-async";
const PREFER_ASYNC_PARALLEL = "respond-async, batch-processing=\"parallel\"";
const PREFER_TRANSIENT = "transient";

// NetSuite accepts at most this many records in one batch request.
const MAX_BATCH_SIZE = 100;

final regexp:RegExp & readonly NAME_PATTERN = re `^[A-Za-z][A-Za-z0-9_]*$`;
final regexp:RegExp & readonly ACCOUNT_ID_PATTERN = re `^[A-Za-z0-9]+([_-][A-Za-z0-9]+)*$`;

// A query parameter as a name and value pair, both not encoded.
type QueryParam [string, string];

// Percent-encodes a value as RFC 3986 requires: every character other than the unreserved ones
// (letters, digits, `-`, `.`, `_`, `~`) is encoded, and a space becomes `%20`.
isolated function percentEncode(string value) returns string|Error {
    string|url:Error encoded = url:encode(value, "UTF-8");
    if encoded is url:Error {
        return error Error("Failed to percent-encode a value", encoded);
    }
    string result = re `\+`.replaceAll(encoded, "%20");
    result = re `\*`.replaceAll(result, "%2A");
    return re `%7E`.replaceAll(result, "~");
}

// Validates the name of a record type, since it becomes a part of the request path.
isolated function validateName(string name, string description) returns Error? {
    if !NAME_PATTERN.isFullMatch(name) {
        return error Error(string `Invalid ${description} '${name}': `
            + "it must start with a letter and contain only letters, digits and underscores");
    }
}

// Returns the path segment of a record ID: an internal ID, or an external ID that starts with `eid:`.
isolated function idSegment(string id) returns string|Error {
    string trimmed = id.trim();
    if trimmed == "" || trimmed == EXTERNAL_ID_PREFIX {
        return error Error("The record ID must not be empty");
    }
    if trimmed.startsWith(EXTERNAL_ID_PREFIX) {
        return EXTERNAL_ID_PREFIX + check percentEncode(trimmed.substring(EXTERNAL_ID_PREFIX.length()));
    }
    return percentEncode(trimmed);
}

// Returns the path segment of an external ID given with or without the `eid:` prefix.
isolated function externalIdSegment(string externalId) returns string|Error {
    string trimmed = externalId.trim();
    return idSegment(trimmed.startsWith(EXTERNAL_ID_PREFIX) ? trimmed : EXTERNAL_ID_PREFIX + trimmed);
}

// Builds the `name=value&...` query string of the given parameters.
isolated function buildQueryString(QueryParam[] params) returns string|Error {
    string[] pairs = [];
    foreach QueryParam [name, value] in params {
        pairs.push(string `${check percentEncode(name)}=${check percentEncode(value)}`);
    }
    return string:'join("&", ...pairs);
}

// Returns the host name form of an account ID: `1234567_SB1` becomes `1234567-sb1`.
isolated function accountHost(string accountId) returns string|Error {
    string trimmed = accountId.trim();
    if !ACCOUNT_ID_PATTERN.isFullMatch(trimmed) {
        return error Error(string `Invalid account ID '${accountId}'`);
    }
    return re `_`.replaceAll(trimmed.toLowerAscii(), "-");
}

// Returns the realm form of an account ID: `1234567-sb1` becomes `1234567_SB1`.
isolated function accountRealm(string accountId) returns string {
    return re `-`.replaceAll(accountId.trim().toUpperAscii(), "_");
}

// Removes the trailing slashes of a base URL.
isolated function trimBaseUrl(string baseUrl) returns string {
    string result = baseUrl.trim();
    while result.endsWith("/") {
        result = result.substring(0, result.length() - 1);
    }
    return result;
}

// Returns the last path segment of a URL or path, ignoring a query string and trailing slashes.
isolated function lastPathSegment(string location) returns string {
    string path = location;
    int? queryIndex = path.indexOf("?");
    if queryIndex is int {
        path = path.substring(0, queryIndex);
    }
    while path.endsWith("/") {
        path = path.substring(0, path.length() - 1);
    }
    int? slashIndex = path.lastIndexOf("/");
    return slashIndex is int ? path.substring(slashIndex + 1) : path;
}

// Returns the JSON payload of a response, or `()` when the response has no body.
isolated function readJson(http:Response response) returns json|Error {
    string|http:ClientError text = response.getTextPayload();
    if text is http:NoContentError {
        // A response without a body, such as a 204
        return ();
    }
    if text is http:ClientError {
        return error Error(string `Failed to read the response of NetSuite: ${text.message()}`, text);
    }
    if text.trim() == "" {
        return ();
    }
    json|error payload = text.fromJsonString();
    if payload is error {
        return error Error("NetSuite returned a response that is not valid JSON", payload);
    }
    return payload;
}

// Returns the payload of a response as JSON if it is JSON, as text otherwise, or `()` when there is no body.
isolated function readJsonOrText(http:Response response) returns json|Error {
    string|http:ClientError text = response.getTextPayload();
    if text is http:NoContentError {
        return ();
    }
    if text is http:ClientError {
        return error Error(string `Failed to read the response of NetSuite: ${text.message()}`, text);
    }
    if text.trim() == "" {
        return ();
    }
    json|error payload = text.fromJsonString();
    return payload is error ? text : payload;
}

// Builds the error of an unsuccessful response.
// Whether NetSuite refused the request because the access token is invalid or expired (RFC 6750). NetSuite
// reports this in the `WWW-Authenticate` header, with the status code 400 or 401.
isolated function isInvalidTokenResponse(http:Response response) returns boolean {
    if response.statusCode != http:STATUS_UNAUTHORIZED && response.statusCode != http:STATUS_BAD_REQUEST {
        return false;
    }
    string|http:HeaderNotFoundError challenge = response.getHeader("WWW-Authenticate");
    return challenge is string && challenge.includes("invalid_token");
}

isolated function toApiError(http:Response response) returns ApiError {
    string|http:ClientError text = response.getTextPayload();
    json body = ();
    if text is string && text.trim() != "" {
        json|error parsed = text.fromJsonString();
        body = parsed is error ? text : parsed;
    }
    ApiErrorDetails details = {statusCode: response.statusCode, errorDetails: [], body};
    string[] messages = [];
    if body is map<json> {
        json title = body["title"];
        if title is string {
            details.title = title;
        }
        json errorDetails = body["o:errorDetails"];
        if errorDetails is json[] {
            foreach json item in errorDetails {
                if item is map<json> {
                    ErrorDetail detail = toErrorDetail(item);
                    details.errorDetails.push(detail);
                    string? text1 = detail.detail;
                    string? code = detail.errorCode;
                    if text1 is string {
                        messages.push(code is string ? string `${text1} (${code})` : text1);
                    } else if code is string {
                        messages.push(code);
                    }
                }
            }
        }
        // The token endpoint reports errors in the OAuth 2.0 format
        json oauthError = body["error"];
        if oauthError is string {
            json description = body["error_description"];
            messages.push(description is string ? string `${oauthError}: ${description}` : oauthError);
        }
    } else if body is string {
        messages.push(body.length() > 300 ? body.substring(0, 300) : body);
    }
    string? title = details.title;
    string message = string `NetSuite returned HTTP ${response.statusCode}`
        + (title is string ? string ` ${title}` : "")
        + (messages.length() > 0 ? string `: ${string:'join("; ", ...messages)}` : "");
    string|http:HeaderNotFoundError locationHeader = response.getHeader(http:LOCATION);
    string? location = locationHeader is string && locationHeader.trim() != "" ? locationHeader : ();
    // An optional field of the error detail is set only when it has a value
    if title is string && location is string {
        return error ApiError(message, statusCode = details.statusCode, title = title,
            errorDetails = details.errorDetails, body = body, location = location);
    }
    if title is string {
        return error ApiError(message, statusCode = details.statusCode, title = title,
            errorDetails = details.errorDetails, body = body);
    }
    if location is string {
        return error ApiError(message, statusCode = details.statusCode, errorDetails = details.errorDetails,
            body = body, location = location);
    }
    return error ApiError(message, statusCode = details.statusCode, errorDetails = details.errorDetails,
        body = body);
}

isolated function toErrorDetail(map<json> item) returns ErrorDetail {
    ErrorDetail detail = {};
    json value = item["detail"];
    if value is string {
        detail.detail = value;
    }
    value = item["o:errorCode"];
    if value is string {
        detail.errorCode = value;
    }
    value = item["o:errorPath"];
    if value is string {
        detail.errorPath = value;
    }
    value = item["o:urlPath"];
    if value is string {
        detail.urlPath = value;
    }
    value = item["o:errorHeader"];
    if value is string {
        detail.errorHeader = value;
    }
    value = item["o:errorQueryParam"];
    if value is string {
        detail.errorQueryParam = value;
    }
    return detail;
}
