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

const MOCK_URL = "http://localhost:9601";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9601) {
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
function testAccountOperations() returns error? {
    netsuite:Account fetched = check areaClient->getAccount("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/account/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAccounts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/account?limit=5");

    netsuite:RecordLocation created = check areaClient->createAccount({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/account", {externalId: "value"});

    check areaClient->updateAccount("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/account/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAccount("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/account/eid:EXT-42", {});

    check areaClient->deleteAccount("42");
    assertRequest("DELETE", "/services/rest/record/v1/account/42");
}

@test:Config {}
function testAccountingBookOperations() returns error? {
    netsuite:AccountingBook fetched = check areaClient->getAccountingBook("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/accountingBook/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAccountingBooks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/accountingBook?limit=5");

    netsuite:RecordLocation created = check areaClient->createAccountingBook({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/accountingBook", {externalId: "value"});

    check areaClient->updateAccountingBook("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/accountingBook/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAccountingBook("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/accountingBook/eid:EXT-42", {});

    check areaClient->deleteAccountingBook("42");
    assertRequest("DELETE", "/services/rest/record/v1/accountingBook/42");
}

@test:Config {}
function testAccountingPeriodOperations() returns error? {
    netsuite:AccountingPeriod fetched = check areaClient->getAccountingPeriod("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/accountingPeriod/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAccountingPeriods('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/accountingPeriod?limit=5");

    netsuite:RecordLocation created = check areaClient->createAccountingPeriod({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/accountingPeriod", {externalId: "value"});

    check areaClient->updateAccountingPeriod("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/accountingPeriod/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAccountingPeriod("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/accountingPeriod/eid:EXT-42", {});

    check areaClient->deleteAccountingPeriod("42");
    assertRequest("DELETE", "/services/rest/record/v1/accountingPeriod/42");
}

@test:Config {}
function testJournalEntryOperations() returns error? {
    netsuite:JournalEntry fetched = check areaClient->getJournalEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/journalEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listJournalEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/journalEntry?limit=5");

    netsuite:RecordLocation created = check areaClient->createJournalEntry({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/journalEntry", {externalId: "value"});

    check areaClient->updateJournalEntry("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/journalEntry/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertJournalEntry("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/journalEntry/eid:EXT-42", {});

    check areaClient->deleteJournalEntry("42");
    assertRequest("DELETE", "/services/rest/record/v1/journalEntry/42");
}

@test:Config {}
function testAdvIntercompanyJournalEntryOperations() returns error? {
    netsuite:AdvIntercompanyJournalEntry fetched = check areaClient->getAdvIntercompanyJournalEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/advIntercompanyJournalEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAdvIntercompanyJournalEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/advIntercompanyJournalEntry?limit=5");

    netsuite:RecordLocation created = check areaClient->createAdvIntercompanyJournalEntry({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/advIntercompanyJournalEntry", {externalId: "value"});

    check areaClient->updateAdvIntercompanyJournalEntry("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/advIntercompanyJournalEntry/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAdvIntercompanyJournalEntry("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/advIntercompanyJournalEntry/eid:EXT-42", {});

    check areaClient->deleteAdvIntercompanyJournalEntry("42");
    assertRequest("DELETE", "/services/rest/record/v1/advIntercompanyJournalEntry/42");
}

@test:Config {}
function testIntercompanyJournalEntryOperations() returns error? {
    netsuite:IntercompanyJournalEntry fetched = check areaClient->getIntercompanyJournalEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/intercompanyJournalEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listIntercompanyJournalEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/intercompanyJournalEntry?limit=5");

    netsuite:RecordLocation created = check areaClient->createIntercompanyJournalEntry({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/intercompanyJournalEntry", {externalId: "value"});

    check areaClient->updateIntercompanyJournalEntry("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/intercompanyJournalEntry/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertIntercompanyJournalEntry("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/intercompanyJournalEntry/eid:EXT-42", {});

    check areaClient->deleteIntercompanyJournalEntry("42");
    assertRequest("DELETE", "/services/rest/record/v1/intercompanyJournalEntry/42");
}

@test:Config {}
function testStatisticalJournalEntryOperations() returns error? {
    netsuite:StatisticalJournalEntry fetched = check areaClient->getStatisticalJournalEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/statisticalJournalEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listStatisticalJournalEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/statisticalJournalEntry?limit=5");

    netsuite:RecordLocation created = check areaClient->createStatisticalJournalEntry({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/statisticalJournalEntry", {externalId: "value"});

    check areaClient->updateStatisticalJournalEntry("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/statisticalJournalEntry/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertStatisticalJournalEntry("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/statisticalJournalEntry/eid:EXT-42", {});

    check areaClient->deleteStatisticalJournalEntry("42");
    assertRequest("DELETE", "/services/rest/record/v1/statisticalJournalEntry/42");
}

@test:Config {}
function testPeriodEndJournalOperations() returns error? {
    netsuite:PeriodEndJournal fetched = check areaClient->getPeriodEndJournal("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/periodEndJournal/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPeriodEndJournals('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/periodEndJournal?limit=5");

    check areaClient->updatePeriodEndJournal("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/periodEndJournal/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPeriodEndJournal("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/periodEndJournal/eid:EXT-42", {});
}

@test:Config {}
function testTaxAdjustmentJournalEntryOperations() returns error? {
    netsuite:TaxAdjustmentJournalEntry fetched = check areaClient->getTaxAdjustmentJournalEntry("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxAdjustmentJournalEntry/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxAdjustmentJournalEntries('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxAdjustmentJournalEntry?limit=5");
}

@test:Config {}
function testAnalyticalImpactOperations() returns error? {
    netsuite:AnalyticalImpact fetched = check areaClient->getAnalyticalImpact("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/analyticalImpact/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAnalyticalImpacts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/analyticalImpact?limit=5");

    netsuite:RecordLocation created = check areaClient->createAnalyticalImpact({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/analyticalImpact", {externalId: "value"});

    check areaClient->updateAnalyticalImpact("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/analyticalImpact/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAnalyticalImpact("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/analyticalImpact/eid:EXT-42", {});

    check areaClient->deleteAnalyticalImpact("42");
    assertRequest("DELETE", "/services/rest/record/v1/analyticalImpact/42");
}

@test:Config {}
function testImpactSubcategoryOperations() returns error? {
    netsuite:ImpactSubcategory fetched = check areaClient->getImpactSubcategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/impactSubcategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listImpactSubcategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/impactSubcategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createImpactSubcategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/impactSubcategory", {externalId: "value"});

    check areaClient->updateImpactSubcategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/impactSubcategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertImpactSubcategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/impactSubcategory/eid:EXT-42", {});

    check areaClient->deleteImpactSubcategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/impactSubcategory/42");
}

@test:Config {}
function testBankingStatementOperations() returns error? {
    netsuite:BankingStatement fetched = check areaClient->getBankingStatement("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bankingStatement/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBankingStatements('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bankingStatement?limit=5");
}

@test:Config {}
function testBankingTransactionOperations() returns error? {
    netsuite:BankingTransaction fetched = check areaClient->getBankingTransaction("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bankingTransaction/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBankingTransactions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bankingTransaction?limit=5");
}

@test:Config {}
function testBankRecSuggestionOperations() returns error? {
    netsuite:BankRecSuggestion fetched = check areaClient->getBankRecSuggestion("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/bankRecSuggestion/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBankRecSuggestions('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/bankRecSuggestion?limit=5");
}

@test:Config {}
function testTransactionMatchOperations() returns error? {
    netsuite:TransactionMatch fetched = check areaClient->getTransactionMatch("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/transactionMatch/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTransactionMatches('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/transactionMatch?limit=5");

    netsuite:RecordLocation created = check areaClient->createTransactionMatch({});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/transactionMatch", {});

    netsuite:RecordLocation? upserted = check areaClient->upsertTransactionMatch("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/transactionMatch/eid:EXT-42", {});
}

@test:Config {}
function testBudgetCategoryOperations() returns error? {
    netsuite:BudgetCategory fetched = check areaClient->getBudgetCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/budgetCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBudgetCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/budgetCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createBudgetCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/budgetCategory", {externalId: "value"});

    check areaClient->updateBudgetCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/budgetCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBudgetCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/budgetCategory/eid:EXT-42", {});

    check areaClient->deleteBudgetCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/budgetCategory/42");
}

@test:Config {}
function testBudgetExchangeRateOperations() returns error? {
    netsuite:BudgetExchangeRate fetched = check areaClient->getBudgetExchangeRate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/budgetExchangeRate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBudgetExchangeRates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/budgetExchangeRate?limit=5");

    check areaClient->updateBudgetExchangeRate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/budgetExchangeRate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBudgetExchangeRate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/budgetExchangeRate/eid:EXT-42", {});
}

@test:Config {}
function testBudgetimportOperations() returns error? {
    netsuite:Budgetimport fetched = check areaClient->getBudgetimport("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/budgetimport/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listBudgetimports('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/budgetimport?limit=5");

    netsuite:RecordLocation created = check areaClient->createBudgetimport({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/budgetimport", {externalId: "value"});

    check areaClient->updateBudgetimport("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/budgetimport/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertBudgetimport("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/budgetimport/eid:EXT-42", {});

    check areaClient->deleteBudgetimport("42");
    assertRequest("DELETE", "/services/rest/record/v1/budgetimport/42");
}

@test:Config {}
function testConsolidatedExchangeRateOperations() returns error? {
    netsuite:ConsolidatedExchangeRate fetched = check areaClient->getConsolidatedExchangeRate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/consolidatedExchangeRate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listConsolidatedExchangeRates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/consolidatedExchangeRate?limit=5");

    check areaClient->updateConsolidatedExchangeRate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/consolidatedExchangeRate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertConsolidatedExchangeRate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/consolidatedExchangeRate/eid:EXT-42", {});
}

@test:Config {}
function testCurrencyOperations() returns error? {
    netsuite:Currency fetched = check areaClient->getCurrency("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/currency/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCurrencies('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/currency?limit=5");

    netsuite:RecordLocation created = check areaClient->createCurrency({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/currency", {externalId: "value"});

    check areaClient->updateCurrency("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/currency/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCurrency("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/currency/eid:EXT-42", {});

    check areaClient->deleteCurrency("42");
    assertRequest("DELETE", "/services/rest/record/v1/currency/42");
}

@test:Config {}
function testCurrencyRateOperations() returns error? {
    netsuite:CurrencyRate fetched = check areaClient->getCurrencyRate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/currencyRate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCurrencyRates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/currencyRate?limit=5");

    netsuite:RecordLocation created = check areaClient->createCurrencyRate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/currencyRate", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCurrencyRate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/currencyRate/eid:EXT-42", {});
}

@test:Config {}
function testCheckOperations() returns error? {
    netsuite:Check fetched = check areaClient->getCheck("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/check/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listChecks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/check?limit=5");

    netsuite:RecordLocation created = check areaClient->createCheck({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/check", {externalId: "value"});

    check areaClient->updateCheck("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/check/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCheck("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/check/eid:EXT-42", {});

    check areaClient->deleteCheck("42");
    assertRequest("DELETE", "/services/rest/record/v1/check/42");
}

@test:Config {}
function testCreditCardChargeOperations() returns error? {
    netsuite:CreditCardCharge fetched = check areaClient->getCreditCardCharge("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/creditCardCharge/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCreditCardCharges('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/creditCardCharge?limit=5");

    netsuite:RecordLocation created = check areaClient->createCreditCardCharge({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/creditCardCharge", {externalId: "value"});

    check areaClient->updateCreditCardCharge("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/creditCardCharge/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCreditCardCharge("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/creditCardCharge/eid:EXT-42", {});

    check areaClient->deleteCreditCardCharge("42");
    assertRequest("DELETE", "/services/rest/record/v1/creditCardCharge/42");
}

@test:Config {}
function testCreditCardRefundOperations() returns error? {
    netsuite:CreditCardRefund fetched = check areaClient->getCreditCardRefund("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/creditCardRefund/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listCreditCardRefunds('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/creditCardRefund?limit=5");

    netsuite:RecordLocation created = check areaClient->createCreditCardRefund({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/creditCardRefund", {externalId: "value"});

    check areaClient->updateCreditCardRefund("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/creditCardRefund/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertCreditCardRefund("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/creditCardRefund/eid:EXT-42", {});

    check areaClient->deleteCreditCardRefund("42");
    assertRequest("DELETE", "/services/rest/record/v1/creditCardRefund/42");
}

@test:Config {}
function testDepositOperations() returns error? {
    netsuite:Deposit fetched = check areaClient->getDeposit("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/deposit/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDeposits('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/deposit?limit=5");

    netsuite:RecordLocation created = check areaClient->createDeposit({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/deposit", {externalId: "value"});

    check areaClient->updateDeposit("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/deposit/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDeposit("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/deposit/eid:EXT-42", {});

    check areaClient->deleteDeposit("42");
    assertRequest("DELETE", "/services/rest/record/v1/deposit/42");
}

@test:Config {}
function testExpenseCategoryOperations() returns error? {
    netsuite:ExpenseCategory fetched = check areaClient->getExpenseCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/expenseCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listExpenseCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/expenseCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createExpenseCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/expenseCategory", {externalId: "value"});

    check areaClient->updateExpenseCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/expenseCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertExpenseCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/expenseCategory/eid:EXT-42", {});

    check areaClient->deleteExpenseCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/expenseCategory/42");
}

@test:Config {}
function testFairValueFormulaOperations() returns error? {
    netsuite:FairValueFormula fetched = check areaClient->getFairValueFormula("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/fairValueFormula/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listFairValueFormulas('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/fairValueFormula?limit=5");

    netsuite:RecordLocation created = check areaClient->createFairValueFormula({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/fairValueFormula", {externalId: "value"});

    check areaClient->updateFairValueFormula("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/fairValueFormula/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertFairValueFormula("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/fairValueFormula/eid:EXT-42", {});

    check areaClient->deleteFairValueFormula("42");
    assertRequest("DELETE", "/services/rest/record/v1/fairValueFormula/42");
}

@test:Config {}
function testFairValuePriceOperations() returns error? {
    netsuite:FairValuePrice fetched = check areaClient->getFairValuePrice("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/fairValuePrice/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listFairValuePrices('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/fairValuePrice?limit=5");

    netsuite:RecordLocation created = check areaClient->createFairValuePrice({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/fairValuePrice", {externalId: "value"});

    check areaClient->updateFairValuePrice("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/fairValuePrice/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertFairValuePrice("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/fairValuePrice/eid:EXT-42", {});

    check areaClient->deleteFairValuePrice("42");
    assertRequest("DELETE", "/services/rest/record/v1/fairValuePrice/42");
}

@test:Config {}
function testGLNumberingSequenceOperations() returns error? {
    netsuite:GLNumberingSequence fetched = check areaClient->getGLNumberingSequence("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/gLNumberingSequence/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGLNumberingSequences('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/gLNumberingSequence?limit=5");

    netsuite:RecordLocation created = check areaClient->createGLNumberingSequence({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/gLNumberingSequence", {externalId: "value"});

    check areaClient->updateGLNumberingSequence("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/gLNumberingSequence/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGLNumberingSequence("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/gLNumberingSequence/eid:EXT-42", {});
}

@test:Config {}
function testGlobalAccountMappingOperations() returns error? {
    netsuite:GlobalAccountMapping fetched = check areaClient->getGlobalAccountMapping("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/globalAccountMapping/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGlobalAccountMappings('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/globalAccountMapping?limit=5");

    netsuite:RecordLocation created = check areaClient->createGlobalAccountMapping({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/globalAccountMapping", {externalId: "value"});

    check areaClient->updateGlobalAccountMapping("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/globalAccountMapping/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGlobalAccountMapping("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/globalAccountMapping/eid:EXT-42", {});

    check areaClient->deleteGlobalAccountMapping("42");
    assertRequest("DELETE", "/services/rest/record/v1/globalAccountMapping/42");
}

@test:Config {}
function testItemAccountMappingOperations() returns error? {
    netsuite:ItemAccountMapping fetched = check areaClient->getItemAccountMapping("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/itemAccountMapping/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listItemAccountMappings('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/itemAccountMapping?limit=5");

    netsuite:RecordLocation created = check areaClient->createItemAccountMapping({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/itemAccountMapping", {externalId: "value"});

    check areaClient->updateItemAccountMapping("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/itemAccountMapping/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertItemAccountMapping("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/itemAccountMapping/eid:EXT-42", {});

    check areaClient->deleteItemAccountMapping("42");
    assertRequest("DELETE", "/services/rest/record/v1/itemAccountMapping/42");
}

@test:Config {}
function testNexusOperations() returns error? {
    netsuite:Nexus fetched = check areaClient->getNexus("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/nexus/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listNexuses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/nexus?limit=5");

    netsuite:RecordLocation created = check areaClient->createNexus({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/nexus", {externalId: "value"});

    check areaClient->updateNexus("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/nexus/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertNexus("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/nexus/eid:EXT-42", {});

    check areaClient->deleteNexus("42");
    assertRequest("DELETE", "/services/rest/record/v1/nexus/42");
}

@test:Config {}
function testSalesTaxItemOperations() returns error? {
    netsuite:SalesTaxItem fetched = check areaClient->getSalesTaxItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/salesTaxItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listSalesTaxItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/salesTaxItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createSalesTaxItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/salesTaxItem", {externalId: "value"});

    check areaClient->updateSalesTaxItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/salesTaxItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertSalesTaxItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/salesTaxItem/eid:EXT-42", {});

    check areaClient->deleteSalesTaxItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/salesTaxItem/42");
}

@test:Config {}
function testTaxAcctOperations() returns error? {
    netsuite:TaxAcct fetched = check areaClient->getTaxAcct("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxAcct/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxAccts('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxAcct?limit=5");

    netsuite:RecordLocation created = check areaClient->createTaxAcct({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/taxAcct", {externalId: "value"});

    check areaClient->updateTaxAcct("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/taxAcct/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTaxAcct("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/taxAcct/eid:EXT-42", {});

    check areaClient->deleteTaxAcct("42");
    assertRequest("DELETE", "/services/rest/record/v1/taxAcct/42");
}

@test:Config {}
function testTaxGroupOperations() returns error? {
    netsuite:TaxGroup fetched = check areaClient->getTaxGroup("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxGroup/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxGroups('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxGroup?limit=5");

    netsuite:RecordLocation created = check areaClient->createTaxGroup({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/taxGroup", {externalId: "value"});

    check areaClient->updateTaxGroup("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/taxGroup/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTaxGroup("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/taxGroup/eid:EXT-42", {});

    check areaClient->deleteTaxGroup("42");
    assertRequest("DELETE", "/services/rest/record/v1/taxGroup/42");
}

@test:Config {}
function testTaxLiabilityPaymentOperations() returns error? {
    netsuite:TaxLiabilityPayment fetched = check areaClient->getTaxLiabilityPayment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxLiabilityPayment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxLiabilityPayments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxLiabilityPayment?limit=5");

    netsuite:RecordLocation created = check areaClient->createTaxLiabilityPayment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/taxLiabilityPayment", {externalId: "value"});

    check areaClient->updateTaxLiabilityPayment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/taxLiabilityPayment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTaxLiabilityPayment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/taxLiabilityPayment/eid:EXT-42", {});

    check areaClient->deleteTaxLiabilityPayment("42");
    assertRequest("DELETE", "/services/rest/record/v1/taxLiabilityPayment/42");
}

@test:Config {}
function testTaxScheduleOperations() returns error? {
    netsuite:TaxSchedule fetched = check areaClient->getTaxSchedule("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxSchedule/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxSchedules('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxSchedule?limit=5");

    netsuite:RecordLocation created = check areaClient->createTaxSchedule({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/taxSchedule", {externalId: "value"});

    check areaClient->updateTaxSchedule("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/taxSchedule/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTaxSchedule("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/taxSchedule/eid:EXT-42", {});

    check areaClient->deleteTaxSchedule("42");
    assertRequest("DELETE", "/services/rest/record/v1/taxSchedule/42");
}

@test:Config {}
function testTaxTypeOperations() returns error? {
    netsuite:TaxType fetched = check areaClient->getTaxType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/taxType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTaxTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/taxType?limit=5");

    netsuite:RecordLocation created = check areaClient->createTaxType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/taxType", {externalId: "value"});

    check areaClient->updateTaxType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/taxType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTaxType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/taxType/eid:EXT-42", {});

    check areaClient->deleteTaxType("42");
    assertRequest("DELETE", "/services/rest/record/v1/taxType/42");
}

@test:Config {}
function testTermOperations() returns error? {
    netsuite:Term fetched = check areaClient->getTerm("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/term/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTerms('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/term?limit=5");

    netsuite:RecordLocation created = check areaClient->createTerm({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/term", {externalId: "value"});

    check areaClient->updateTerm("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/term/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTerm("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/term/eid:EXT-42", {});

    check areaClient->deleteTerm("42");
    assertRequest("DELETE", "/services/rest/record/v1/term/42");
}

@test:Config {}
function testPaymentMethodOperations() returns error? {
    netsuite:PaymentMethod fetched = check areaClient->getPaymentMethod("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentMethod/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentMethods('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentMethod?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentMethod({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentMethod", {externalId: "value"});

    check areaClient->updatePaymentMethod("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentMethod/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentMethod("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentMethod/eid:EXT-42", {});

    check areaClient->deletePaymentMethod("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentMethod/42");
}

@test:Config {}
function testPaymentAdjustmentOperations() returns error? {
    netsuite:PaymentAdjustment fetched = check areaClient->getPaymentAdjustment("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentAdjustment/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentAdjustments('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentAdjustment?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentAdjustment({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentAdjustment", {externalId: "value"});

    check areaClient->updatePaymentAdjustment("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentAdjustment/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentAdjustment("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentAdjustment/eid:EXT-42", {});

    check areaClient->deletePaymentAdjustment("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentAdjustment/42");
}

@test:Config {}
function testPaymentCardOperations() returns error? {
    netsuite:PaymentCard fetched = check areaClient->getPaymentCard("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentCard/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentCards('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentCard?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentCard({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentCard", {externalId: "value"});

    check areaClient->updatePaymentCard("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentCard/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentCard("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentCard/eid:EXT-42", {});

    check areaClient->deletePaymentCard("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentCard/42");
}

@test:Config {}
function testPaymentCardTokenOperations() returns error? {
    netsuite:PaymentCardToken fetched = check areaClient->getPaymentCardToken("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentCardToken/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentCardTokens('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentCardToken?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentCardToken({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentCardToken", {externalId: "value"});

    check areaClient->updatePaymentCardToken("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentCardToken/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentCardToken("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentCardToken/eid:EXT-42", {});

    check areaClient->deletePaymentCardToken("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentCardToken/42");
}

@test:Config {}
function testPaymentTokenTypeOperations() returns error? {
    netsuite:PaymentTokenType fetched = check areaClient->getPaymentTokenType("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paymentTokenType/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaymentTokenTypes('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paymentTokenType?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaymentTokenType({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paymentTokenType", {externalId: "value"});

    check areaClient->updatePaymentTokenType("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paymentTokenType/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaymentTokenType("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paymentTokenType/eid:EXT-42", {});

    check areaClient->deletePaymentTokenType("42");
    assertRequest("DELETE", "/services/rest/record/v1/paymentTokenType/42");
}

@test:Config {}
function testGeneralTokenOperations() returns error? {
    netsuite:GeneralToken fetched = check areaClient->getGeneralToken("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/generalToken/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listGeneralTokens('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/generalToken?limit=5");

    netsuite:RecordLocation created = check areaClient->createGeneralToken({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/generalToken", {externalId: "value"});

    check areaClient->updateGeneralToken("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/generalToken/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertGeneralToken("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/generalToken/eid:EXT-42", {});

    check areaClient->deleteGeneralToken("42");
    assertRequest("DELETE", "/services/rest/record/v1/generalToken/42");
}

@test:Config {}
function testAutomatedClearingHouseOperations() returns error? {
    netsuite:AutomatedClearingHouse fetched = check areaClient->getAutomatedClearingHouse("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/automatedClearingHouse/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listAutomatedClearingHouses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/automatedClearingHouse?limit=5");

    netsuite:RecordLocation created = check areaClient->createAutomatedClearingHouse({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/automatedClearingHouse", {externalId: "value"});

    check areaClient->updateAutomatedClearingHouse("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/automatedClearingHouse/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertAutomatedClearingHouse("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/automatedClearingHouse/eid:EXT-42", {});

    check areaClient->deleteAutomatedClearingHouse("42");
    assertRequest("DELETE", "/services/rest/record/v1/automatedClearingHouse/42");
}

@test:Config {}
function testDigitalWalletConfigurationOperations() returns error? {
    netsuite:DigitalWalletConfiguration fetched = check areaClient->getDigitalWalletConfiguration("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/digitalWalletConfiguration/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listDigitalWalletConfigurations('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/digitalWalletConfiguration?limit=5");

    netsuite:RecordLocation created = check areaClient->createDigitalWalletConfiguration({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/digitalWalletConfiguration", {externalId: "value"});

    check areaClient->updateDigitalWalletConfiguration("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/digitalWalletConfiguration/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertDigitalWalletConfiguration("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/digitalWalletConfiguration/eid:EXT-42", {});

    check areaClient->deleteDigitalWalletConfiguration("42");
    assertRequest("DELETE", "/services/rest/record/v1/digitalWalletConfiguration/42");
}

@test:Config {}
function testRevRecFieldMappingOperations() returns error? {
    netsuite:RevRecFieldMapping fetched = check areaClient->getRevRecFieldMapping("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/revRecFieldMapping/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listRevRecFieldMappings('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/revRecFieldMapping?limit=5");

    netsuite:RecordLocation created = check areaClient->createRevRecFieldMapping({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/revRecFieldMapping", {externalId: "value"});

    check areaClient->updateRevRecFieldMapping("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/revRecFieldMapping/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertRevRecFieldMapping("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/revRecFieldMapping/eid:EXT-42", {});

    check areaClient->deleteRevRecFieldMapping("42");
    assertRequest("DELETE", "/services/rest/record/v1/revRecFieldMapping/42");
}

@test:Config {}
function testRevRecScheduleOperations() returns error? {
    netsuite:RevRecSchedule fetched = check areaClient->getRevRecSchedule("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/revRecSchedule/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listRevRecSchedules('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/revRecSchedule?limit=5");

    netsuite:RecordLocation created = check areaClient->createRevRecSchedule({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/revRecSchedule", {externalId: "value"});

    check areaClient->updateRevRecSchedule("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/revRecSchedule/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertRevRecSchedule("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/revRecSchedule/eid:EXT-42", {});
}

@test:Config {}
function testRevRecTemplateOperations() returns error? {
    netsuite:RevRecTemplate fetched = check areaClient->getRevRecTemplate("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/revRecTemplate/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listRevRecTemplates('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/revRecTemplate?limit=5");

    netsuite:RecordLocation created = check areaClient->createRevRecTemplate({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/revRecTemplate", {externalId: "value"});

    check areaClient->updateRevRecTemplate("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/revRecTemplate/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertRevRecTemplate("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/revRecTemplate/eid:EXT-42", {});

    check areaClient->deleteRevRecTemplate("42");
    assertRequest("DELETE", "/services/rest/record/v1/revRecTemplate/42");
}

@test:Config {}
function testOtherNameOperations() returns error? {
    netsuite:OtherName fetched = check areaClient->getOtherName("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/otherName/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOtherNames('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/otherName?limit=5");

    netsuite:RecordLocation created = check areaClient->createOtherName({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/otherName", {externalId: "value"});

    check areaClient->updateOtherName("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/otherName/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOtherName("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/otherName/eid:EXT-42", {});

    check areaClient->deleteOtherName("42");
    assertRequest("DELETE", "/services/rest/record/v1/otherName/42");
}

@test:Config {}
function testOtherNameCategoryOperations() returns error? {
    netsuite:OtherNameCategory fetched = check areaClient->getOtherNameCategory("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/otherNameCategory/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listOtherNameCategories('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/otherNameCategory?limit=5");

    netsuite:RecordLocation created = check areaClient->createOtherNameCategory({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/otherNameCategory", {externalId: "value"});

    check areaClient->updateOtherNameCategory("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/otherNameCategory/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertOtherNameCategory("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/otherNameCategory/eid:EXT-42", {});

    check areaClient->deleteOtherNameCategory("42");
    assertRequest("DELETE", "/services/rest/record/v1/otherNameCategory/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteAccount(" ");
    test:assertTrue(result is netsuite:Error);
}
