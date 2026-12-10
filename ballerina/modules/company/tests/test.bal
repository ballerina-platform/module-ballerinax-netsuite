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

// AUTO-GENERATED FILE.
// This file is generated from the paths of the NetSuite REST record service specification.

import ballerina/http;
import ballerina/test;
import ballerinax/netsuite;

const MOCK_URL = "http://localhost:9605";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9605) {
    isolated resource function default [string... segments](http:Request request) returns http:Response {
        string|http:ClientError text = request.getTextPayload();
        json body = ();
        if text is string && text.trim() != "" {
            json|error parsed = text.fromJsonString();
            body = parsed is error ? text : parsed;
        }
        lock {
            lastRequest = [request.method, request.rawPath, body.clone()];
        }
        http:Response response = new;
        string recordType = segments[4];
        if request.method == "GET" && segments.length() == 6 {
            response.setJsonPayload({id: segments[5], links: []});
        } else if request.method == "GET" {
            response.setJsonPayload({items: [{id: "42", links: []}], count: 1, hasMore: false, offset: 0,
                totalResults: 1});
        } else if request.method == "POST" || request.method == "PUT" {
            string createdType = segments.length() == 8 ? segments[7] : recordType;
            response.statusCode = 204;
            response.setHeader("Location", string `${MOCK_URL}/services/rest/record/v1/${createdType}/900`);
        } else {
            response.statusCode = 204;
        }
        return response;
    }
}

final Client areaClient = check new ({
    accountId: "1234567",
    serviceUrl: MOCK_URL,
    auth: {consumerKey: "key", consumerSecret: "secret", tokenId: "token", tokenSecret: "secret"}
});

isolated function assertRequest(string method, string rawPath, json body = ()) {
    [string, string, json] request;
    lock {
        request = lastRequest.clone();
    }
    test:assertEquals(request[0], method);
    test:assertEquals(request[1], rawPath);
    test:assertEquals(request[2], body);
}

@test:Config {}
function testSubsidiaryOperations() returns error? {
    netsuite:Subsidiary fetched = check areaClient->getSubsidiary("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subsidiary/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubsidiaries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subsidiary?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubsidiary({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subsidiary", {externalId: "value"});

    check areaClient->updateSubsidiary("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subsidiary/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubsidiary("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subsidiary/eid:EXT-42", {});

    check areaClient->deleteSubsidiary("42");
    assertRequest("DELETE", "/services/rest/record/v1/subsidiary/42");
}

@test:Config {}
function testDepartmentOperations() returns error? {
    netsuite:Department fetched = check areaClient->getDepartment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/department/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDepartments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/department?limit=5");

    netsuite:RecordLocation created = check areaClient->createDepartment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/department", {externalId: "value"});

    check areaClient->updateDepartment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/department/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDepartment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/department/eid:EXT-42", {});

    check areaClient->deleteDepartment("42");
    assertRequest("DELETE", "/services/rest/record/v1/department/42");
}

@test:Config {}
function testClassificationOperations() returns error? {
    netsuite:Classification fetched = check areaClient->getClassification("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/classification/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listClassifications('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/classification?limit=5");

    netsuite:RecordLocation created = check areaClient->createClassification({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/classification", {externalId: "value"});

    check areaClient->updateClassification("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/classification/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertClassification("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/classification/eid:EXT-42", {});

    check areaClient->deleteClassification("42");
    assertRequest("DELETE", "/services/rest/record/v1/classification/42");
}

@test:Config {}
function testLocationOperations() returns error? {
    netsuite:Location fetched = check areaClient->getLocation("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/location/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listLocations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/location?limit=5");

    netsuite:RecordLocation created = check areaClient->createLocation({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/location", {externalId: "value"});

    check areaClient->updateLocation("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/location/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertLocation("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/location/eid:EXT-42", {});

    check areaClient->deleteLocation("42");
    assertRequest("DELETE", "/services/rest/record/v1/location/42");
}

@test:Config {}
function testWebSiteOperations() returns error? {
    netsuite:WebSite fetched = check areaClient->getWebSite("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/webSite/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWebSites('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/webSite?limit=5");

    netsuite:RecordLocation created = check areaClient->createWebSite({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/webSite", {externalId: "value"});

    check areaClient->updateWebSite("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/webSite/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWebSite("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/webSite/eid:EXT-42", {});

    check areaClient->deleteWebSite("42");
    assertRequest("DELETE", "/services/rest/record/v1/webSite/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteSubsidiary(" ");
    test:assertTrue(result is netsuite:Error);
}
