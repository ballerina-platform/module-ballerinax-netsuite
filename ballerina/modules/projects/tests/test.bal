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

const MOCK_URL = "http://localhost:9604";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9604) {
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
function testJobOperations() returns error? {
    netsuite:Job fetched = check areaClient->getJob("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/job/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listJobs('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/job?limit=5");

    netsuite:RecordLocation created = check areaClient->createJob({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/job", {externalId: "value"});

    check areaClient->updateJob("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/job/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertJob("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/job/eid:EXT-42", {});

    check areaClient->deleteJob("42");
    assertRequest("DELETE", "/services/rest/record/v1/job/42");

    netsuite:RecordLocation? cashSaleLocation = check areaClient->transformJobToCashSale("42");
    test:assertEquals(cashSaleLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/job/42/!transform/cashSale", {});

    netsuite:RecordLocation? estimateLocation = check areaClient->transformJobToEstimate("42");
    test:assertEquals(estimateLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/job/42/!transform/estimate", {});

    netsuite:RecordLocation? invoiceLocation = check areaClient->transformJobToInvoice("42");
    test:assertEquals(invoiceLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/job/42/!transform/invoice", {});

    netsuite:RecordLocation? salesOrderLocation = check areaClient->transformJobToSalesOrder("42");
    test:assertEquals(salesOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/job/42/!transform/salesOrder", {});
}

@test:Config {}
function testJobStatusOperations() returns error? {
    netsuite:JobStatus fetched = check areaClient->getJobStatus("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/jobStatus/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listJobStatuses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/jobStatus?limit=5");

    netsuite:RecordLocation created = check areaClient->createJobStatus({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/jobStatus", {externalId: "value"});

    check areaClient->updateJobStatus("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/jobStatus/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertJobStatus("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/jobStatus/eid:EXT-42", {});

    check areaClient->deleteJobStatus("42");
    assertRequest("DELETE", "/services/rest/record/v1/jobStatus/42");
}

@test:Config {}
function testJobTypeOperations() returns error? {
    netsuite:JobType fetched = check areaClient->getJobType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/jobType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listJobTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/jobType?limit=5");

    netsuite:RecordLocation created = check areaClient->createJobType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/jobType", {externalId: "value"});

    check areaClient->updateJobType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/jobType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertJobType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/jobType/eid:EXT-42", {});

    check areaClient->deleteJobType("42");
    assertRequest("DELETE", "/services/rest/record/v1/jobType/42");
}

@test:Config {}
function testProjectTaskOperations() returns error? {
    netsuite:ProjectTask fetched = check areaClient->getProjectTask("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/projectTask/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listProjectTasks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/projectTask?limit=5");

    netsuite:RecordLocation created = check areaClient->createProjectTask({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/projectTask", {externalId: "value"});

    check areaClient->updateProjectTask("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/projectTask/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertProjectTask("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/projectTask/eid:EXT-42", {});

    check areaClient->deleteProjectTask("42");
    assertRequest("DELETE", "/services/rest/record/v1/projectTask/42");
}

@test:Config {}
function testResourceAllocationOperations() returns error? {
    netsuite:ResourceAllocation fetched = check areaClient->getResourceAllocation("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/resourceAllocation/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listResourceAllocations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/resourceAllocation?limit=5");

    netsuite:RecordLocation created = check areaClient->createResourceAllocation({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/resourceAllocation", {externalId: "value"});

    check areaClient->updateResourceAllocation("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/resourceAllocation/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertResourceAllocation("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/resourceAllocation/eid:EXT-42", {});

    check areaClient->deleteResourceAllocation("42");
    assertRequest("DELETE", "/services/rest/record/v1/resourceAllocation/42");
}

@test:Config {}
function testResourceGroupOperations() returns error? {
    netsuite:ResourceGroup fetched = check areaClient->getResourceGroup("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/resourceGroup/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listResourceGroups('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/resourceGroup?limit=5");

    netsuite:RecordLocation created = check areaClient->createResourceGroup({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/resourceGroup", {externalId: "value"});

    check areaClient->updateResourceGroup("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/resourceGroup/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertResourceGroup("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/resourceGroup/eid:EXT-42", {});

    check areaClient->deleteResourceGroup("42");
    assertRequest("DELETE", "/services/rest/record/v1/resourceGroup/42");
}

@test:Config {}
function testConstructionContractOperations() returns error? {
    netsuite:ConstructionContract fetched = check areaClient->getConstructionContract("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/constructionContract/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listConstructionContracts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/constructionContract?limit=5");

    netsuite:RecordLocation created = check areaClient->createConstructionContract({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/constructionContract", {externalId: "value"});

    check areaClient->updateConstructionContract("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/constructionContract/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertConstructionContract("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/constructionContract/eid:EXT-42", {});

    check areaClient->deleteConstructionContract("42");
    assertRequest("DELETE", "/services/rest/record/v1/constructionContract/42");
}

@test:Config {}
function testConstructionEstimateOperations() returns error? {
    netsuite:ConstructionEstimate fetched = check areaClient->getConstructionEstimate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/constructionEstimate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listConstructionEstimates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/constructionEstimate?limit=5");

    netsuite:RecordLocation created = check areaClient->createConstructionEstimate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/constructionEstimate", {externalId: "value"});

    check areaClient->updateConstructionEstimate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/constructionEstimate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertConstructionEstimate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/constructionEstimate/eid:EXT-42", {});

    check areaClient->deleteConstructionEstimate("42");
    assertRequest("DELETE", "/services/rest/record/v1/constructionEstimate/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteJob(" ");
    test:assertTrue(result is netsuite:Error);
}
