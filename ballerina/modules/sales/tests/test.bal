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

const MOCK_URL = "http://localhost:9596";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9596) {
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
function testCustomerOperations() returns error? {
    netsuite:Customer fetched = check areaClient->getCustomer("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customer/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomers('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customer?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomer({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer", {externalId: "value"});

    check areaClient->updateCustomer("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customer/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomer("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customer/eid:EXT-42", {});

    check areaClient->deleteCustomer("42");
    assertRequest("DELETE", "/services/rest/record/v1/customer/42");

    netsuite:RecordLocation? cashSaleLocation = check areaClient->transformCustomerToCashSale("42");
    test:assertEquals(cashSaleLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/cashSale", {});

    netsuite:RecordLocation? customerPaymentLocation = check areaClient->transformCustomerToCustomerPayment("42");
    test:assertEquals(customerPaymentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/customerPayment", {});

    netsuite:RecordLocation? estimateLocation = check areaClient->transformCustomerToEstimate("42");
    test:assertEquals(estimateLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/estimate", {});

    netsuite:RecordLocation? invoiceLocation = check areaClient->transformCustomerToInvoice("42");
    test:assertEquals(invoiceLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/invoice", {});

    netsuite:RecordLocation? opportunityLocation = check areaClient->transformCustomerToOpportunity("42");
    test:assertEquals(opportunityLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/opportunity", {});

    netsuite:RecordLocation? salesOrderLocation = check areaClient->transformCustomerToSalesOrder("42");
    test:assertEquals(salesOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/salesOrder", {});

    netsuite:RecordLocation? vendorLocation = check areaClient->transformCustomerToVendor("42");
    test:assertEquals(vendorLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customer/42/!transform/vendor", {});
}

@test:Config {}
function testContactOperations() returns error? {
    netsuite:Contact fetched = check areaClient->getContact("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/contact/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listContacts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/contact?limit=5");

    netsuite:RecordLocation created = check areaClient->createContact({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/contact", {externalId: "value"});

    check areaClient->updateContact("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/contact/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertContact("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/contact/eid:EXT-42", {});

    check areaClient->deleteContact("42");
    assertRequest("DELETE", "/services/rest/record/v1/contact/42");
}

@test:Config {}
function testOpportunityOperations() returns error? {
    netsuite:Opportunity fetched = check areaClient->getOpportunity("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/opportunity/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOpportunities('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/opportunity?limit=5");

    netsuite:RecordLocation created = check areaClient->createOpportunity({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/opportunity", {externalId: "value"});

    check areaClient->updateOpportunity("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/opportunity/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOpportunity("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/opportunity/eid:EXT-42", {});

    check areaClient->deleteOpportunity("42");
    assertRequest("DELETE", "/services/rest/record/v1/opportunity/42");

    netsuite:RecordLocation? cashSaleLocation = check areaClient->transformOpportunityToCashSale("42");
    test:assertEquals(cashSaleLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/opportunity/42/!transform/cashSale", {});

    netsuite:RecordLocation? estimateLocation = check areaClient->transformOpportunityToEstimate("42");
    test:assertEquals(estimateLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/opportunity/42/!transform/estimate", {});

    netsuite:RecordLocation? invoiceLocation = check areaClient->transformOpportunityToInvoice("42");
    test:assertEquals(invoiceLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/opportunity/42/!transform/invoice", {});

    netsuite:RecordLocation? salesOrderLocation = check areaClient->transformOpportunityToSalesOrder("42");
    test:assertEquals(salesOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/opportunity/42/!transform/salesOrder", {});
}

@test:Config {}
function testEstimateOperations() returns error? {
    netsuite:Estimate fetched = check areaClient->getEstimate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/estimate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listEstimates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/estimate?limit=5");

    netsuite:RecordLocation created = check areaClient->createEstimate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/estimate", {externalId: "value"});

    check areaClient->updateEstimate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/estimate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertEstimate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/estimate/eid:EXT-42", {});

    check areaClient->deleteEstimate("42");
    assertRequest("DELETE", "/services/rest/record/v1/estimate/42");

    netsuite:RecordLocation? cashSaleLocation = check areaClient->transformEstimateToCashSale("42");
    test:assertEquals(cashSaleLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/estimate/42/!transform/cashSale", {});

    netsuite:RecordLocation? invoiceLocation = check areaClient->transformEstimateToInvoice("42");
    test:assertEquals(invoiceLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/estimate/42/!transform/invoice", {});

    netsuite:RecordLocation? salesOrderLocation = check areaClient->transformEstimateToSalesOrder("42");
    test:assertEquals(salesOrderLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/estimate/42/!transform/salesOrder", {});
}

@test:Config {}
function testSalesOrderOperations() returns error? {
    netsuite:SalesOrder fetched = check areaClient->getSalesOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSalesOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/salesOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createSalesOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder", {externalId: "value"});

    check areaClient->updateSalesOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesOrder/eid:EXT-42", {});

    check areaClient->deleteSalesOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesOrder/42");

    netsuite:RecordLocation? cashSaleLocation = check areaClient->transformSalesOrderToCashSale("42");
    test:assertEquals(cashSaleLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder/42/!transform/cashSale", {});

    netsuite:RecordLocation? fulfillmentRequestLocation = check areaClient->transformSalesOrderToFulfillmentRequest("42");
    test:assertEquals(fulfillmentRequestLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder/42/!transform/fulfillmentRequest", {});

    netsuite:RecordLocation? invoiceLocation = check areaClient->transformSalesOrderToInvoice("42");
    test:assertEquals(invoiceLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder/42/!transform/invoice", {});

    netsuite:RecordLocation? itemFulfillmentLocation = check areaClient->transformSalesOrderToItemFulfillment("42");
    test:assertEquals(itemFulfillmentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder/42/!transform/itemFulfillment", {});

    netsuite:RecordLocation? returnAuthorizationLocation = check areaClient->transformSalesOrderToReturnAuthorization("42");
    test:assertEquals(returnAuthorizationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesOrder/42/!transform/returnAuthorization", {});
}

@test:Config {}
function testItemFulfillmentOperations() returns error? {
    netsuite:ItemFulfillment fetched = check areaClient->getItemFulfillment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemFulfillment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemFulfillments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemFulfillment?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemFulfillment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemFulfillment", {externalId: "value"});

    check areaClient->updateItemFulfillment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemFulfillment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemFulfillment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemFulfillment/eid:EXT-42", {});

    check areaClient->deleteItemFulfillment("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemFulfillment/42");
}

@test:Config {}
function testFulfillmentRequestOperations() returns error? {
    netsuite:FulfillmentRequest fetched = check areaClient->getFulfillmentRequest("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/fulfillmentRequest/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listFulfillmentRequests('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/fulfillmentRequest?limit=5");

    netsuite:RecordLocation created = check areaClient->createFulfillmentRequest({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/fulfillmentRequest", {externalId: "value"});

    check areaClient->updateFulfillmentRequest("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/fulfillmentRequest/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertFulfillmentRequest("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/fulfillmentRequest/eid:EXT-42", {});

    check areaClient->deleteFulfillmentRequest("42");
    assertRequest("DELETE", "/services/rest/record/v1/fulfillmentRequest/42");
}

@test:Config {}
function testInvoiceOperations() returns error? {
    netsuite:Invoice fetched = check areaClient->getInvoice("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/invoice/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listInvoices('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/invoice?limit=5");

    netsuite:RecordLocation created = check areaClient->createInvoice({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/invoice", {externalId: "value"});

    check areaClient->updateInvoice("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/invoice/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertInvoice("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/invoice/eid:EXT-42", {});

    check areaClient->deleteInvoice("42");
    assertRequest("DELETE", "/services/rest/record/v1/invoice/42");

    netsuite:RecordLocation? creditMemoLocation = check areaClient->transformInvoiceToCreditMemo("42");
    test:assertEquals(creditMemoLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/invoice/42/!transform/creditMemo", {});

    netsuite:RecordLocation? customerPaymentLocation = check areaClient->transformInvoiceToCustomerPayment("42");
    test:assertEquals(customerPaymentLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/invoice/42/!transform/customerPayment", {});

    netsuite:RecordLocation? returnAuthorizationLocation = check areaClient->transformInvoiceToReturnAuthorization("42");
    test:assertEquals(returnAuthorizationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/invoice/42/!transform/returnAuthorization", {});
}

@test:Config {}
function testCashSaleOperations() returns error? {
    netsuite:CashSale fetched = check areaClient->getCashSale("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/cashSale/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCashSales('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/cashSale?limit=5");

    netsuite:RecordLocation created = check areaClient->createCashSale({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/cashSale", {externalId: "value"});

    check areaClient->updateCashSale("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/cashSale/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCashSale("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/cashSale/eid:EXT-42", {});

    check areaClient->deleteCashSale("42");
    assertRequest("DELETE", "/services/rest/record/v1/cashSale/42");

    netsuite:RecordLocation? cashRefundLocation = check areaClient->transformCashSaleToCashRefund("42");
    test:assertEquals(cashRefundLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/cashSale/42/!transform/cashRefund", {});

    netsuite:RecordLocation? returnAuthorizationLocation = check areaClient->transformCashSaleToReturnAuthorization("42");
    test:assertEquals(returnAuthorizationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/cashSale/42/!transform/returnAuthorization", {});
}

@test:Config {}
function testCashRefundOperations() returns error? {
    netsuite:CashRefund fetched = check areaClient->getCashRefund("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/cashRefund/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCashRefunds('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/cashRefund?limit=5");

    netsuite:RecordLocation created = check areaClient->createCashRefund({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/cashRefund", {externalId: "value"});

    check areaClient->updateCashRefund("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/cashRefund/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCashRefund("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/cashRefund/eid:EXT-42", {});

    check areaClient->deleteCashRefund("42");
    assertRequest("DELETE", "/services/rest/record/v1/cashRefund/42");

    netsuite:RecordLocation? creditMemoLocation = check areaClient->transformCashRefundToCreditMemo("42");
    test:assertEquals(creditMemoLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/cashRefund/42/!transform/creditMemo", {});
}

@test:Config {}
function testCustomerPaymentOperations() returns error? {
    netsuite:CustomerPayment fetched = check areaClient->getCustomerPayment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerPayment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerPayments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerPayment?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerPayment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerPayment", {externalId: "value"});

    check areaClient->updateCustomerPayment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerPayment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerPayment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerPayment/eid:EXT-42", {});

    check areaClient->deleteCustomerPayment("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerPayment/42");

    netsuite:RecordLocation? customerRefundLocation = check areaClient->transformCustomerPaymentToCustomerRefund("42");
    test:assertEquals(customerRefundLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerPayment/42/!transform/customerRefund", {});
}

@test:Config {}
function testCustomerDepositOperations() returns error? {
    netsuite:CustomerDeposit fetched = check areaClient->getCustomerDeposit("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerDeposit/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerDeposits('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerDeposit?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerDeposit({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerDeposit", {externalId: "value"});

    check areaClient->updateCustomerDeposit("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerDeposit/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerDeposit("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerDeposit/eid:EXT-42", {});

    check areaClient->deleteCustomerDeposit("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerDeposit/42");

    netsuite:RecordLocation? customerRefundLocation = check areaClient->transformCustomerDepositToCustomerRefund("42");
    test:assertEquals(customerRefundLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerDeposit/42/!transform/customerRefund", {});

    netsuite:RecordLocation? depositApplicationLocation = check areaClient->transformCustomerDepositToDepositApplication("42");
    test:assertEquals(depositApplicationLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerDeposit/42/!transform/depositApplication", {});
}

@test:Config {}
function testDepositApplicationOperations() returns error? {
    netsuite:DepositApplication fetched = check areaClient->getDepositApplication("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/depositApplication/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDepositApplications('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/depositApplication?limit=5");

    netsuite:RecordLocation created = check areaClient->createDepositApplication({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/depositApplication", {externalId: "value"});

    check areaClient->updateDepositApplication("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/depositApplication/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDepositApplication("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/depositApplication/eid:EXT-42", {});

    check areaClient->deleteDepositApplication("42");
    assertRequest("DELETE", "/services/rest/record/v1/depositApplication/42");
}

@test:Config {}
function testCustomerRefundOperations() returns error? {
    netsuite:CustomerRefund fetched = check areaClient->getCustomerRefund("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerRefund/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerRefunds('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerRefund?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerRefund({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerRefund", {externalId: "value"});

    check areaClient->updateCustomerRefund("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerRefund/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerRefund("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerRefund/eid:EXT-42", {});

    check areaClient->deleteCustomerRefund("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerRefund/42");
}

@test:Config {}
function testCreditMemoOperations() returns error? {
    netsuite:CreditMemo fetched = check areaClient->getCreditMemo("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/creditMemo/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCreditMemos('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/creditMemo?limit=5");

    netsuite:RecordLocation created = check areaClient->createCreditMemo({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/creditMemo", {externalId: "value"});

    check areaClient->updateCreditMemo("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/creditMemo/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCreditMemo("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/creditMemo/eid:EXT-42", {});

    check areaClient->deleteCreditMemo("42");
    assertRequest("DELETE", "/services/rest/record/v1/creditMemo/42");

    netsuite:RecordLocation? customerRefundLocation = check areaClient->transformCreditMemoToCustomerRefund("42");
    test:assertEquals(customerRefundLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/creditMemo/42/!transform/customerRefund", {});
}

@test:Config {}
function testReturnAuthorizationOperations() returns error? {
    netsuite:ReturnAuthorization fetched = check areaClient->getReturnAuthorization("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/returnAuthorization/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listReturnAuthorizations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/returnAuthorization?limit=5");

    netsuite:RecordLocation created = check areaClient->createReturnAuthorization({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/returnAuthorization", {externalId: "value"});

    check areaClient->updateReturnAuthorization("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/returnAuthorization/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertReturnAuthorization("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/returnAuthorization/eid:EXT-42", {});

    check areaClient->deleteReturnAuthorization("42");
    assertRequest("DELETE", "/services/rest/record/v1/returnAuthorization/42");

    netsuite:RecordLocation? cashRefundLocation = check areaClient->transformReturnAuthorizationToCashRefund("42");
    test:assertEquals(cashRefundLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/returnAuthorization/42/!transform/cashRefund", {});

    netsuite:RecordLocation? creditMemoLocation = check areaClient->transformReturnAuthorizationToCreditMemo("42");
    test:assertEquals(creditMemoLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/returnAuthorization/42/!transform/creditMemo", {});

    netsuite:RecordLocation? itemReceiptLocation = check areaClient->transformReturnAuthorizationToItemReceipt("42");
    test:assertEquals(itemReceiptLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/returnAuthorization/42/!transform/itemReceipt", {});
}

@test:Config {}
function testCustomerCategoryOperations() returns error? {
    netsuite:CustomerCategory fetched = check areaClient->getCustomerCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerCategory", {externalId: "value"});

    check areaClient->updateCustomerCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerCategory/eid:EXT-42", {});

    check areaClient->deleteCustomerCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerCategory/42");
}

@test:Config {}
function testCustomerStatusOperations() returns error? {
    netsuite:CustomerStatus fetched = check areaClient->getCustomerStatus("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerStatus/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerStatuses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerStatus?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerStatus({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerStatus", {externalId: "value"});

    check areaClient->updateCustomerStatus("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerStatus/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerStatus("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerStatus/eid:EXT-42", {});

    check areaClient->deleteCustomerStatus("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerStatus/42");
}

@test:Config {}
function testCustomerMessageOperations() returns error? {
    netsuite:CustomerMessage fetched = check areaClient->getCustomerMessage("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerMessage/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerMessages('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerMessage?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerMessage({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerMessage", {externalId: "value"});

    check areaClient->updateCustomerMessage("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerMessage/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerMessage("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerMessage/eid:EXT-42", {});

    check areaClient->deleteCustomerMessage("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerMessage/42");
}

@test:Config {}
function testCustomerSubsidiaryRelationshipOperations() returns error? {
    netsuite:CustomerSubsidiaryRelationship fetched = check areaClient->getCustomerSubsidiaryRelationship("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerSubsidiaryRelationship/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerSubsidiaryRelationships('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerSubsidiaryRelationship?limit=5");

    netsuite:RecordLocation created = check areaClient->createCustomerSubsidiaryRelationship({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/customerSubsidiaryRelationship", {externalId: "value"});

    check areaClient->updateCustomerSubsidiaryRelationship("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerSubsidiaryRelationship/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerSubsidiaryRelationship("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerSubsidiaryRelationship/eid:EXT-42", {});

    check areaClient->deleteCustomerSubsidiaryRelationship("42");
    assertRequest("DELETE", "/services/rest/record/v1/customerSubsidiaryRelationship/42");
}

@test:Config {}
function testCustomerHealthOverviewOperations() returns error? {
    netsuite:CustomerHealthOverview fetched = check areaClient->getCustomerHealthOverview("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerHealthOverview/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerHealthOverviews('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerHealthOverview?limit=5");

    check areaClient->updateCustomerHealthOverview("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerHealthOverview/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerHealthOverview("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerHealthOverview/eid:EXT-42", {});
}

@test:Config {}
function testCustomerHealthScoreOperations() returns error? {
    netsuite:CustomerHealthScore fetched = check areaClient->getCustomerHealthScore("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/customerHealthScore/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCustomerHealthScores('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/customerHealthScore?limit=5");

    check areaClient->updateCustomerHealthScore("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/customerHealthScore/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCustomerHealthScore("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/customerHealthScore/eid:EXT-42", {});
}

@test:Config {}
function testContactCategoryOperations() returns error? {
    netsuite:ContactCategory fetched = check areaClient->getContactCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/contactCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listContactCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/contactCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createContactCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/contactCategory", {externalId: "value"});

    check areaClient->updateContactCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/contactCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertContactCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/contactCategory/eid:EXT-42", {});

    check areaClient->deleteContactCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/contactCategory/42");
}

@test:Config {}
function testContactRoleOperations() returns error? {
    netsuite:ContactRole fetched = check areaClient->getContactRole("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/contactRole/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listContactRoles('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/contactRole?limit=5");

    netsuite:RecordLocation created = check areaClient->createContactRole({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/contactRole", {externalId: "value"});

    check areaClient->updateContactRole("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/contactRole/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertContactRole("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/contactRole/eid:EXT-42", {});

    check areaClient->deleteContactRole("42");
    assertRequest("DELETE", "/services/rest/record/v1/contactRole/42");
}

@test:Config {}
function testPartnerOperations() returns error? {
    netsuite:Partner fetched = check areaClient->getPartner("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/partner/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPartners('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/partner?limit=5");

    netsuite:RecordLocation created = check areaClient->createPartner({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/partner", {externalId: "value"});

    check areaClient->updatePartner("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/partner/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPartner("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/partner/eid:EXT-42", {});

    check areaClient->deletePartner("42");
    assertRequest("DELETE", "/services/rest/record/v1/partner/42");
}

@test:Config {}
function testPartnerCategoryOperations() returns error? {
    netsuite:PartnerCategory fetched = check areaClient->getPartnerCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/partnerCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPartnerCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/partnerCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createPartnerCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/partnerCategory", {externalId: "value"});

    check areaClient->updatePartnerCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/partnerCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPartnerCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/partnerCategory/eid:EXT-42", {});

    check areaClient->deletePartnerCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/partnerCategory/42");
}

@test:Config {}
function testCompetitorOperations() returns error? {
    netsuite:Competitor fetched = check areaClient->getCompetitor("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/competitor/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCompetitors('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/competitor?limit=5");

    netsuite:RecordLocation created = check areaClient->createCompetitor({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/competitor", {externalId: "value"});

    check areaClient->updateCompetitor("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/competitor/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCompetitor("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/competitor/eid:EXT-42", {});

    check areaClient->deleteCompetitor("42");
    assertRequest("DELETE", "/services/rest/record/v1/competitor/42");
}

@test:Config {}
function testLeadSourceOperations() returns error? {
    netsuite:LeadSource fetched = check areaClient->getLeadSource("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/leadSource/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listLeadSources('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/leadSource?limit=5");

    netsuite:RecordLocation created = check areaClient->createLeadSource({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/leadSource", {externalId: "value"});

    check areaClient->updateLeadSource("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/leadSource/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertLeadSource("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/leadSource/eid:EXT-42", {});

    check areaClient->deleteLeadSource("42");
    assertRequest("DELETE", "/services/rest/record/v1/leadSource/42");
}

@test:Config {}
function testSalesRoleOperations() returns error? {
    netsuite:SalesRole fetched = check areaClient->getSalesRole("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesRole/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSalesRoles('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/salesRole?limit=5");

    netsuite:RecordLocation created = check areaClient->createSalesRole({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesRole", {externalId: "value"});

    check areaClient->updateSalesRole("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesRole/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesRole("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesRole/eid:EXT-42", {});

    check areaClient->deleteSalesRole("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesRole/42");
}

@test:Config {}
function testWinLossReasonOperations() returns error? {
    netsuite:WinLossReason fetched = check areaClient->getWinLossReason("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/winLossReason/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listWinLossReasons('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/winLossReason?limit=5");

    netsuite:RecordLocation created = check areaClient->createWinLossReason({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/winLossReason", {externalId: "value"});

    check areaClient->updateWinLossReason("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/winLossReason/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertWinLossReason("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/winLossReason/eid:EXT-42", {});

    check areaClient->deleteWinLossReason("42");
    assertRequest("DELETE", "/services/rest/record/v1/winLossReason/42");
}

@test:Config {}
function testPromotionCodeOperations() returns error? {
    netsuite:PromotionCode fetched = check areaClient->getPromotionCode("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/promotionCode/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPromotionCodes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/promotionCode?limit=5");

    netsuite:RecordLocation created = check areaClient->createPromotionCode({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/promotionCode", {externalId: "value"});

    check areaClient->updatePromotionCode("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/promotionCode/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPromotionCode("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/promotionCode/eid:EXT-42", {});

    check areaClient->deletePromotionCode("42");
    assertRequest("DELETE", "/services/rest/record/v1/promotionCode/42");
}

@test:Config {}
function testCouponCodeOperations() returns error? {
    netsuite:CouponCode fetched = check areaClient->getCouponCode("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/couponCode/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCouponCodes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/couponCode?limit=5");

    netsuite:RecordLocation created = check areaClient->createCouponCode({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/couponCode", {externalId: "value"});

    check areaClient->updateCouponCode("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/couponCode/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCouponCode("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/couponCode/eid:EXT-42", {});

    check areaClient->deleteCouponCode("42");
    assertRequest("DELETE", "/services/rest/record/v1/couponCode/42");
}

@test:Config {}
function testSalesPriceRuleOperations() returns error? {
    netsuite:SalesPriceRule fetched = check areaClient->getSalesPriceRule("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesPriceRule/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSalesPriceRules('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/salesPriceRule?limit=5");

    netsuite:RecordLocation created = check areaClient->createSalesPriceRule({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesPriceRule", {externalId: "value"});

    check areaClient->updateSalesPriceRule("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesPriceRule/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesPriceRule("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesPriceRule/eid:EXT-42", {});

    check areaClient->deleteSalesPriceRule("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesPriceRule/42");
}

@test:Config {}
function testSalesPriceRuleEntryOperations() returns error? {
    netsuite:SalesPriceRuleEntry fetched = check areaClient->getSalesPriceRuleEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesPriceRuleEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSalesPriceRuleEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/salesPriceRuleEntry?limit=5");

    netsuite:RecordLocation created = check areaClient->createSalesPriceRuleEntry({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesPriceRuleEntry", {externalId: "value"});

    check areaClient->updateSalesPriceRuleEntry("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesPriceRuleEntry/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesPriceRuleEntry("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesPriceRuleEntry/eid:EXT-42", {});

    check areaClient->deleteSalesPriceRuleEntry("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesPriceRuleEntry/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteCustomer(" ");
    test:assertTrue(result is netsuite:Error);
}
