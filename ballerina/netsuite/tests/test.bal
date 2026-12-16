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
import ballerina/io;
import ballerina/test;

final Client oauthClient = check new ({
    accountId: MOCK_ACCOUNT_ID,
    serviceUrl: MOCK_URL,
    restletUrl: MOCK_URL,
    auth: {
        clientId: MOCK_CLIENT_ID,
        certificateId: MOCK_CERTIFICATE_ID,
        privateKey: {path: PRIVATE_KEY_PATH},
        scopes: [REST_WEBSERVICES, RESTLETS]
    }
});

final Client tbaClient = check new ({
    accountId: MOCK_ACCOUNT_ID,
    serviceUrl: MOCK_URL,
    restletUrl: MOCK_URL,
    auth: mockTbaConfig
});

// ---------------------------------------------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["unit"]}
function testPercentEncode() returns error? {
    test:assertEquals(check percentEncode("abcXYZ019-._~"), "abcXYZ019-._~");
    test:assertEquals(check percentEncode("a b"), "a%20b");
    test:assertEquals(check percentEncode("a+b*c"), "a%2Bb%2Ac");
    test:assertEquals(check percentEncode("email START_WITH \"info\""), "email%20START_WITH%20%22info%22");
    test:assertEquals(check percentEncode("a/b?c=d&e"), "a%2Fb%3Fc%3Dd%26e");
    test:assertEquals(check percentEncode("é"), "%C3%A9");
}

@test:Config {groups: ["unit"]}
function testAccountIdForms() returns error? {
    test:assertEquals(check accountHost("1234567"), "1234567");
    test:assertEquals(check accountHost("1234567_SB1"), "1234567-sb1");
    test:assertEquals(check accountHost(" 1234567-sb1 "), "1234567-sb1");
    test:assertEquals(check accountHost("TSTDRV1234567"), "tstdrv1234567");
    test:assertEquals(accountRealm("1234567-sb1"), "1234567_SB1");
    test:assertEquals(accountRealm("1234567_SB1"), "1234567_SB1");
    test:assertEquals(accountRealm("1234567"), "1234567");
    test:assertTrue(accountHost("1234567.evil.example/") is Error);
    test:assertTrue(accountHost("") is Error);
}

@test:Config {groups: ["unit"]}
function testIdSegments() returns error? {
    test:assertEquals(check idSegment("647"), "647");
    test:assertEquals(check idSegment(" 647 "), "647");
    test:assertEquals(check idSegment("eid:CID-002_A"), "eid:CID-002_A");
    test:assertEquals(check idSegment("eid:a b/c"), "eid:a%20b%2Fc");
    test:assertEquals(check idSegment("../customer"), "..%2Fcustomer");
    test:assertEquals(check externalIdSegment("CID002"), "eid:CID002");
    test:assertEquals(check externalIdSegment("eid:CID002"), "eid:CID002");
    test:assertTrue(idSegment("") is Error);
    test:assertTrue(idSegment("eid:") is Error);
    test:assertTrue(externalIdSegment(" ") is Error);
}

@test:Config {groups: ["unit"]}
function testLastPathSegment() {
    test:assertEquals(lastPathSegment("https://demo123.suitetalk.api.netsuite.com/services/rest/record/v1/customer/647"), "647");
    test:assertEquals(lastPathSegment("/services/rest/async/v1/job/123456"), "123456");
    test:assertEquals(lastPathSegment("/services/rest/async/v1/job/123456/"), "123456");
    test:assertEquals(lastPathSegment("/services/rest/record/v1/customer/647?fields=a"), "647");
}

@test:Config {groups: ["unit"]}
function testBase64UrlEncode() {
    // 0xfb 0xff 0xfe is "+//+" in base64
    test:assertEquals(base64UrlEncode([251, 255, 254]), "-__-");
    test:assertEquals(base64UrlEncode("a".toBytes()), "YQ");
    test:assertEquals(base64UrlEncode("ab".toBytes()), "YWI");
}

// The expected signature was computed with an independent implementation of RFC 5849 (Python `hmac`, `hashlib`
// and `urllib.parse.quote`) for the same input.
@test:Config {groups: ["unit"]}
function testTbaSignatureAgainstReference() returns error? {
    TokenBasedAuthConfig config = {
        consumerKey: "consumer-key-1",
        consumerSecret: "consumer secret/1",
        tokenId: "token-id-1",
        tokenSecret: "token+secret&1"
    };
    string header = check buildTbaAuthorization(config, "1234567_SB1", "get",
        "HTTPS://1234567-SB1.suitetalk.api.netsuite.com/services/rest/record/v1/customer",
        [["q", "email START_WITH \"info\""], ["limit", "10"]], "abc123NONCE", "1765000000");
    test:assertEquals(header, "OAuth realm=\"1234567_SB1\",oauth_consumer_key=\"consumer-key-1\""
        + ",oauth_token=\"token-id-1\",oauth_signature_method=\"HMAC-SHA256\",oauth_timestamp=\"1765000000\""
        + ",oauth_nonce=\"abc123NONCE\",oauth_version=\"1.0\""
        + ",oauth_signature=\"mjIpmst2aK4KgsBOwv7%2FdsCQfDZrvSWOIwWkvh7CXOY%3D\"");
}

@test:Config {groups: ["unit"]}
function testNormalizeUrl() {
    test:assertEquals(normalizeUrl("HTTPS://1234567-SB1.SuiteTalk.api.netsuite.com/services/rest/record/v1/salesOrder/eid:AbC"),
        "https://1234567-sb1.suitetalk.api.netsuite.com/services/rest/record/v1/salesOrder/eid:AbC");
    test:assertEquals(normalizeUrl("HTTP://LOCALHOST:9595"), "http://localhost:9595");
}

@test:Config {groups: ["unit"]}
function testClientAssertion() returns error? {
    OAuth2ClientCredentialsConfig config = {
        clientId: "client-1",
        certificateId: "certificate-1",
        privateKey: {path: PRIVATE_KEY_PATH},
        scopes: [REST_WEBSERVICES, RESTLETS]
    };
    string audience = "https://1234567.suitetalk.api.netsuite.com/services/rest/auth/oauth2/v1/token";
    string assertion = check buildClientAssertion(config, audience, 1765000000);
    string[] parts = re `\.`.split(assertion);
    test:assertEquals(parts.length(), 3);
    test:assertFalse(assertion.includes("=") || assertion.includes("+") || assertion.includes("/"));
    map<json> header = check (check string:fromBytes(check base64UrlDecode(parts[0]))).fromJsonStringWithType();
    test:assertEquals(header, {typ: "JWT", alg: "PS256", kid: "certificate-1"});
    map<json> claims = check (check string:fromBytes(check base64UrlDecode(parts[1]))).fromJsonStringWithType();
    test:assertEquals(claims["iss"], "client-1");
    test:assertEquals(claims["scope"], ["rest_webservices", "restlets"]);
    test:assertEquals(claims["aud"], audience);
    test:assertEquals(claims["iat"], 1765000000);
    test:assertEquals(claims["exp"], 1765000600);
    test:assertTrue(claims["jti"] is string);
    crypto:PublicKey publicKey = check crypto:decodeRsaPublicKeyFromCertFile(PUBLIC_CERT_PATH);
    test:assertTrue(check crypto:verifyRsaSsaPss256Signature((parts[0] + "." + parts[1]).toBytes(),
        check base64UrlDecode(parts[2]), publicKey));
}

@test:Config {groups: ["unit"]}
function testPrivateKeyForms() returns error? {
    string audience = "https://1234567.suitetalk.api.netsuite.com/services/rest/auth/oauth2/v1/token";
    string pem = check io:fileReadString(PRIVATE_KEY_PATH);
    string fromContent = check buildClientAssertion({clientId: "c", certificateId: "k", privateKey: {content: pem}},
        audience, 1765000000);
    test:assertEquals(re `\.`.split(fromContent).length(), 3);
    string fromEncryptedFile = check buildClientAssertion({
        clientId: "c",
        certificateId: "k",
        privateKey: {path: ENCRYPTED_PRIVATE_KEY_PATH, password: ENCRYPTED_PRIVATE_KEY_PASSWORD}
    }, audience, 1765000000);
    test:assertEquals(re `\.`.split(fromEncryptedFile).length(), 3);
    string|Error missing = buildClientAssertion({clientId: "c", certificateId: "k",
        privateKey: {path: "tests/resources/no-such.key"}}, audience, 1765000000);
    test:assertTrue(missing is Error);
    string|Error invalid = buildClientAssertion({clientId: "c", certificateId: "k",
        privateKey: {content: "not a key"}}, audience, 1765000000);
    test:assertTrue(invalid is Error);
}

@test:Config {groups: ["unit"]}
function testInitValidation() {
    Client|Error invalidAccount = new ({accountId: "bad account", auth: mockTbaConfig});
    test:assertTrue(invalidAccount is Error);
    Client|Error invalidKey = new ({
        accountId: "1234567",
        auth: {clientId: "c", certificateId: "k", privateKey: {path: "tests/resources/no-such.key"}}
    });
    test:assertTrue(invalidKey is Error);
    Client|Error noScopes = new ({
        accountId: "1234567",
        auth: {clientId: "c", certificateId: "k", privateKey: {path: PRIVATE_KEY_PATH}, scopes: []}
    });
    test:assertTrue(noScopes is Error);
}

// ---------------------------------------------------------------------------------------------------------------
// Records, with OAuth 2.0
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"]}
function testGetRecord() returns error? {
    map<json> result = check oauthClient->getRecord("customer", "647");
    test:assertEquals(result["companyName"], "Glenrock General Hospital");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "GET");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/647");
    test:assertTrue((request.headers["Authorization"] ?: "").startsWith("Bearer mock-access-token-"));
    test:assertFalse(request.headers.hasKey("Content-Type"));
}

@test:Config {groups: ["mock"]}
function testGetRecordAsTypedRecord() returns error? {
    map<json> result = check oauthClient->getRecord("customer", "647");
    Customer customer = check result.cloneWithType();
    test:assertEquals(customer?.companyName, "Glenrock General Hospital");
    test:assertEquals(customer?.email, "alan.smith@example.com");
    test:assertEquals(customer?.isInactive, false);
    test:assertEquals(customer?.balance, 1250.75d);
    test:assertEquals(customer?.fax, ());
    test:assertEquals(customer?.entityStatus?.refName, "CUSTOMER-Closed Won");
    test:assertEquals(customer?.subsidiary?.id, "1");
    // A custom field is kept as a rest field of the open record
    test:assertEquals(customer["custentity_loyalty_tier"], "Gold");
}

@test:Config {groups: ["mock"]}
function testGetRecordWithQueries() returns error? {
    _ = check oauthClient->getRecord("customer", "eid:CID 002", expandSubResources = true, simpleEnumFormat = true,
        fields = ["companyName", "email"]);
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/record/v1/customer/eid:CID%20002"
        + "?expandSubResources=true&simpleEnumFormat=true&fields=companyName%2Cemail");
}

@test:Config {groups: ["mock"]}
function testGetRecordNotFound() {
    map<json>|Error result = oauthClient->getRecord("customer", "999");
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 404);
    test:assertEquals(result.detail()?.title, "Not Found");
    test:assertEquals(result.detail().errorDetails.length(), 1);
    test:assertEquals(result.detail().errorDetails[0]?.errorCode, "NONEXISTENT_ID");
    test:assertEquals(result.message(), "NetSuite returned HTTP 404 Not Found: The record instance does not exist. "
        + "Provide a valid record instance ID. (NONEXISTENT_ID)");
}

@test:Config {groups: ["mock"]}
function testListRecords() returns error? {
    RecordCollection page = check oauthClient->listRecords("customer", q = "email START_WITH \"info\"", 'limit = 10,
        offset = 20);
    test:assertEquals(page.items.length(), 2);
    test:assertEquals(page.items[0]["id"], "101");
    test:assertEquals(page?.count, 2);
    test:assertEquals(page.hasMore, false);
    test:assertEquals(page?.offset, 20);
    test:assertEquals(page?.totalResults, 2);
    test:assertEquals(mockState.lastRequest().rawPath,
        "/services/rest/record/v1/customer?q=email%20START_WITH%20%22info%22&limit=10&offset=20");
    _ = check oauthClient->listRecords("customer");
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/record/v1/customer");
}

@test:Config {groups: ["mock"]}
function testCreateRecord() returns error? {
    Customer customer = {companyName: "Glenrock General Hospital", email: "alan.smith@example.com",
        subsidiary: {id: "1"}};
    RecordLocation created = check oauthClient->createRecord("customer", customer);
    test:assertEquals(created.id, "647");
    test:assertEquals(created.location, MOCK_URL + "/services/rest/record/v1/customer/647");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer");
    test:assertEquals(request.headers["Content-Type"], "application/json");
    test:assertEquals(request.body, {companyName: "Glenrock General Hospital", email: "alan.smith@example.com",
        subsidiary: {id: "1"}});
    test:assertFalse(request.headers.hasKey("Prefer"));
}

@test:Config {groups: ["mock"]}
function testCreateRecordWithOptions() returns error? {
    _ = check oauthClient->createRecord("salesOrder", {"entity": {"id": "647"}, "custbody_channel": "web"},
        replace = ["item", "shipGroup"], propertyNameValidation = ERROR, propertyValueValidation = IGNORE);
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.rawPath, "/services/rest/record/v1/salesOrder?replace=item%2CshipGroup");
    test:assertEquals(request.headers["X-NetSuite-PropertyNameValidation"], "Error");
    test:assertEquals(request.headers["X-NetSuite-PropertyValueValidation"], "Ignore");
    test:assertEquals(request.body, {entity: {id: "647"}, custbody_channel: "web"});
}

@test:Config {groups: ["mock"]}
function testCreateRecordValidationError() {
    RecordLocation|Error result = oauthClient->createRecord("customer", {"companyName": ""});
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 400);
    test:assertEquals(result.detail().errorDetails[0]?.errorCode, "USER_ERROR");
    test:assertEquals(result.detail().errorDetails[0]?.errorPath, "companyName");
    json body = result.detail()?.body;
    test:assertTrue(body is map<json>);
}

@test:Config {groups: ["mock"]}
function testUpdateRecord() returns error? {
    check oauthClient->updateRecord("customer", "647", {"email": "new@example.com"}, replace = ["addressBook"],
        replaceSelectedFields = true, propertyNameValidation = ERROR);
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "PATCH");
    test:assertEquals(request.rawPath,
        "/services/rest/record/v1/customer/647?replace=addressBook&replaceSelectedFields=true");
    test:assertEquals(request.headers["X-NetSuite-PropertyNameValidation"], "Error");
    test:assertFalse(request.headers.hasKey("X-NetSuite-PropertyValueValidation"));
    test:assertEquals(request.body, {email: "new@example.com"});
}

@test:Config {groups: ["mock"]}
function testUpsertRecord() returns error? {
    RecordLocation? upserted = check oauthClient->upsertRecord("customer", "CID002", {"firstName": "John",
        "lastName": "Smith"});
    test:assertEquals(upserted, {id: "648", location: MOCK_URL + "/services/rest/record/v1/customer/648"});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "PUT");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/eid:CID002");
    _ = check oauthClient->upsertRecord("customer", "eid:CID002", {"firstName": "John"});
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/record/v1/customer/eid:CID002");
}

@test:Config {groups: ["mock"]}
function testDeleteRecord() returns error? {
    check oauthClient->deleteRecord("customer", "647");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "DELETE");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/647");
    test:assertEquals(request.body, ());
}

@test:Config {groups: ["mock"]}
function testInvalidArguments() {
    int before = mockState.requestCount();
    {
        var result = oauthClient->getRecord("customer/1", "1");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->getRecord("", "1");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->getRecord("customer", " ");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->deleteRecord("customer?x=1", "1");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->transformRecord("salesOrder", "1", "invoice/../x");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->createRecords("customer", []);
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->deleteRecords("customer", ["1", "2,3"]);
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->getSelectOptions("customer", []);
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->executeSuiteQL(" ");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->executeSuiteQL("SELECT 1", pageSize = 1001);
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->callRestlet("", "1");
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->callRestlet("1", "1", params = {"script": "2"});
        test:assertTrue(result is Error);
    }
    // None of these reaches NetSuite
    test:assertEquals(mockState.requestCount(), before);
}

@test:Config {groups: ["mock"]}
function testUnknownRecordType() {
    RecordCollection|Error result = oauthClient->listRecords("unknownType");
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 404);
}

// ---------------------------------------------------------------------------------------------------------------
// Batch operations and asynchronous jobs
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"]}
function testCreateRecords() returns error? {
    AsyncJobReference job = check oauthClient->createRecords("customer", [{"companyName": "A"}, {"companyName": "B"}]);
    test:assertEquals(job, {jobId: "77", location: "/services/rest/async/v1/job/77"});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer");
    test:assertEquals(request.headers["Prefer"], "respond-async");
    test:assertEquals(request.headers["Content-Type"], "application/vnd.oracle.resource+json; type=collection");
    test:assertEquals(request.body, {items: [{companyName: "A"}, {companyName: "B"}]});
    test:assertFalse(request.headers.hasKey("X-NetSuite-Idempotency-Key"));
}

@test:Config {groups: ["mock"]}
function testUpdateAndUpsertRecords() returns error? {
    AsyncJobReference job = check oauthClient->updateRecords("customer", [{"id": "1", "email": "a@example.com"}],
        parallel = true, idempotencyKey = "cac827ea-3543-4cda-add2-bae634326c27");
    test:assertEquals(job.jobId, "77");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "PATCH");
    test:assertEquals(request.headers["Prefer"], "respond-async, batch-processing=\"parallel\"");
    test:assertEquals(request.headers["X-NetSuite-Idempotency-Key"], "cac827ea-3543-4cda-add2-bae634326c27");
    test:assertEquals(request.body, {items: [{id: "1", email: "a@example.com"}]});

    job = check oauthClient->upsertRecords("customer", [{"externalId": "CID1", "companyName": "A"}]);
    test:assertEquals(job.jobId, "77");
    request = mockState.lastRequest();
    test:assertEquals(request.method, "PUT");
    test:assertEquals(request.headers["Content-Type"], "application/vnd.oracle.resource+json; type=collection");
}

@test:Config {groups: ["mock"]}
function testGetAndDeleteRecords() returns error? {
    AsyncJobReference job = check oauthClient->getRecords("salesOrder", ["1", "2", "eid:test 5"]);
    test:assertEquals(job.jobId, "77");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "GET");
    test:assertEquals(request.rawPath,
        "/services/rest/record/v1/salesOrder?expandRecords=true&ids=1%2C2%2Ceid%3Atest%205");
    test:assertEquals(request.headers["Prefer"], "respond-async");

    job = check oauthClient->deleteRecords("salesOrder", ["1", "2"]);
    test:assertEquals(job.jobId, "77");
    request = mockState.lastRequest();
    test:assertEquals(request.method, "DELETE");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/salesOrder?ids=1%2C2");
}

@test:Config {groups: ["mock"]}
function testBatchSizeLimit() {
    record {}[] records = [];
    foreach int i in 0 ..< 101 {
        records.push({"companyName": i.toString()});
    }
    {
        var result = oauthClient->createRecords("customer", records);
        test:assertTrue(result is Error);
    }
    {
        var result = oauthClient->createRecords("customer", records.slice(0, 100));
        test:assertTrue(result is AsyncJobReference);
    }
}

@test:Config {groups: ["mock"]}
function testAsyncJob() returns error? {
    AsyncJob job = check oauthClient->getAsyncJob("77");
    test:assertEquals(job.id, "77");
    test:assertTrue(job.completed);
    test:assertEquals(job.progress, "succeeded");
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/async/v1/job/77");
    AsyncJob pending = check oauthClient->getAsyncJob("78");
    test:assertFalse(pending.completed);
    test:assertEquals(pending.progress, "pending");
    {
        var result = oauthClient->getAsyncJob("404");
        test:assertTrue(result is ApiError);
    }
}

@test:Config {groups: ["mock"]}
function testAsyncJobTasks() returns error? {
    AsyncJobTaskCollection tasks = check oauthClient->listAsyncJobTasks("77");
    test:assertEquals(tasks.items.length(), 2);
    test:assertEquals(tasks.items[0].id, "1");
    test:assertEquals(tasks.items[1].id, "2");
    test:assertEquals(tasks?.count, 2);
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/async/v1/job/77/task");

    AsyncJobTask task = check oauthClient->getAsyncJobTask("77", "1");
    test:assertEquals(task.id, "1");
    test:assertTrue(task.completed);
    test:assertEquals(task.progress, "succeeded");
    test:assertEquals(task?.startTime, "2026-12-09T12:04:28Z");
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/async/v1/job/77/task/1");

    json result = check oauthClient->getAsyncJobTaskResult("77", "1");
    test:assertEquals(result, {companyName: "Glenrock General Hospital", email: "alan.smith@example.com"});
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/async/v1/job/77/task/1/result");
    json noBody = check oauthClient->getAsyncJobTaskResult("77", "2");
    test:assertEquals(noBody, ());
}

// ---------------------------------------------------------------------------------------------------------------
// Record actions, forms and metadata
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"]}
function testTransformRecord() returns error? {
    RecordLocation? invoice = check oauthClient->transformRecord("salesOrder", "3", "invoice",
        {"memo": "From the order"}, replace = ["item"]);
    test:assertEquals(invoice, {id: "801", location: MOCK_URL + "/services/rest/record/v1/invoice/801"});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/salesOrder/3/!transform/invoice?replace=item");
    test:assertEquals(request.body, {memo: "From the order"});

    // A response without a Location header gives no record location
    RecordLocation? fulfillment = check oauthClient->transformRecord("salesOrder", "3", "itemFulfillment");
    test:assertEquals(fulfillment, ());
    test:assertEquals(mockState.lastRequest().body, {});
}

@test:Config {groups: ["mock"]}
function testForms() returns error? {
    map<json> createForm = check oauthClient->getCreateForm("customer", {"subsidiary": {"id": "1"}},
        fields = ["entityStatus"], expandSubResources = true, expand = ["addressBook"]);
    test:assertEquals(createForm["received"], {subsidiary: {id: "1"}});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath,
        "/services/rest/record/v1/customer?fields=entityStatus&expandSubResources=true&expand=addressBook");
    test:assertEquals(request.headers["Accept"], "application/vnd.oracle.resource+json; type=create-form");

    map<json> editForm = check oauthClient->getEditForm("customer", "647", {"isPerson": true});
    test:assertEquals(editForm["received"], {isPerson: true});
    request = mockState.lastRequest();
    test:assertEquals(request.method, "PATCH");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/647");
    test:assertEquals(request.headers["Accept"], "application/vnd.oracle.resource+json; type=edit-form");

    map<json> transformForm = check oauthClient->getTransformForm("salesOrder", "3", "itemFulfillment");
    test:assertEquals(transformForm["recordType"], "itemFulfillment");
    request = mockState.lastRequest();
    test:assertEquals(request.rawPath, "/services/rest/record/v1/salesOrder/3/!transform/itemFulfillment");
    test:assertEquals(request.headers["Accept"], "application/vnd.oracle.resource+json; type=create-form");
    test:assertEquals(request.body, {});
}

@test:Config {groups: ["mock"]}
function testSelectOptions() returns error? {
    map<json> options = check oauthClient->getSelectOptions("customer", ["entityStatus"], q = "Closed", 'limit = 5);
    json selectOptions = options["_selectOptions"];
    test:assertTrue(selectOptions is map<json>);
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer?fields=entityStatus&q=Closed&limit=5");
    test:assertEquals(request.headers["Accept"], "application/vnd.oracle.resource+json; type=select-options");

    _ = check oauthClient->getSelectOptions("customer", ["entityStatus", "terms"], "647");
    request = mockState.lastRequest();
    test:assertEquals(request.method, "PATCH");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/647?fields=entityStatus%2Cterms");
}

@test:Config {groups: ["mock"]}
function testAttachAndDetach() returns error? {
    check oauthClient->attachRecord("customer", "660", CONTACT, "106", {"role": {"id": "-10"}});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/660/!attach/contact/106");
    test:assertEquals(request.headers["Content-Type"], "application/json");
    test:assertEquals(request.body, {role: {id: "-10"}});

    check oauthClient->attachRecord("customer", "eid:JOHN_DOE42", FILE, "398");
    request = mockState.lastRequest();
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/eid:JOHN_DOE42/!attach/file/398");
    test:assertEquals(request.body, {});

    check oauthClient->detachRecord("customer", "660", CONTACT, "106");
    request = mockState.lastRequest();
    test:assertEquals(request.method, "POST");
    test:assertEquals(request.rawPath, "/services/rest/record/v1/customer/660/!detach/contact/106");
    test:assertEquals(request.body, ());
}

@test:Config {groups: ["mock"]}
function testMetadata() returns error? {
    RecordType[] recordTypes = check oauthClient->getRecordTypes();
    test:assertEquals(recordTypes.length(), 3);
    test:assertEquals(recordTypes[0].name, "customer");
    test:assertEquals(recordTypes[2].name, "customrecord_project_risk");
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.rawPath, "/services/rest/record/v1/metadata-catalog");
    test:assertEquals(request.headers["Accept"], "application/json");

    map<json> openApi = check oauthClient->getRecordMetadata("customer");
    test:assertEquals(openApi["openapi"], "3.0.1");
    request = mockState.lastRequest();
    test:assertEquals(request.rawPath, "/services/rest/record/v1/metadata-catalog/customer");
    test:assertEquals(request.headers["Accept"], "application/swagger+json");

    map<json> jsonSchema = check oauthClient->getRecordMetadata("customer", JSON_SCHEMA);
    test:assertEquals(jsonSchema["type"], "object");
    test:assertEquals(mockState.lastRequest().headers["Accept"], "application/schema+json");
}

@test:Config {groups: ["mock"]}
function testSystemOperations() returns error? {
    {
        var result = check oauthClient->getServerTime();
        test:assertEquals(result, "2026-03-26T16:21:00.000Z");
    }
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/system/v1/serverTime");
    GovernanceLimits limits = check oauthClient->getGovernanceLimits();
    test:assertEquals(limits?.accountConcurrencyLimit, 5);
    test:assertEquals(limits?.accountUnallocatedConcurrencyLimit, 3);
    test:assertEquals(limits?.integrationConcurrencyLimit, 2);
    test:assertEquals(limits?.integrationLimitType, "integrationSpecific");
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/system/v1/governanceLimits");
}

// ---------------------------------------------------------------------------------------------------------------
// SuiteQL
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"]}
function testSuiteQlPaging() returns error? {
    int before = mockState.requestCount();
    stream<map<json>, Error?> rows = check oauthClient->executeSuiteQL(
        "SELECT id, companyname FROM customer WHERE id BETWEEN 1 AND 5", pageSize = 2);
    ReceivedRequest first = mockState.lastRequest();
    test:assertEquals(first.method, "POST");
    test:assertEquals(first.rawPath, "/services/rest/query/v1/suiteql?limit=2&offset=0");
    test:assertEquals(first.headers["Prefer"], "transient");
    test:assertEquals(first.body, {q: "SELECT id, companyname FROM customer WHERE id BETWEEN 1 AND 5"});
    string[] names = check from map<json> row in rows
        select (check row.companyname).toString();
    test:assertEquals(names, ["Customer 1", "Customer 2", "Customer 3", "Customer 4", "Customer 5"]);
    // Three pages: rows 1-2, 3-4 and 5
    test:assertEquals(mockState.requestCount() - before, 3);
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/query/v1/suiteql?limit=2&offset=4");
}

@test:Config {groups: ["mock"]}
function testSuiteQlSinglePageAndEmpty() returns error? {
    int before = mockState.requestCount();
    stream<map<json>, Error?> rows = check oauthClient->executeSuiteQL("SELECT id FROM customer");
    test:assertEquals(mockState.lastRequest().body, {q: "SELECT id FROM customer"});
    test:assertEquals(mockState.lastRequest().rawPath, "/services/rest/query/v1/suiteql?limit=1000&offset=0");
    map<json>[] all = check from map<json> row in rows
        select row;
    test:assertEquals(all.length(), 5);
    test:assertEquals(mockState.requestCount() - before, 1);

    stream<map<json>, Error?> none = check oauthClient->executeSuiteQL("SELECT id FROM emptytable");
    record {|map<json> value;|}? next = check none.next();
    test:assertEquals(next, ());
}

@test:Config {groups: ["mock"]}
function testSuiteQlError() {
    stream<map<json>, Error?>|Error result = oauthClient->executeSuiteQL("SELECT id FROM missing");
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 400);
    test:assertEquals(result.detail().errorDetails[0]?.errorCode, "INVALID_PARAMETER");
}

// ---------------------------------------------------------------------------------------------------------------
// RESTlets
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"]}
function testCallRestlet() returns error? {
    json result = check oauthClient->callRestlet("customscript_orders", "customdeploy_orders", params = {"order": "SO 100"});
    test:assertEquals(result, {method: "GET", script: "customscript_orders", deploy: "customdeploy_orders",
        'order: "SO 100", received: ()});
    ReceivedRequest request = mockState.lastRequest();
    test:assertEquals(request.rawPath,
        "/app/site/hosting/restlet.nl?script=customscript_orders&deploy=customdeploy_orders&order=SO%20100");
    test:assertFalse(request.headers.hasKey("Content-Type"));

    result = check oauthClient->callRestlet("142", "1", POST, {"orderId": 100});
    test:assertEquals(result, {method: "POST", script: "142", deploy: "1", 'order: (), received: {orderId: 100}});
    test:assertEquals(mockState.lastRequest().headers["Content-Type"], "application/json");

    result = check oauthClient->callRestlet("142", "1", PUT);
    test:assertEquals(mockState.lastRequest().body, {});
    result = check oauthClient->callRestlet("142", "1", DELETE, {"ignored": true});
    test:assertEquals(mockState.lastRequest().method, "DELETE");
    test:assertEquals(mockState.lastRequest().body, ());
}

@test:Config {groups: ["mock"]}
function testCallRestletResponseForms() returns error? {
    {
        var result = check oauthClient->callRestlet("customscript_text", "1");
        test:assertEquals(result, "plain text reply");
    }
    {
        var result = check oauthClient->callRestlet("customscript_empty", "1");
        test:assertEquals(result, ());
    }
    json|Error failed = oauthClient->callRestlet("customscript_fail", "1");
    if failed !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(failed.detail().statusCode, 400);
    test:assertEquals(failed.detail().errorDetails.length(), 0);
    test:assertEquals(failed.detail()?.body,
        {'error: {code: "SSS_MISSING_REQD_ARGUMENT", message: "orderId is required"}});
}

// ---------------------------------------------------------------------------------------------------------------
// Authentication
// ---------------------------------------------------------------------------------------------------------------

@test:Config {groups: ["mock"], dependsOn: [testGetRecord]}
function testTokenIsReusedAndRenewed() returns error? {
    _ = check oauthClient->getServerTime();
    int tokenRequests = mockState.tokenRequestCount();
    test:assertTrue(tokenRequests >= 1);
    test:assertEquals(mockState.lastTokenScopes(), ["rest_webservices", "restlets"]);
    string? firstToken = mockState.lastRequest().headers["Authorization"];
    _ = check oauthClient->getServerTime();
    _ = check oauthClient->getServerTime();
    // The token is reused
    test:assertEquals(mockState.tokenRequestCount(), tokenRequests);
    test:assertEquals(mockState.lastRequest().headers["Authorization"], firstToken);

    // When NetSuite rejects the token, the client gets a new one and sends the request again
    mockState.expireCurrentToken();
    {
        var result = check oauthClient->getServerTime();
        test:assertEquals(result, "2026-03-26T16:21:00.000Z");
    }
    test:assertEquals(mockState.tokenRequestCount(), tokenRequests + 1);
    test:assertNotEquals(mockState.lastRequest().headers["Authorization"], firstToken);
}

@test:Config {groups: ["mock"]}
function testInvalidOAuthCredentials() returns error? {
    Client wrongCertificate = check new ({
        accountId: MOCK_ACCOUNT_ID,
        serviceUrl: MOCK_URL,
        auth: {clientId: MOCK_CLIENT_ID, certificateId: "another-certificate", privateKey: {path: PRIVATE_KEY_PATH}}
    });
    string|Error result = wrongCertificate->getServerTime();
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 400);
    test:assertEquals(result.message(), "NetSuite returned HTTP 400: invalid_request");
}

@test:Config {groups: ["mock"]}
function testEncryptedKeyAndKeyContent() returns error? {
    Client encryptedKeyClient = check new ({
        accountId: MOCK_ACCOUNT_ID,
        serviceUrl: MOCK_URL,
        auth: {
            clientId: MOCK_CLIENT_ID,
            certificateId: MOCK_CERTIFICATE_ID,
            privateKey: {path: ENCRYPTED_PRIVATE_KEY_PATH, password: ENCRYPTED_PRIVATE_KEY_PASSWORD}
        }
    });
    {
        var result = check encryptedKeyClient->getServerTime();
        test:assertEquals(result, "2026-03-26T16:21:00.000Z");
    }
    test:assertEquals(mockState.lastTokenScopes(), ["rest_webservices"]);
    Client contentKeyClient = check new ({
        accountId: MOCK_ACCOUNT_ID,
        serviceUrl: MOCK_URL,
        auth: {
            clientId: MOCK_CLIENT_ID,
            certificateId: MOCK_CERTIFICATE_ID,
            privateKey: {content: check io:fileReadString(PRIVATE_KEY_PATH)}
        }
    });
    {
        var result = check contentKeyClient->getServerTime();
        test:assertEquals(result, "2026-03-26T16:21:00.000Z");
    }
}

@test:Config {groups: ["mock"]}
function testTokenBasedAuthentication() returns error? {
    map<json> customer = check tbaClient->getRecord("customer", "647");
    test:assertEquals(customer["id"], "647");
    string authorization = mockState.lastRequest().headers["Authorization"] ?: "";
    test:assertTrue(authorization.startsWith("OAuth realm=\"1234567_SB1\",oauth_consumer_key=\"mock-consumer-key\""
        + ",oauth_token=\"mock-token-id\",oauth_signature_method=\"HMAC-SHA256\",oauth_timestamp=\""));
    test:assertTrue(authorization.includes(",oauth_version=\"1.0\",oauth_signature=\""));

    // The signature covers the query parameters, with characters that need encoding
    RecordCollection page = check tbaClient->listRecords("customer", q = "companyName CONTAIN \"A&B + C/D\"", 'limit = 5);
    test:assertEquals(page.items.length(), 2);
    RecordLocation created = check tbaClient->createRecord("customer", {"companyName": "Acme"});
    test:assertEquals(created.id, "647");
    _ = check tbaClient->upsertRecord("customer", "CID 002", {"companyName": "Acme"});
    check tbaClient->deleteRecord("customer", "eid:CID-002");
    AsyncJobReference job = check tbaClient->getRecords("customer", ["1", "eid:a b"]);
    test:assertEquals(job.jobId, "77");
    stream<map<json>, Error?> rows = check tbaClient->executeSuiteQL("SELECT id FROM customer", pageSize = 3);
    map<json>[] all = check from map<json> row in rows
        select row;
    test:assertEquals(all.length(), 5);
    json restlet = check tbaClient->callRestlet("142", "1", POST, {"a": 1}, {"order": "SO/100 & more"});
    test:assertEquals(check restlet.'order, "SO/100 & more");
}

@test:Config {groups: ["mock"]}
function testInvalidTokenBasedCredentials() returns error? {
    Client wrongSecret = check new ({
        accountId: MOCK_ACCOUNT_ID,
        serviceUrl: MOCK_URL,
        auth: {
            consumerKey: mockTbaConfig.consumerKey,
            consumerSecret: mockTbaConfig.consumerSecret,
            tokenId: mockTbaConfig.tokenId,
            tokenSecret: "wrong"
        }
    });
    string|Error result = wrongSecret->getServerTime();
    if result !is ApiError {
        test:assertFail("Expected an ApiError");
    }
    test:assertEquals(result.detail().statusCode, 401);
    test:assertEquals(result.detail().errorDetails[0]?.errorCode, "INVALID_LOGIN");
}

@test:Config {groups: ["mock"]}
function testConnectionFailure() returns error? {
    Client unreachable = check new ({
        accountId: MOCK_ACCOUNT_ID,
        serviceUrl: "http://localhost:9",
        auth: mockTbaConfig,
        timeout: 5
    });
    string|Error result = unreachable->getServerTime();
    test:assertTrue(result is Error);
    test:assertFalse(result is ApiError);
}

@test:Config {groups: ["mock"]}
function testBatchWithARepeatedIdempotencyKeyReturnsTheFirstJob() returns error? {
    AsyncJobReference created = check oauthClient->createRecords("customer", [{"companyName": "A"}],
        idempotencyKey = "already-used-key");
    test:assertEquals(created.jobId, "55");
    test:assertTrue(created.location.endsWith("/services/rest/async/v1/job/55"));
    AsyncJobReference updated = check oauthClient->updateRecords("customer", [{"id": "1"}],
        idempotencyKey = "already-used-key");
    test:assertEquals(updated.jobId, "55");
    AsyncJobReference upserted = check oauthClient->upsertRecords("customer", [{"externalId": "CID1"}],
        idempotencyKey = "already-used-key");
    test:assertEquals(upserted.jobId, "55");
    AsyncJobReference fetched = check oauthClient->getRecords("customer", ["1"], idempotencyKey = "already-used-key");
    test:assertEquals(fetched.jobId, "55");
    AsyncJobReference deleted = check oauthClient->deleteRecords("customer", ["1"],
        idempotencyKey = "already-used-key");
    test:assertEquals(deleted.jobId, "55");
}

@test:Config {groups: ["mock"]}
function testApiErrorKeepsTheLocationHeader() {
    // An error other than the repeated key stays an error
    AsyncJobReference|Error result = oauthClient->createRecords("unknownType", [{"name": "A"}]);
    test:assertTrue(result is ApiError);
    if result is ApiError {
        test:assertEquals(result.detail()?.location, ());
    }
}

@test:Config {groups: ["unit"]}
function testRetryConfigIsRejectedWithTokenBasedAuth() {
    Client|Error result = new ({
        accountId: "1234567",
        auth: {consumerKey: "ck", consumerSecret: "cs", tokenId: "ti", tokenSecret: "ts"},
        retryConfig: {count: 2}
    });
    test:assertTrue(result is Error);
    if result is Error {
        test:assertTrue(result.message().includes("not supported with token-based authentication"));
    }
}

@test:Config {groups: ["unit"]}
function testNormalizeUrlDropsTheDefaultPort() {
    test:assertEquals(normalizeUrl("HTTPS://Example.COM:443/Services/rest"), "https://example.com/Services/rest");
    test:assertEquals(normalizeUrl("http://Example.com:80"), "http://example.com");
    test:assertEquals(normalizeUrl("http://localhost:9595/a"), "http://localhost:9595/a");
}

// A record type of the test, as an application would define for the fields it uses.
type Reference record {
    string id?;
    string refName?;
};

type Customer record {
    string id?;
    string companyName?;
    string email?;
    string? fax?;
    boolean isInactive?;
    decimal balance?;
    Reference entityStatus?;
    Reference subsidiary?;
};
