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

const MOCK_URL = "http://localhost:9597";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9597) {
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
function testCampaignOperations() returns error? {
    netsuite:Campaign fetched = check areaClient->getCampaign("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaign/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaigns('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaign?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaign({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaign", {externalId: "value"});

    check areaClient->updateCampaign("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaign/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaign("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaign/eid:EXT-42", {});

    check areaClient->deleteCampaign("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaign/42");
}

@test:Config {}
function testCampaignAudienceOperations() returns error? {
    netsuite:CampaignAudience fetched = check areaClient->getCampaignAudience("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignAudience/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignAudiences('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignAudience?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignAudience({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignAudience", {externalId: "value"});

    check areaClient->updateCampaignAudience("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignAudience/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignAudience("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignAudience/eid:EXT-42", {});

    check areaClient->deleteCampaignAudience("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignAudience/42");
}

@test:Config {}
function testCampaignCategoryOperations() returns error? {
    netsuite:CampaignCategory fetched = check areaClient->getCampaignCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignCategory", {externalId: "value"});

    check areaClient->updateCampaignCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignCategory/eid:EXT-42", {});

    check areaClient->deleteCampaignCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignCategory/42");
}

@test:Config {}
function testCampaignChannelOperations() returns error? {
    netsuite:CampaignChannel fetched = check areaClient->getCampaignChannel("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignChannel/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignChannels('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignChannel?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignChannel({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignChannel", {externalId: "value"});

    check areaClient->updateCampaignChannel("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignChannel/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignChannel("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignChannel/eid:EXT-42", {});

    check areaClient->deleteCampaignChannel("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignChannel/42");
}

@test:Config {}
function testCampaignFamilyOperations() returns error? {
    netsuite:CampaignFamily fetched = check areaClient->getCampaignFamily("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignFamily/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignFamilies('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignFamily?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignFamily({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignFamily", {externalId: "value"});

    check areaClient->updateCampaignFamily("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignFamily/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignFamily("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignFamily/eid:EXT-42", {});

    check areaClient->deleteCampaignFamily("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignFamily/42");
}

@test:Config {}
function testCampaignOfferOperations() returns error? {
    netsuite:CampaignOffer fetched = check areaClient->getCampaignOffer("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignOffer/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignOffers('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignOffer?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignOffer({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignOffer", {externalId: "value"});

    check areaClient->updateCampaignOffer("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignOffer/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignOffer("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignOffer/eid:EXT-42", {});

    check areaClient->deleteCampaignOffer("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignOffer/42");
}

@test:Config {}
function testCampaignResponseOperations() returns error? {
    netsuite:CampaignResponse fetched = check areaClient->getCampaignResponse("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignResponse/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignResponses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignResponse?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignResponse({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignResponse", {externalId: "value"});

    check areaClient->updateCampaignResponse("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignResponse/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignResponse("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignResponse/eid:EXT-42", {});

    check areaClient->deleteCampaignResponse("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignResponse/42");
}

@test:Config {}
function testCampaignSearchEngineOperations() returns error? {
    netsuite:CampaignSearchEngine fetched = check areaClient->getCampaignSearchEngine("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignSearchEngine/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignSearchEngines('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignSearchEngine?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignSearchEngine({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignSearchEngine", {externalId: "value"});

    check areaClient->updateCampaignSearchEngine("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignSearchEngine/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignSearchEngine("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignSearchEngine/eid:EXT-42", {});

    check areaClient->deleteCampaignSearchEngine("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignSearchEngine/42");
}

@test:Config {}
function testCampaignSubscriptionOperations() returns error? {
    netsuite:CampaignSubscription fetched = check areaClient->getCampaignSubscription("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignSubscription/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignSubscriptions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignSubscription?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignSubscription({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignSubscription", {externalId: "value"});

    check areaClient->updateCampaignSubscription("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignSubscription/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignSubscription("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignSubscription/eid:EXT-42", {});

    check areaClient->deleteCampaignSubscription("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignSubscription/42");
}

@test:Config {}
function testCampaignTemplateOperations() returns error? {
    netsuite:CampaignTemplate fetched = check areaClient->getCampaignTemplate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignTemplate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignTemplates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignTemplate?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignTemplate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignTemplate", {externalId: "value"});

    check areaClient->updateCampaignTemplate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignTemplate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignTemplate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignTemplate/eid:EXT-42", {});

    check areaClient->deleteCampaignTemplate("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignTemplate/42");
}

@test:Config {}
function testCampaignVerticalOperations() returns error? {
    netsuite:CampaignVertical fetched = check areaClient->getCampaignVertical("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/campaignVertical/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCampaignVerticals('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/campaignVertical?limit=5");

    netsuite:RecordLocation created = check areaClient->createCampaignVertical({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/campaignVertical", {externalId: "value"});

    check areaClient->updateCampaignVertical("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/campaignVertical/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCampaignVertical("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/campaignVertical/eid:EXT-42", {});

    check areaClient->deleteCampaignVertical("42");
    assertRequest("DELETE", "/services/rest/record/v1/campaignVertical/42");
}

@test:Config {}
function testSalesCampaignOperations() returns error? {
    netsuite:SalesCampaign fetched = check areaClient->getSalesCampaign("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesCampaign/42?expandSubResources=true");

    netsuite:RecordLocation created = check areaClient->createSalesCampaign({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesCampaign", {externalId: "value"});

    check areaClient->updateSalesCampaign("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesCampaign/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesCampaign("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesCampaign/eid:EXT-42", {});

    check areaClient->deleteSalesCampaign("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesCampaign/42");
}

@test:Config {}
function testSupportCaseOperations() returns error? {
    netsuite:SupportCase fetched = check areaClient->getSupportCase("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/supportCase/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSupportCases('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/supportCase?limit=5");

    netsuite:RecordLocation created = check areaClient->createSupportCase({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/supportCase", {externalId: "value"});

    check areaClient->updateSupportCase("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/supportCase/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSupportCase("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/supportCase/eid:EXT-42", {});

    check areaClient->deleteSupportCase("42");
    assertRequest("DELETE", "/services/rest/record/v1/supportCase/42");
}

@test:Config {}
function testSupportCaseOriginOperations() returns error? {
    netsuite:SupportCaseOrigin fetched = check areaClient->getSupportCaseOrigin("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/supportCaseOrigin/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSupportCaseOrigins('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/supportCaseOrigin?limit=5");

    netsuite:RecordLocation created = check areaClient->createSupportCaseOrigin({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/supportCaseOrigin", {externalId: "value"});

    check areaClient->updateSupportCaseOrigin("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/supportCaseOrigin/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSupportCaseOrigin("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/supportCaseOrigin/eid:EXT-42", {});

    check areaClient->deleteSupportCaseOrigin("42");
    assertRequest("DELETE", "/services/rest/record/v1/supportCaseOrigin/42");
}

@test:Config {}
function testSupportCasePriorityOperations() returns error? {
    netsuite:SupportCasePriority fetched = check areaClient->getSupportCasePriority("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/supportCasePriority/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSupportCasePriorities('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/supportCasePriority?limit=5");

    netsuite:RecordLocation created = check areaClient->createSupportCasePriority({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/supportCasePriority", {externalId: "value"});

    check areaClient->updateSupportCasePriority("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/supportCasePriority/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSupportCasePriority("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/supportCasePriority/eid:EXT-42", {});

    check areaClient->deleteSupportCasePriority("42");
    assertRequest("DELETE", "/services/rest/record/v1/supportCasePriority/42");
}

@test:Config {}
function testSupportCaseStatusOperations() returns error? {
    netsuite:SupportCaseStatus fetched = check areaClient->getSupportCaseStatus("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/supportCaseStatus/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSupportCaseStatuses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/supportCaseStatus?limit=5");

    netsuite:RecordLocation created = check areaClient->createSupportCaseStatus({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/supportCaseStatus", {externalId: "value"});

    check areaClient->updateSupportCaseStatus("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/supportCaseStatus/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSupportCaseStatus("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/supportCaseStatus/eid:EXT-42", {});

    check areaClient->deleteSupportCaseStatus("42");
    assertRequest("DELETE", "/services/rest/record/v1/supportCaseStatus/42");
}

@test:Config {}
function testSupportCaseTypeOperations() returns error? {
    netsuite:SupportCaseType fetched = check areaClient->getSupportCaseType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/supportCaseType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSupportCaseTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/supportCaseType?limit=5");

    netsuite:RecordLocation created = check areaClient->createSupportCaseType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/supportCaseType", {externalId: "value"});

    check areaClient->updateSupportCaseType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/supportCaseType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSupportCaseType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/supportCaseType/eid:EXT-42", {});

    check areaClient->deleteSupportCaseType("42");
    assertRequest("DELETE", "/services/rest/record/v1/supportCaseType/42");
}

@test:Config {}
function testIssueOperations() returns error? {
    netsuite:Issue fetched = check areaClient->getIssue("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/issue/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listIssues('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/issue?limit=5");

    netsuite:RecordLocation created = check areaClient->createIssue({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/issue", {externalId: "value"});

    check areaClient->updateIssue("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/issue/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertIssue("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/issue/eid:EXT-42", {});

    check areaClient->deleteIssue("42");
    assertRequest("DELETE", "/services/rest/record/v1/issue/42");
}

@test:Config {}
function testTopicOperations() returns error? {
    netsuite:Topic fetched = check areaClient->getTopic("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/topic/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTopics('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/topic?limit=5");

    netsuite:RecordLocation created = check areaClient->createTopic({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/topic", {externalId: "value"});

    check areaClient->updateTopic("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/topic/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTopic("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/topic/eid:EXT-42", {});

    check areaClient->deleteTopic("42");
    assertRequest("DELETE", "/services/rest/record/v1/topic/42");
}

@test:Config {}
function testTranscriptOperations() returns error? {
    netsuite:Transcript fetched = check areaClient->getTranscript("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/transcript/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTranscripts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/transcript?limit=5");

    netsuite:RecordLocation created = check areaClient->createTranscript({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/transcript", {externalId: "value"});

    check areaClient->updateTranscript("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/transcript/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTranscript("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/transcript/eid:EXT-42", {});

    check areaClient->deleteTranscript("42");
    assertRequest("DELETE", "/services/rest/record/v1/transcript/42");
}

@test:Config {}
function testCalendarEventOperations() returns error? {
    netsuite:CalendarEvent fetched = check areaClient->getCalendarEvent("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/calendarEvent/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCalendarEvents('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/calendarEvent?limit=5");

    netsuite:RecordLocation created = check areaClient->createCalendarEvent({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/calendarEvent", {externalId: "value"});

    check areaClient->updateCalendarEvent("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/calendarEvent/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCalendarEvent("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/calendarEvent/eid:EXT-42", {});

    check areaClient->deleteCalendarEvent("42");
    assertRequest("DELETE", "/services/rest/record/v1/calendarEvent/42");
}

@test:Config {}
function testPhoneCallOperations() returns error? {
    netsuite:PhoneCall fetched = check areaClient->getPhoneCall("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/phoneCall/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPhoneCalls('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/phoneCall?limit=5");

    netsuite:RecordLocation created = check areaClient->createPhoneCall({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/phoneCall", {externalId: "value"});

    check areaClient->updatePhoneCall("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/phoneCall/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPhoneCall("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/phoneCall/eid:EXT-42", {});

    check areaClient->deletePhoneCall("42");
    assertRequest("DELETE", "/services/rest/record/v1/phoneCall/42");
}

@test:Config {}
function testTaskOperations() returns error? {
    netsuite:Task fetched = check areaClient->getTask("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/task/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTasks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/task?limit=5");

    netsuite:RecordLocation created = check areaClient->createTask({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/task", {externalId: "value"});

    check areaClient->updateTask("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/task/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTask("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/task/eid:EXT-42", {});

    check areaClient->deleteTask("42");
    assertRequest("DELETE", "/services/rest/record/v1/task/42");
}

@test:Config {}
function testMessageOperations() returns error? {
    netsuite:Message fetched = check areaClient->getMessage("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/message/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listMessages('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/message?limit=5");

    netsuite:RecordLocation created = check areaClient->createMessage({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/message", {externalId: "value"});

    check areaClient->updateMessage("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/message/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertMessage("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/message/eid:EXT-42", {});

    check areaClient->deleteMessage("42");
    assertRequest("DELETE", "/services/rest/record/v1/message/42");
}

@test:Config {}
function testGoalOperations() returns error? {
    netsuite:Goal fetched = check areaClient->getGoal("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/goal/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGoals('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/goal?limit=5");

    netsuite:RecordLocation created = check areaClient->createGoal({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/goal", {externalId: "value"});

    check areaClient->updateGoal("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/goal/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGoal("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/goal/eid:EXT-42", {});

    check areaClient->deleteGoal("42");
    assertRequest("DELETE", "/services/rest/record/v1/goal/42");
}

@test:Config {}
function testNoteTypeOperations() returns error? {
    netsuite:NoteType fetched = check areaClient->getNoteType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/noteType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listNoteTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/noteType?limit=5");

    netsuite:RecordLocation created = check areaClient->createNoteType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/noteType", {externalId: "value"});

    check areaClient->updateNoteType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/noteType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertNoteType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/noteType/eid:EXT-42", {});

    check areaClient->deleteNoteType("42");
    assertRequest("DELETE", "/services/rest/record/v1/noteType/42");
}

@test:Config {}
function testEmailTemplateOperations() returns error? {
    netsuite:EmailTemplate fetched = check areaClient->getEmailTemplate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/emailTemplate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listEmailTemplates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/emailTemplate?limit=5");

    netsuite:RecordLocation created = check areaClient->createEmailTemplate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/emailTemplate", {externalId: "value"});

    check areaClient->updateEmailTemplate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/emailTemplate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertEmailTemplate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/emailTemplate/eid:EXT-42", {});

    check areaClient->deleteEmailTemplate("42");
    assertRequest("DELETE", "/services/rest/record/v1/emailTemplate/42");
}

@test:Config {}
function testEntityGroupOperations() returns error? {
    netsuite:EntityGroup fetched = check areaClient->getEntityGroup("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/entityGroup/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listEntityGroups('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/entityGroup?limit=5");

    netsuite:RecordLocation created = check areaClient->createEntityGroup({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/entityGroup", {externalId: "value"});

    check areaClient->updateEntityGroup("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/entityGroup/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertEntityGroup("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/entityGroup/eid:EXT-42", {});

    check areaClient->deleteEntityGroup("42");
    assertRequest("DELETE", "/services/rest/record/v1/entityGroup/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteCampaign(" ");
    test:assertTrue(result is netsuite:Error);
}
