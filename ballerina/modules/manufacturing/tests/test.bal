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

const MOCK_URL = "http://localhost:9600";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9600) {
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
function testBomOperations() returns error? {
    netsuite:Bom fetched = check areaClient->getBom("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bom/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBoms('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bom?limit=5");

    netsuite:RecordLocation created = check areaClient->createBom({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/bom", {externalId: "value"});

    check areaClient->updateBom("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/bom/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBom("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/bom/eid:EXT-42", {});

    check areaClient->deleteBom("42");
    assertRequest("DELETE", "/services/rest/record/v1/bom/42");
}

@test:Config {}
function testBomRevisionOperations() returns error? {
    netsuite:BomRevision fetched = check areaClient->getBomRevision("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bomRevision/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBomRevisions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bomRevision?limit=5");

    netsuite:RecordLocation created = check areaClient->createBomRevision({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/bomRevision", {externalId: "value"});

    check areaClient->updateBomRevision("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/bomRevision/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBomRevision("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/bomRevision/eid:EXT-42", {});

    check areaClient->deleteBomRevision("42");
    assertRequest("DELETE", "/services/rest/record/v1/bomRevision/42");
}

@test:Config {}
function testManufacturingCostTemplateOperations() returns error? {
    netsuite:ManufacturingCostTemplate fetched = check areaClient->getManufacturingCostTemplate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/manufacturingCostTemplate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listManufacturingCostTemplates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/manufacturingCostTemplate?limit=5");

    netsuite:RecordLocation created = check areaClient->createManufacturingCostTemplate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/manufacturingCostTemplate", {externalId: "value"});

    check areaClient->updateManufacturingCostTemplate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/manufacturingCostTemplate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertManufacturingCostTemplate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/manufacturingCostTemplate/eid:EXT-42", {});

    check areaClient->deleteManufacturingCostTemplate("42");
    assertRequest("DELETE", "/services/rest/record/v1/manufacturingCostTemplate/42");
}

@test:Config {}
function testManufacturingRoutingOperations() returns error? {
    netsuite:ManufacturingRouting fetched = check areaClient->getManufacturingRouting("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/manufacturingRouting/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listManufacturingRoutings('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/manufacturingRouting?limit=5");

    netsuite:RecordLocation created = check areaClient->createManufacturingRouting({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/manufacturingRouting", {externalId: "value"});

    check areaClient->updateManufacturingRouting("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/manufacturingRouting/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertManufacturingRouting("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/manufacturingRouting/eid:EXT-42", {});

    check areaClient->deleteManufacturingRouting("42");
    assertRequest("DELETE", "/services/rest/record/v1/manufacturingRouting/42");
}

@test:Config {}
function testManufacturingOperationTaskOperations() returns error? {
    netsuite:ManufacturingOperationTask fetched = check areaClient->getManufacturingOperationTask("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/manufacturingOperationTask/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listManufacturingOperationTasks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/manufacturingOperationTask?limit=5");

    netsuite:RecordLocation created = check areaClient->createManufacturingOperationTask({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/manufacturingOperationTask", {externalId: "value"});

    check areaClient->updateManufacturingOperationTask("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/manufacturingOperationTask/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertManufacturingOperationTask("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/manufacturingOperationTask/eid:EXT-42", {});

    check areaClient->deleteManufacturingOperationTask("42");
    assertRequest("DELETE", "/services/rest/record/v1/manufacturingOperationTask/42");
}

@test:Config {}
function testWorkOrderOperations() returns error? {
    netsuite:WorkOrder fetched = check areaClient->getWorkOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/workOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWorkOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/workOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createWorkOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrder", {externalId: "value"});

    check areaClient->updateWorkOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/workOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWorkOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/workOrder/eid:EXT-42", {});

    check areaClient->deleteWorkOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/workOrder/42");

    netsuite:RecordLocation? assemblyBuildLocation = check areaClient->transformWorkOrderToAssemblyBuild("42");
    test:assertEquals(assemblyBuildLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrder/42/!transform/assemblyBuild", {});

    netsuite:RecordLocation? workOrderCloseLocation = check areaClient->transformWorkOrderToWorkOrderClose("42");
    test:assertEquals(workOrderCloseLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrder/42/!transform/workOrderClose", {});

    netsuite:RecordLocation? workOrderCompletionLocation = check areaClient->transformWorkOrderToWorkOrderCompletion("42");
    test:assertEquals(workOrderCompletionLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrder/42/!transform/workOrderCompletion", {});

    netsuite:RecordLocation? workOrderIssueLocation = check areaClient->transformWorkOrderToWorkOrderIssue("42");
    test:assertEquals(workOrderIssueLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrder/42/!transform/workOrderIssue", {});
}

@test:Config {}
function testWorkOrderIssueOperations() returns error? {
    netsuite:WorkOrderIssue fetched = check areaClient->getWorkOrderIssue("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/workOrderIssue/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWorkOrderIssues('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/workOrderIssue?limit=5");

    netsuite:RecordLocation created = check areaClient->createWorkOrderIssue({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrderIssue", {externalId: "value"});

    check areaClient->updateWorkOrderIssue("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/workOrderIssue/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWorkOrderIssue("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/workOrderIssue/eid:EXT-42", {});

    check areaClient->deleteWorkOrderIssue("42");
    assertRequest("DELETE", "/services/rest/record/v1/workOrderIssue/42");
}

@test:Config {}
function testWorkOrderCompletionOperations() returns error? {
    netsuite:WorkOrderCompletion fetched = check areaClient->getWorkOrderCompletion("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/workOrderCompletion/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWorkOrderCompletions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/workOrderCompletion?limit=5");

    netsuite:RecordLocation created = check areaClient->createWorkOrderCompletion({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrderCompletion", {externalId: "value"});

    check areaClient->updateWorkOrderCompletion("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/workOrderCompletion/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWorkOrderCompletion("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/workOrderCompletion/eid:EXT-42", {});

    check areaClient->deleteWorkOrderCompletion("42");
    assertRequest("DELETE", "/services/rest/record/v1/workOrderCompletion/42");
}

@test:Config {}
function testWorkOrderCloseOperations() returns error? {
    netsuite:WorkOrderClose fetched = check areaClient->getWorkOrderClose("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/workOrderClose/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWorkOrderCloses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/workOrderClose?limit=5");

    netsuite:RecordLocation created = check areaClient->createWorkOrderClose({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/workOrderClose", {externalId: "value"});

    check areaClient->updateWorkOrderClose("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/workOrderClose/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWorkOrderClose("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/workOrderClose/eid:EXT-42", {});

    check areaClient->deleteWorkOrderClose("42");
    assertRequest("DELETE", "/services/rest/record/v1/workOrderClose/42");
}

@test:Config {}
function testAssemblyBuildOperations() returns error? {
    netsuite:AssemblyBuild fetched = check areaClient->getAssemblyBuild("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/assemblyBuild/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAssemblyBuilds('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/assemblyBuild?limit=5");

    netsuite:RecordLocation created = check areaClient->createAssemblyBuild({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyBuild", {externalId: "value"});

    check areaClient->updateAssemblyBuild("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/assemblyBuild/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAssemblyBuild("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/assemblyBuild/eid:EXT-42", {});

    check areaClient->deleteAssemblyBuild("42");
    assertRequest("DELETE", "/services/rest/record/v1/assemblyBuild/42");

    netsuite:RecordLocation? assemblyUnbuildLocation = check areaClient->transformAssemblyBuildToAssemblyUnbuild("42");
    test:assertEquals(assemblyUnbuildLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyBuild/42/!transform/assemblyUnbuild", {});
}

@test:Config {}
function testAssemblyUnbuildOperations() returns error? {
    netsuite:AssemblyUnbuild fetched = check areaClient->getAssemblyUnbuild("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/assemblyUnbuild/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAssemblyUnbuilds('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/assemblyUnbuild?limit=5");

    netsuite:RecordLocation created = check areaClient->createAssemblyUnbuild({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyUnbuild", {externalId: "value"});

    check areaClient->updateAssemblyUnbuild("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/assemblyUnbuild/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAssemblyUnbuild("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/assemblyUnbuild/eid:EXT-42", {});

    check areaClient->deleteAssemblyUnbuild("42");
    assertRequest("DELETE", "/services/rest/record/v1/assemblyUnbuild/42");
}

@test:Config {}
function testItemSupplyPlanOperations() returns error? {
    netsuite:ItemSupplyPlan fetched = check areaClient->getItemSupplyPlan("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemSupplyPlan/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemSupplyPlans('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemSupplyPlan?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemSupplyPlan({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemSupplyPlan", {externalId: "value"});

    check areaClient->updateItemSupplyPlan("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemSupplyPlan/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemSupplyPlan("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemSupplyPlan/eid:EXT-42", {});

    check areaClient->deleteItemSupplyPlan("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemSupplyPlan/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteBom(" ");
    test:assertTrue(result is netsuite:Error);
}
