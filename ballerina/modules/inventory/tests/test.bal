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

const MOCK_URL = "http://localhost:9599";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9599) {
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
function testInventoryItemOperations() returns error? {
    netsuite:InventoryItem fetched = check areaClient->getInventoryItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryItem", {externalId: "value"});

    check areaClient->updateInventoryItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryItem/eid:EXT-42", {});

    check areaClient->deleteInventoryItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryItem/42");
}

@test:Config {}
function testLotNumberedInventoryItemOperations() returns error? {
    netsuite:LotNumberedInventoryItem fetched = check areaClient->getLotNumberedInventoryItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/lotNumberedInventoryItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listLotNumberedInventoryItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/lotNumberedInventoryItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createLotNumberedInventoryItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/lotNumberedInventoryItem", {externalId: "value"});

    check areaClient->updateLotNumberedInventoryItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/lotNumberedInventoryItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertLotNumberedInventoryItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/lotNumberedInventoryItem/eid:EXT-42", {});

    check areaClient->deleteLotNumberedInventoryItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/lotNumberedInventoryItem/42");
}

@test:Config {}
function testSerializedInventoryItemOperations() returns error? {
    netsuite:SerializedInventoryItem fetched = check areaClient->getSerializedInventoryItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/serializedInventoryItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSerializedInventoryItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/serializedInventoryItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createSerializedInventoryItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/serializedInventoryItem", {externalId: "value"});

    check areaClient->updateSerializedInventoryItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/serializedInventoryItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSerializedInventoryItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/serializedInventoryItem/eid:EXT-42", {});

    check areaClient->deleteSerializedInventoryItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/serializedInventoryItem/42");
}

@test:Config {}
function testAssemblyItemOperations() returns error? {
    netsuite:AssemblyItem fetched = check areaClient->getAssemblyItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/assemblyItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAssemblyItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/assemblyItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createAssemblyItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyItem", {externalId: "value"});

    check areaClient->updateAssemblyItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/assemblyItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAssemblyItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/assemblyItem/eid:EXT-42", {});

    check areaClient->deleteAssemblyItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/assemblyItem/42");

    netsuite:RecordLocation? assemblyBuildLocation = check areaClient->transformAssemblyItemToAssemblyBuild("42");
    test:assertEquals(assemblyBuildLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyItem/42/!transform/assemblyBuild", {});

    netsuite:RecordLocation? workOrderLocation = check areaClient->transformAssemblyItemToWorkOrder("42");
    test:assertEquals(workOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/assemblyItem/42/!transform/workOrder", {});
}

@test:Config {}
function testLotNumberedAssemblyItemOperations() returns error? {
    netsuite:LotNumberedAssemblyItem fetched = check areaClient->getLotNumberedAssemblyItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/lotNumberedAssemblyItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listLotNumberedAssemblyItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/lotNumberedAssemblyItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createLotNumberedAssemblyItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/lotNumberedAssemblyItem", {externalId: "value"});

    check areaClient->updateLotNumberedAssemblyItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/lotNumberedAssemblyItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertLotNumberedAssemblyItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/lotNumberedAssemblyItem/eid:EXT-42", {});

    check areaClient->deleteLotNumberedAssemblyItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/lotNumberedAssemblyItem/42");
}

@test:Config {}
function testSerializedAssemblyItemOperations() returns error? {
    netsuite:SerializedAssemblyItem fetched = check areaClient->getSerializedAssemblyItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/serializedAssemblyItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSerializedAssemblyItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/serializedAssemblyItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createSerializedAssemblyItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/serializedAssemblyItem", {externalId: "value"});

    check areaClient->updateSerializedAssemblyItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/serializedAssemblyItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSerializedAssemblyItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/serializedAssemblyItem/eid:EXT-42", {});

    check areaClient->deleteSerializedAssemblyItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/serializedAssemblyItem/42");
}

@test:Config {}
function testKitItemOperations() returns error? {
    netsuite:KitItem fetched = check areaClient->getKitItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/kitItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listKitItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/kitItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createKitItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/kitItem", {externalId: "value"});

    check areaClient->updateKitItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/kitItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertKitItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/kitItem/eid:EXT-42", {});

    check areaClient->deleteKitItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/kitItem/42");
}

@test:Config {}
function testItemGroupOperations() returns error? {
    netsuite:ItemGroup fetched = check areaClient->getItemGroup("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemGroup/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemGroups('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemGroup?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemGroup({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemGroup", {externalId: "value"});

    check areaClient->updateItemGroup("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemGroup/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemGroup("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemGroup/eid:EXT-42", {});

    check areaClient->deleteItemGroup("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemGroup/42");
}

@test:Config {}
function testNonInventoryPurchaseItemOperations() returns error? {
    netsuite:NonInventoryPurchaseItem fetched = check areaClient->getNonInventoryPurchaseItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/nonInventoryPurchaseItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listNonInventoryPurchaseItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/nonInventoryPurchaseItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createNonInventoryPurchaseItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/nonInventoryPurchaseItem", {externalId: "value"});

    check areaClient->updateNonInventoryPurchaseItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/nonInventoryPurchaseItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertNonInventoryPurchaseItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/nonInventoryPurchaseItem/eid:EXT-42", {});

    check areaClient->deleteNonInventoryPurchaseItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/nonInventoryPurchaseItem/42");
}

@test:Config {}
function testNonInventoryResaleItemOperations() returns error? {
    netsuite:NonInventoryResaleItem fetched = check areaClient->getNonInventoryResaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/nonInventoryResaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listNonInventoryResaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/nonInventoryResaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createNonInventoryResaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/nonInventoryResaleItem", {externalId: "value"});

    check areaClient->updateNonInventoryResaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/nonInventoryResaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertNonInventoryResaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/nonInventoryResaleItem/eid:EXT-42", {});

    check areaClient->deleteNonInventoryResaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/nonInventoryResaleItem/42");
}

@test:Config {}
function testNonInventorySaleItemOperations() returns error? {
    netsuite:NonInventorySaleItem fetched = check areaClient->getNonInventorySaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/nonInventorySaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listNonInventorySaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/nonInventorySaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createNonInventorySaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/nonInventorySaleItem", {externalId: "value"});

    check areaClient->updateNonInventorySaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/nonInventorySaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertNonInventorySaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/nonInventorySaleItem/eid:EXT-42", {});

    check areaClient->deleteNonInventorySaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/nonInventorySaleItem/42");
}

@test:Config {}
function testServicePurchaseItemOperations() returns error? {
    netsuite:ServicePurchaseItem fetched = check areaClient->getServicePurchaseItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/servicePurchaseItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listServicePurchaseItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/servicePurchaseItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createServicePurchaseItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/servicePurchaseItem", {externalId: "value"});

    check areaClient->updateServicePurchaseItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/servicePurchaseItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertServicePurchaseItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/servicePurchaseItem/eid:EXT-42", {});

    check areaClient->deleteServicePurchaseItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/servicePurchaseItem/42");
}

@test:Config {}
function testServiceResaleItemOperations() returns error? {
    netsuite:ServiceResaleItem fetched = check areaClient->getServiceResaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/serviceResaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listServiceResaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/serviceResaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createServiceResaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/serviceResaleItem", {externalId: "value"});

    check areaClient->updateServiceResaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/serviceResaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertServiceResaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/serviceResaleItem/eid:EXT-42", {});

    check areaClient->deleteServiceResaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/serviceResaleItem/42");
}

@test:Config {}
function testServiceSaleItemOperations() returns error? {
    netsuite:ServiceSaleItem fetched = check areaClient->getServiceSaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/serviceSaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listServiceSaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/serviceSaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createServiceSaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/serviceSaleItem", {externalId: "value"});

    check areaClient->updateServiceSaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/serviceSaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertServiceSaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/serviceSaleItem/eid:EXT-42", {});

    check areaClient->deleteServiceSaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/serviceSaleItem/42");
}

@test:Config {}
function testOtherChargePurchaseItemOperations() returns error? {
    netsuite:OtherChargePurchaseItem fetched = check areaClient->getOtherChargePurchaseItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/otherChargePurchaseItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOtherChargePurchaseItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/otherChargePurchaseItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createOtherChargePurchaseItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/otherChargePurchaseItem", {externalId: "value"});

    check areaClient->updateOtherChargePurchaseItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/otherChargePurchaseItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOtherChargePurchaseItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/otherChargePurchaseItem/eid:EXT-42", {});

    check areaClient->deleteOtherChargePurchaseItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/otherChargePurchaseItem/42");
}

@test:Config {}
function testOtherChargeResaleItemOperations() returns error? {
    netsuite:OtherChargeResaleItem fetched = check areaClient->getOtherChargeResaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/otherChargeResaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOtherChargeResaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/otherChargeResaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createOtherChargeResaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/otherChargeResaleItem", {externalId: "value"});

    check areaClient->updateOtherChargeResaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/otherChargeResaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOtherChargeResaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/otherChargeResaleItem/eid:EXT-42", {});

    check areaClient->deleteOtherChargeResaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/otherChargeResaleItem/42");
}

@test:Config {}
function testOtherChargeSaleItemOperations() returns error? {
    netsuite:OtherChargeSaleItem fetched = check areaClient->getOtherChargeSaleItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/otherChargeSaleItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOtherChargeSaleItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/otherChargeSaleItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createOtherChargeSaleItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/otherChargeSaleItem", {externalId: "value"});

    check areaClient->updateOtherChargeSaleItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/otherChargeSaleItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOtherChargeSaleItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/otherChargeSaleItem/eid:EXT-42", {});

    check areaClient->deleteOtherChargeSaleItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/otherChargeSaleItem/42");
}

@test:Config {}
function testDescriptionItemOperations() returns error? {
    netsuite:DescriptionItem fetched = check areaClient->getDescriptionItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/descriptionItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDescriptionItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/descriptionItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createDescriptionItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/descriptionItem", {externalId: "value"});

    check areaClient->updateDescriptionItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/descriptionItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDescriptionItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/descriptionItem/eid:EXT-42", {});

    check areaClient->deleteDescriptionItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/descriptionItem/42");
}

@test:Config {}
function testDiscountItemOperations() returns error? {
    netsuite:DiscountItem fetched = check areaClient->getDiscountItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/discountItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDiscountItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/discountItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createDiscountItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/discountItem", {externalId: "value"});

    check areaClient->updateDiscountItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/discountItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDiscountItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/discountItem/eid:EXT-42", {});

    check areaClient->deleteDiscountItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/discountItem/42");
}

@test:Config {}
function testMarkupItemOperations() returns error? {
    netsuite:MarkupItem fetched = check areaClient->getMarkupItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/markupItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listMarkupItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/markupItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createMarkupItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/markupItem", {externalId: "value"});

    check areaClient->updateMarkupItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/markupItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertMarkupItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/markupItem/eid:EXT-42", {});

    check areaClient->deleteMarkupItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/markupItem/42");
}

@test:Config {}
function testPaymentItemOperations() returns error? {
    netsuite:PaymentItem fetched = check areaClient->getPaymentItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentItem", {externalId: "value"});

    check areaClient->updatePaymentItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentItem/eid:EXT-42", {});

    check areaClient->deletePaymentItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentItem/42");
}

@test:Config {}
function testSubtotalItemOperations() returns error? {
    netsuite:SubtotalItem fetched = check areaClient->getSubtotalItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subtotalItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubtotalItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subtotalItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubtotalItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subtotalItem", {externalId: "value"});

    check areaClient->updateSubtotalItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subtotalItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubtotalItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subtotalItem/eid:EXT-42", {});

    check areaClient->deleteSubtotalItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/subtotalItem/42");
}

@test:Config {}
function testDownloadItemOperations() returns error? {
    netsuite:DownloadItem fetched = check areaClient->getDownloadItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/downloadItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDownloadItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/downloadItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createDownloadItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/downloadItem", {externalId: "value"});

    check areaClient->updateDownloadItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/downloadItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDownloadItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/downloadItem/eid:EXT-42", {});

    check areaClient->deleteDownloadItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/downloadItem/42");
}

@test:Config {}
function testGiftCertificateItemOperations() returns error? {
    netsuite:GiftCertificateItem fetched = check areaClient->getGiftCertificateItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/giftCertificateItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGiftCertificateItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/giftCertificateItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createGiftCertificateItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/giftCertificateItem", {externalId: "value"});

    check areaClient->updateGiftCertificateItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/giftCertificateItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGiftCertificateItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/giftCertificateItem/eid:EXT-42", {});

    check areaClient->deleteGiftCertificateItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/giftCertificateItem/42");
}

@test:Config {}
function testGiftCertificateOperations() returns error? {
    netsuite:GiftCertificate fetched = check areaClient->getGiftCertificate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/giftCertificate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGiftCertificates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/giftCertificate?limit=5");

    check areaClient->updateGiftCertificate("42", {name: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/giftCertificate/42", {name: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGiftCertificate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/giftCertificate/eid:EXT-42", {});
}

@test:Config {}
function testItemCollectionOperations() returns error? {
    netsuite:ItemCollection fetched = check areaClient->getItemCollection("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemCollection/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemCollections('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemCollection?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemCollection({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemCollection", {externalId: "value"});

    check areaClient->updateItemCollection("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemCollection/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemCollection("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemCollection/eid:EXT-42", {});

    check areaClient->deleteItemCollection("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemCollection/42");
}

@test:Config {}
function testItemRevisionOperations() returns error? {
    netsuite:ItemRevision fetched = check areaClient->getItemRevision("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemRevision/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemRevisions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemRevision?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemRevision({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemRevision", {externalId: "value"});

    check areaClient->updateItemRevision("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemRevision/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemRevision("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemRevision/eid:EXT-42", {});

    check areaClient->deleteItemRevision("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemRevision/42");
}

@test:Config {}
function testUnitsTypeOperations() returns error? {
    netsuite:UnitsType fetched = check areaClient->getUnitsType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/unitsType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listUnitsTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/unitsType?limit=5");

    netsuite:RecordLocation created = check areaClient->createUnitsType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/unitsType", {externalId: "value"});

    check areaClient->updateUnitsType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/unitsType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertUnitsType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/unitsType/eid:EXT-42", {});

    check areaClient->deleteUnitsType("42");
    assertRequest("DELETE", "/services/rest/record/v1/unitsType/42");
}

@test:Config {}
function testPriceLevelOperations() returns error? {
    netsuite:PriceLevel fetched = check areaClient->getPriceLevel("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/priceLevel/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPriceLevels('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/priceLevel?limit=5");

    netsuite:RecordLocation created = check areaClient->createPriceLevel({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/priceLevel", {externalId: "value"});

    check areaClient->updatePriceLevel("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/priceLevel/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPriceLevel("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/priceLevel/eid:EXT-42", {});

    check areaClient->deletePriceLevel("42");
    assertRequest("DELETE", "/services/rest/record/v1/priceLevel/42");
}

@test:Config {}
function testPricingGroupOperations() returns error? {
    netsuite:PricingGroup fetched = check areaClient->getPricingGroup("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/pricingGroup/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPricingGroups('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/pricingGroup?limit=5");

    netsuite:RecordLocation created = check areaClient->createPricingGroup({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/pricingGroup", {externalId: "value"});

    check areaClient->updatePricingGroup("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/pricingGroup/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPricingGroup("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/pricingGroup/eid:EXT-42", {});

    check areaClient->deletePricingGroup("42");
    assertRequest("DELETE", "/services/rest/record/v1/pricingGroup/42");
}

@test:Config {}
function testCostCategoryOperations() returns error? {
    netsuite:CostCategory fetched = check areaClient->getCostCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/costCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCostCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/costCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createCostCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/costCategory", {externalId: "value"});

    check areaClient->updateCostCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/costCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCostCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/costCategory/eid:EXT-42", {});

    check areaClient->deleteCostCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/costCategory/42");
}

@test:Config {}
function testMerchandiseHierarchyLevelOperations() returns error? {
    netsuite:MerchandiseHierarchyLevel fetched = check areaClient->getMerchandiseHierarchyLevel("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyLevel/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listMerchandiseHierarchyLevels('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyLevel?limit=5");

    netsuite:RecordLocation created = check areaClient->createMerchandiseHierarchyLevel({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/merchandiseHierarchyLevel", {externalId: "value"});

    check areaClient->updateMerchandiseHierarchyLevel("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/merchandiseHierarchyLevel/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertMerchandiseHierarchyLevel("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/merchandiseHierarchyLevel/eid:EXT-42", {});

    check areaClient->deleteMerchandiseHierarchyLevel("42");
    assertRequest("DELETE", "/services/rest/record/v1/merchandiseHierarchyLevel/42");
}

@test:Config {}
function testMerchandiseHierarchyNodeOperations() returns error? {
    netsuite:MerchandiseHierarchyNode fetched = check areaClient->getMerchandiseHierarchyNode("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyNode/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listMerchandiseHierarchyNodes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyNode?limit=5");

    netsuite:RecordLocation created = check areaClient->createMerchandiseHierarchyNode({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/merchandiseHierarchyNode", {externalId: "value"});

    check areaClient->updateMerchandiseHierarchyNode("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/merchandiseHierarchyNode/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertMerchandiseHierarchyNode("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/merchandiseHierarchyNode/eid:EXT-42", {});

    check areaClient->deleteMerchandiseHierarchyNode("42");
    assertRequest("DELETE", "/services/rest/record/v1/merchandiseHierarchyNode/42");
}

@test:Config {}
function testMerchandiseHierarchyVersionOperations() returns error? {
    netsuite:MerchandiseHierarchyVersion fetched = check areaClient->getMerchandiseHierarchyVersion("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyVersion/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listMerchandiseHierarchyVersions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/merchandiseHierarchyVersion?limit=5");

    netsuite:RecordLocation created = check areaClient->createMerchandiseHierarchyVersion({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/merchandiseHierarchyVersion", {externalId: "value"});

    check areaClient->updateMerchandiseHierarchyVersion("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/merchandiseHierarchyVersion/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertMerchandiseHierarchyVersion("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/merchandiseHierarchyVersion/eid:EXT-42", {});

    check areaClient->deleteMerchandiseHierarchyVersion("42");
    assertRequest("DELETE", "/services/rest/record/v1/merchandiseHierarchyVersion/42");
}

@test:Config {}
function testCommerceCategoryOperations() returns error? {
    netsuite:CommerceCategory fetched = check areaClient->getCommerceCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/commerceCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCommerceCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/commerceCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createCommerceCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/commerceCategory", {externalId: "value"});

    check areaClient->updateCommerceCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/commerceCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCommerceCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/commerceCategory/eid:EXT-42", {});

    check areaClient->deleteCommerceCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/commerceCategory/42");
}

@test:Config {}
function testSiteCategoryOperations() returns error? {
    netsuite:SiteCategory fetched = check areaClient->getSiteCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/siteCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSiteCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/siteCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createSiteCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/siteCategory", {externalId: "value"});

    check areaClient->updateSiteCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/siteCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSiteCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/siteCategory/eid:EXT-42", {});

    check areaClient->deleteSiteCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/siteCategory/42");
}

@test:Config {}
function testShipItemOperations() returns error? {
    netsuite:ShipItem fetched = check areaClient->getShipItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/shipItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listShipItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/shipItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createShipItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/shipItem", {externalId: "value"});

    check areaClient->updateShipItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/shipItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertShipItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/shipItem/eid:EXT-42", {});

    check areaClient->deleteShipItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/shipItem/42");
}

@test:Config {}
function testBinOperations() returns error? {
    netsuite:Bin fetched = check areaClient->getBin("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bin/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBins('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bin?limit=5");

    netsuite:RecordLocation created = check areaClient->createBin({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/bin", {externalId: "value"});

    check areaClient->updateBin("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/bin/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBin("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/bin/eid:EXT-42", {});

    check areaClient->deleteBin("42");
    assertRequest("DELETE", "/services/rest/record/v1/bin/42");
}

@test:Config {}
function testBinTransferOperations() returns error? {
    netsuite:BinTransfer fetched = check areaClient->getBinTransfer("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/binTransfer/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBinTransfers('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/binTransfer?limit=5");

    netsuite:RecordLocation created = check areaClient->createBinTransfer({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/binTransfer", {externalId: "value"});

    check areaClient->updateBinTransfer("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/binTransfer/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBinTransfer("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/binTransfer/eid:EXT-42", {});

    check areaClient->deleteBinTransfer("42");
    assertRequest("DELETE", "/services/rest/record/v1/binTransfer/42");
}

@test:Config {}
function testBinWorksheetOperations() returns error? {
    netsuite:BinWorksheet fetched = check areaClient->getBinWorksheet("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/binWorksheet/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBinWorksheets('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/binWorksheet?limit=5");

    netsuite:RecordLocation created = check areaClient->createBinWorksheet({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/binWorksheet", {externalId: "value"});

    check areaClient->updateBinWorksheet("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/binWorksheet/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBinWorksheet("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/binWorksheet/eid:EXT-42", {});

    check areaClient->deleteBinWorksheet("42");
    assertRequest("DELETE", "/services/rest/record/v1/binWorksheet/42");
}

@test:Config {}
function testInventoryAdjustmentOperations() returns error? {
    netsuite:InventoryAdjustment fetched = check areaClient->getInventoryAdjustment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryAdjustment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryAdjustments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryAdjustment?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryAdjustment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryAdjustment", {externalId: "value"});

    check areaClient->updateInventoryAdjustment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryAdjustment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryAdjustment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryAdjustment/eid:EXT-42", {});

    check areaClient->deleteInventoryAdjustment("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryAdjustment/42");
}

@test:Config {}
function testInventoryCostRevaluationOperations() returns error? {
    netsuite:InventoryCostRevaluation fetched = check areaClient->getInventoryCostRevaluation("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryCostRevaluation/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryCostRevaluations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryCostRevaluation?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryCostRevaluation({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryCostRevaluation", {externalId: "value"});

    check areaClient->updateInventoryCostRevaluation("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryCostRevaluation/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryCostRevaluation("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryCostRevaluation/eid:EXT-42", {});

    check areaClient->deleteInventoryCostRevaluation("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryCostRevaluation/42");
}

@test:Config {}
function testInventoryCountOperations() returns error? {
    netsuite:InventoryCount fetched = check areaClient->getInventoryCount("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryCount/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryCounts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryCount?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryCount({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryCount", {externalId: "value"});

    check areaClient->updateInventoryCount("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryCount/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryCount("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryCount/eid:EXT-42", {});

    check areaClient->deleteInventoryCount("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryCount/42");
}

@test:Config {}
function testInventoryNumberOperations() returns error? {
    netsuite:InventoryNumber fetched = check areaClient->getInventoryNumber("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryNumber/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryNumbers('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryNumber?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryNumber({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryNumber", {externalId: "value"});

    check areaClient->updateInventoryNumber("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryNumber/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryNumber("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryNumber/eid:EXT-42", {});

    check areaClient->deleteInventoryNumber("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryNumber/42");
}

@test:Config {}
function testInventoryStatusOperations() returns error? {
    netsuite:InventoryStatus fetched = check areaClient->getInventoryStatus("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryStatus/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryStatuses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryStatus?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryStatus({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryStatus", {externalId: "value"});

    check areaClient->updateInventoryStatus("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryStatus/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryStatus("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryStatus/eid:EXT-42", {});

    check areaClient->deleteInventoryStatus("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryStatus/42");
}

@test:Config {}
function testInventoryTransferOperations() returns error? {
    netsuite:InventoryTransfer fetched = check areaClient->getInventoryTransfer("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inventoryTransfer/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInventoryTransfers('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inventoryTransfer?limit=5");

    netsuite:RecordLocation created = check areaClient->createInventoryTransfer({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inventoryTransfer", {externalId: "value"});

    check areaClient->updateInventoryTransfer("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inventoryTransfer/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInventoryTransfer("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inventoryTransfer/eid:EXT-42", {});

    check areaClient->deleteInventoryTransfer("42");
    assertRequest("DELETE", "/services/rest/record/v1/inventoryTransfer/42");
}

@test:Config {}
function testTransferOrderOperations() returns error? {
    netsuite:TransferOrder fetched = check areaClient->getTransferOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/transferOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTransferOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/transferOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createTransferOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/transferOrder", {externalId: "value"});

    check areaClient->updateTransferOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/transferOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTransferOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/transferOrder/eid:EXT-42", {});

    check areaClient->deleteTransferOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/transferOrder/42");

    netsuite:RecordLocation? itemFulfillmentLocation = check areaClient->transformTransferOrderToItemFulfillment("42");
    test:assertEquals(itemFulfillmentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/transferOrder/42/!transform/itemFulfillment", {});

    netsuite:RecordLocation? itemReceiptLocation = check areaClient->transformTransferOrderToItemReceipt("42");
    test:assertEquals(itemReceiptLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/transferOrder/42/!transform/itemReceipt", {});
}

@test:Config {}
function testIntercompanyTransferOrderOperations() returns error? {
    netsuite:IntercompanyTransferOrder fetched = check areaClient->getIntercompanyTransferOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/intercompanyTransferOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listIntercompanyTransferOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/intercompanyTransferOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createIntercompanyTransferOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/intercompanyTransferOrder", {externalId: "value"});

    check areaClient->updateIntercompanyTransferOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/intercompanyTransferOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertIntercompanyTransferOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/intercompanyTransferOrder/eid:EXT-42", {});

    check areaClient->deleteIntercompanyTransferOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/intercompanyTransferOrder/42");

    netsuite:RecordLocation? itemFulfillmentLocation = check areaClient->transformIntercompanyTransferOrderToItemFulfillment("42");
    test:assertEquals(itemFulfillmentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/intercompanyTransferOrder/42/!transform/itemFulfillment", {});

    netsuite:RecordLocation? itemReceiptLocation = check areaClient->transformIntercompanyTransferOrderToItemReceipt("42");
    test:assertEquals(itemReceiptLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/intercompanyTransferOrder/42/!transform/itemReceipt", {});
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteInventoryItem(" ");
    test:assertTrue(result is netsuite:Error);
}
