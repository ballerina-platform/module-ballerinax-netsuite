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

const MOCK_URL = "http://localhost:9598";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9598) {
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
function testVendorOperations() returns error? {
    netsuite:Vendor fetched = check areaClient->getVendor("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendor/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendors('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendor?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendor({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendor", {externalId: "value"});

    check areaClient->updateVendor("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendor/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendor("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendor/eid:EXT-42", {});

    check areaClient->deleteVendor("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendor/42");

    netsuite:RecordLocation? customerLocation = check areaClient->transformVendorToCustomer("42");
    test:assertEquals(customerLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendor/42/!transform/customer", {});

    netsuite:RecordLocation? purchaseOrderLocation = check areaClient->transformVendorToPurchaseOrder("42");
    test:assertEquals(purchaseOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendor/42/!transform/purchaseOrder", {});

    netsuite:RecordLocation? vendorBillLocation = check areaClient->transformVendorToVendorBill("42");
    test:assertEquals(vendorBillLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendor/42/!transform/vendorBill", {});

    netsuite:RecordLocation? vendorPaymentLocation = check areaClient->transformVendorToVendorPayment("42");
    test:assertEquals(vendorPaymentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendor/42/!transform/vendorPayment", {});
}

@test:Config {}
function testVendorCategoryOperations() returns error? {
    netsuite:VendorCategory fetched = check areaClient->getVendorCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorCategory", {externalId: "value"});

    check areaClient->updateVendorCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorCategory/eid:EXT-42", {});

    check areaClient->deleteVendorCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorCategory/42");
}

@test:Config {}
function testVendorSubsidiaryRelationshipOperations() returns error? {
    netsuite:VendorSubsidiaryRelationship fetched = check areaClient->getVendorSubsidiaryRelationship("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorSubsidiaryRelationship/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorSubsidiaryRelationships('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorSubsidiaryRelationship?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorSubsidiaryRelationship({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorSubsidiaryRelationship", {externalId: "value"});

    check areaClient->updateVendorSubsidiaryRelationship("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorSubsidiaryRelationship/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorSubsidiaryRelationship("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorSubsidiaryRelationship/eid:EXT-42", {});

    check areaClient->deleteVendorSubsidiaryRelationship("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorSubsidiaryRelationship/42");
}

@test:Config {}
function testPurchaseRequisitionOperations() returns error? {
    netsuite:PurchaseRequisition fetched = check areaClient->getPurchaseRequisition("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/purchaseRequisition/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPurchaseRequisitions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/purchaseRequisition?limit=5");

    netsuite:RecordLocation created = check areaClient->createPurchaseRequisition({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseRequisition", {externalId: "value"});

    check areaClient->updatePurchaseRequisition("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/purchaseRequisition/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPurchaseRequisition("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/purchaseRequisition/eid:EXT-42", {});

    check areaClient->deletePurchaseRequisition("42");
    assertRequest("DELETE", "/services/rest/record/v1/purchaseRequisition/42");

    netsuite:RecordLocation? purchaseOrderLocation = check areaClient->transformPurchaseRequisitionToPurchaseOrder("42");
    test:assertEquals(purchaseOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseRequisition/42/!transform/purchaseOrder", {});
}

@test:Config {}
function testPurchaseContractOperations() returns error? {
    netsuite:PurchaseContract fetched = check areaClient->getPurchaseContract("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/purchaseContract/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPurchaseContracts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/purchaseContract?limit=5");

    netsuite:RecordLocation created = check areaClient->createPurchaseContract({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseContract", {externalId: "value"});

    check areaClient->updatePurchaseContract("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/purchaseContract/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPurchaseContract("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/purchaseContract/eid:EXT-42", {});

    check areaClient->deletePurchaseContract("42");
    assertRequest("DELETE", "/services/rest/record/v1/purchaseContract/42");
}

@test:Config {}
function testBlanketPurchaseOrderOperations() returns error? {
    netsuite:BlanketPurchaseOrder fetched = check areaClient->getBlanketPurchaseOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/blanketPurchaseOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBlanketPurchaseOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/blanketPurchaseOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createBlanketPurchaseOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/blanketPurchaseOrder", {externalId: "value"});

    check areaClient->updateBlanketPurchaseOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/blanketPurchaseOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBlanketPurchaseOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/blanketPurchaseOrder/eid:EXT-42", {});

    check areaClient->deleteBlanketPurchaseOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/blanketPurchaseOrder/42");
}

@test:Config {}
function testPurchaseOrderOperations() returns error? {
    netsuite:PurchaseOrder fetched = check areaClient->getPurchaseOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/purchaseOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPurchaseOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/purchaseOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createPurchaseOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseOrder", {externalId: "value"});

    check areaClient->updatePurchaseOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/purchaseOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPurchaseOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/purchaseOrder/eid:EXT-42", {});

    check areaClient->deletePurchaseOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/purchaseOrder/42");

    netsuite:RecordLocation? itemReceiptLocation = check areaClient->transformPurchaseOrderToItemReceipt("42");
    test:assertEquals(itemReceiptLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseOrder/42/!transform/itemReceipt", {});

    netsuite:RecordLocation? vendorBillLocation = check areaClient->transformPurchaseOrderToVendorBill("42");
    test:assertEquals(vendorBillLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseOrder/42/!transform/vendorBill", {});

    netsuite:RecordLocation? vendorReturnAuthorizationLocation = check areaClient->transformPurchaseOrderToVendorReturnAuthorization("42");
    test:assertEquals(vendorReturnAuthorizationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/purchaseOrder/42/!transform/vendorReturnAuthorization", {});
}

@test:Config {}
function testInboundShipmentOperations() returns error? {
    netsuite:InboundShipment fetched = check areaClient->getInboundShipment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/inboundShipment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInboundShipments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/inboundShipment?limit=5");

    netsuite:RecordLocation created = check areaClient->createInboundShipment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/inboundShipment", {externalId: "value"});

    check areaClient->updateInboundShipment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/inboundShipment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInboundShipment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/inboundShipment/eid:EXT-42", {});

    check areaClient->deleteInboundShipment("42");
    assertRequest("DELETE", "/services/rest/record/v1/inboundShipment/42");
}

@test:Config {}
function testItemReceiptOperations() returns error? {
    netsuite:ItemReceipt fetched = check areaClient->getItemReceipt("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemReceipt/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemReceipts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemReceipt?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemReceipt({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemReceipt", {externalId: "value"});

    check areaClient->updateItemReceipt("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemReceipt/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemReceipt("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemReceipt/eid:EXT-42", {});

    check areaClient->deleteItemReceipt("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemReceipt/42");
}

@test:Config {}
function testVendorBillOperations() returns error? {
    netsuite:VendorBill fetched = check areaClient->getVendorBill("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorBill/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorBills('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorBill?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorBill({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorBill", {externalId: "value"});

    check areaClient->updateVendorBill("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorBill/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorBill("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorBill/eid:EXT-42", {});

    check areaClient->deleteVendorBill("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorBill/42");

    netsuite:RecordLocation? vendorCreditLocation = check areaClient->transformVendorBillToVendorCredit("42");
    test:assertEquals(vendorCreditLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorBill/42/!transform/vendorCredit", {});

    netsuite:RecordLocation? vendorPaymentLocation = check areaClient->transformVendorBillToVendorPayment("42");
    test:assertEquals(vendorPaymentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorBill/42/!transform/vendorPayment", {});

    netsuite:RecordLocation? vendorReturnAuthorizationLocation = check areaClient->transformVendorBillToVendorReturnAuthorization("42");
    test:assertEquals(vendorReturnAuthorizationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorBill/42/!transform/vendorReturnAuthorization", {});
}

@test:Config {}
function testVendorPaymentOperations() returns error? {
    netsuite:VendorPayment fetched = check areaClient->getVendorPayment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorPayment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorPayments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorPayment?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorPayment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorPayment", {externalId: "value"});

    check areaClient->updateVendorPayment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorPayment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorPayment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorPayment/eid:EXT-42", {});

    check areaClient->deleteVendorPayment("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorPayment/42");
}

@test:Config {}
function testVendorPrepaymentOperations() returns error? {
    netsuite:VendorPrepayment fetched = check areaClient->getVendorPrepayment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorPrepayment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorPrepayments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorPrepayment?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorPrepayment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorPrepayment", {externalId: "value"});

    check areaClient->updateVendorPrepayment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorPrepayment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorPrepayment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorPrepayment/eid:EXT-42", {});

    check areaClient->deleteVendorPrepayment("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorPrepayment/42");

    netsuite:RecordLocation? vendorPrepaymentApplicationLocation = check areaClient->transformVendorPrepaymentToVendorPrepaymentApplication("42");
    test:assertEquals(vendorPrepaymentApplicationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorPrepayment/42/!transform/vendorPrepaymentApplication", {});
}

@test:Config {}
function testVendorPrepaymentApplicationOperations() returns error? {
    netsuite:VendorPrepaymentApplication fetched = check areaClient->getVendorPrepaymentApplication("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorPrepaymentApplication/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorPrepaymentApplications('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorPrepaymentApplication?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorPrepaymentApplication({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorPrepaymentApplication", {externalId: "value"});

    check areaClient->updateVendorPrepaymentApplication("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorPrepaymentApplication/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorPrepaymentApplication("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorPrepaymentApplication/eid:EXT-42", {});

    check areaClient->deleteVendorPrepaymentApplication("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorPrepaymentApplication/42");
}

@test:Config {}
function testVendorCreditOperations() returns error? {
    netsuite:VendorCredit fetched = check areaClient->getVendorCredit("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorCredit/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorCredits('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorCredit?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorCredit({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorCredit", {externalId: "value"});

    check areaClient->updateVendorCredit("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorCredit/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorCredit("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorCredit/eid:EXT-42", {});

    check areaClient->deleteVendorCredit("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorCredit/42");
}

@test:Config {}
function testVendorReturnAuthorizationOperations() returns error? {
    netsuite:VendorReturnAuthorization fetched = check areaClient->getVendorReturnAuthorization("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/vendorReturnAuthorization/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listVendorReturnAuthorizations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/vendorReturnAuthorization?limit=5");

    netsuite:RecordLocation created = check areaClient->createVendorReturnAuthorization({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorReturnAuthorization", {externalId: "value"});

    check areaClient->updateVendorReturnAuthorization("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/vendorReturnAuthorization/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertVendorReturnAuthorization("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/vendorReturnAuthorization/eid:EXT-42", {});

    check areaClient->deleteVendorReturnAuthorization("42");
    assertRequest("DELETE", "/services/rest/record/v1/vendorReturnAuthorization/42");

    netsuite:RecordLocation? itemFulfillmentLocation = check areaClient->transformVendorReturnAuthorizationToItemFulfillment("42");
    test:assertEquals(itemFulfillmentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorReturnAuthorization/42/!transform/itemFulfillment", {});

    netsuite:RecordLocation? vendorCreditLocation = check areaClient->transformVendorReturnAuthorizationToVendorCredit("42");
    test:assertEquals(vendorCreditLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/vendorReturnAuthorization/42/!transform/vendorCredit", {});
}

@test:Config {}
function testPaymentRunOperations() returns error? {
    netsuite:PaymentRun fetched = check areaClient->getPaymentRun("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentRun/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentRuns('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentRun?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentRun({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentRun", {externalId: "value"});

    check areaClient->updatePaymentRun("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentRun/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentRun("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentRun/eid:EXT-42", {});

    check areaClient->deletePaymentRun("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentRun/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteVendor(" ");
    test:assertTrue(result is netsuite:Error);
}
