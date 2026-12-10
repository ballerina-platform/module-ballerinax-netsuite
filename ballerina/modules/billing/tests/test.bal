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

const MOCK_URL = "http://localhost:9602";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9602) {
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
function testBillingAccountOperations() returns error? {
    netsuite:BillingAccount fetched = check areaClient->getBillingAccount("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/billingAccount/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBillingAccounts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/billingAccount?limit=5");

    netsuite:RecordLocation created = check areaClient->createBillingAccount({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/billingAccount", {externalId: "value"});

    check areaClient->updateBillingAccount("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/billingAccount/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBillingAccount("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/billingAccount/eid:EXT-42", {});

    check areaClient->deleteBillingAccount("42");
    assertRequest("DELETE", "/services/rest/record/v1/billingAccount/42");
}

@test:Config {}
function testBillingScheduleOperations() returns error? {
    netsuite:BillingSchedule fetched = check areaClient->getBillingSchedule("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/billingSchedule/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBillingSchedules('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/billingSchedule?limit=5");

    netsuite:RecordLocation created = check areaClient->createBillingSchedule({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/billingSchedule", {externalId: "value"});

    check areaClient->updateBillingSchedule("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/billingSchedule/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBillingSchedule("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/billingSchedule/eid:EXT-42", {});

    check areaClient->deleteBillingSchedule("42");
    assertRequest("DELETE", "/services/rest/record/v1/billingSchedule/42");
}

@test:Config {}
function testBillingRevenueEventOperations() returns error? {
    netsuite:BillingRevenueEvent fetched = check areaClient->getBillingRevenueEvent("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/billingRevenueEvent/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBillingRevenueEvents('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/billingRevenueEvent?limit=5");

    netsuite:RecordLocation created = check areaClient->createBillingRevenueEvent({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/billingRevenueEvent", {externalId: "value"});

    check areaClient->updateBillingRevenueEvent("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/billingRevenueEvent/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBillingRevenueEvent("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/billingRevenueEvent/eid:EXT-42", {});

    check areaClient->deleteBillingRevenueEvent("42");
    assertRequest("DELETE", "/services/rest/record/v1/billingRevenueEvent/42");
}

@test:Config {}
function testChargeOperations() returns error? {
    netsuite:Charge fetched = check areaClient->getCharge("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/charge/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCharges('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/charge?limit=5");

    netsuite:RecordLocation created = check areaClient->createCharge({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/charge", {externalId: "value"});

    check areaClient->updateCharge("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/charge/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCharge("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/charge/eid:EXT-42", {});

    check areaClient->deleteCharge("42");
    assertRequest("DELETE", "/services/rest/record/v1/charge/42");
}

@test:Config {}
function testSubscriptionOperations() returns error? {
    netsuite:Subscription fetched = check areaClient->getSubscription("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subscription/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubscriptions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subscription?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubscription({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subscription", {externalId: "value"});

    check areaClient->updateSubscription("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subscription/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubscription("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subscription/eid:EXT-42", {});

    check areaClient->deleteSubscription("42");
    assertRequest("DELETE", "/services/rest/record/v1/subscription/42");
}

@test:Config {}
function testSubscriptionChangeOrderOperations() returns error? {
    netsuite:SubscriptionChangeOrder fetched = check areaClient->getSubscriptionChangeOrder("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subscriptionChangeOrder/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubscriptionChangeOrders('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subscriptionChangeOrder?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubscriptionChangeOrder({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subscriptionChangeOrder", {externalId: "value"});

    check areaClient->updateSubscriptionChangeOrder("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subscriptionChangeOrder/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubscriptionChangeOrder("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subscriptionChangeOrder/eid:EXT-42", {});

    check areaClient->deleteSubscriptionChangeOrder("42");
    assertRequest("DELETE", "/services/rest/record/v1/subscriptionChangeOrder/42");
}

@test:Config {}
function testSubscriptionLineOperations() returns error? {
    netsuite:SubscriptionLine fetched = check areaClient->getSubscriptionLine("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subscriptionLine/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubscriptionLines('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subscriptionLine?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubscriptionLine({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subscriptionLine", {externalId: "value"});

    check areaClient->updateSubscriptionLine("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subscriptionLine/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubscriptionLine("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subscriptionLine/eid:EXT-42", {});

    check areaClient->deleteSubscriptionLine("42");
    assertRequest("DELETE", "/services/rest/record/v1/subscriptionLine/42");
}

@test:Config {}
function testSubscriptionPlanOperations() returns error? {
    netsuite:SubscriptionPlan fetched = check areaClient->getSubscriptionPlan("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subscriptionPlan/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubscriptionPlans('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subscriptionPlan?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubscriptionPlan({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subscriptionPlan", {externalId: "value"});

    check areaClient->updateSubscriptionPlan("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subscriptionPlan/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubscriptionPlan("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subscriptionPlan/eid:EXT-42", {});

    check areaClient->deleteSubscriptionPlan("42");
    assertRequest("DELETE", "/services/rest/record/v1/subscriptionPlan/42");
}

@test:Config {}
function testSubscriptionTermOperations() returns error? {
    netsuite:SubscriptionTerm fetched = check areaClient->getSubscriptionTerm("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/subscriptionTerm/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSubscriptionTerms('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/subscriptionTerm?limit=5");

    netsuite:RecordLocation created = check areaClient->createSubscriptionTerm({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/subscriptionTerm", {externalId: "value"});

    check areaClient->updateSubscriptionTerm("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/subscriptionTerm/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSubscriptionTerm("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/subscriptionTerm/eid:EXT-42", {});

    check areaClient->deleteSubscriptionTerm("42");
    assertRequest("DELETE", "/services/rest/record/v1/subscriptionTerm/42");
}

@test:Config {}
function testPriceBookOperations() returns error? {
    netsuite:PriceBook fetched = check areaClient->getPriceBook("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/priceBook/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPriceBooks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/priceBook?limit=5");

    netsuite:RecordLocation created = check areaClient->createPriceBook({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/priceBook", {externalId: "value"});

    check areaClient->updatePriceBook("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/priceBook/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPriceBook("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/priceBook/eid:EXT-42", {});

    check areaClient->deletePriceBook("42");
    assertRequest("DELETE", "/services/rest/record/v1/priceBook/42");
}

@test:Config {}
function testPricePlanOperations() returns error? {
    netsuite:PricePlan fetched = check areaClient->getPricePlan("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/pricePlan/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPricePlans('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/pricePlan?limit=5");

    netsuite:RecordLocation created = check areaClient->createPricePlan({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/pricePlan", {externalId: "value"});

    check areaClient->updatePricePlan("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/pricePlan/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPricePlan("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/pricePlan/eid:EXT-42", {});

    check areaClient->deletePricePlan("42");
    assertRequest("DELETE", "/services/rest/record/v1/pricePlan/42");
}

@test:Config {}
function testUsageOperations() returns error? {
    netsuite:Usage fetched = check areaClient->getUsage("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/usage/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listUsages('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/usage?limit=5");

    netsuite:RecordLocation created = check areaClient->createUsage({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/usage", {externalId: "value"});

    check areaClient->updateUsage("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/usage/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertUsage("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/usage/eid:EXT-42", {});

    check areaClient->deleteUsage("42");
    assertRequest("DELETE", "/services/rest/record/v1/usage/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteBillingAccount(" ");
    test:assertTrue(result is netsuite:Error);
}
