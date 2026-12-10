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

const MOCK_URL = "http://localhost:9603";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener(9603) {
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
function testEmployeeOperations() returns error? {
    netsuite:Employee fetched = check areaClient->getEmployee("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/employee/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listEmployees('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/employee?limit=5");

    netsuite:RecordLocation created = check areaClient->createEmployee({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/employee", {externalId: "value"});

    check areaClient->updateEmployee("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/employee/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertEmployee("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/employee/eid:EXT-42", {});

    check areaClient->deleteEmployee("42");
    assertRequest("DELETE", "/services/rest/record/v1/employee/42");

    netsuite:RecordLocation? expenseReportLocation = check areaClient->transformEmployeeToExpenseReport("42");
    test:assertEquals(expenseReportLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/employee/42/!transform/expenseReport", {});

    netsuite:RecordLocation? timeBillLocation = check areaClient->transformEmployeeToTimeBill("42");
    test:assertEquals(timeBillLocation?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/employee/42/!transform/timeBill", {});
}

@test:Config {}
function testHcmJobOperations() returns error? {
    netsuite:HcmJob fetched = check areaClient->getHcmJob("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/hcmJob/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listHcmJobs('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/hcmJob?limit=5");

    netsuite:RecordLocation created = check areaClient->createHcmJob({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/hcmJob", {externalId: "value"});

    check areaClient->updateHcmJob("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/hcmJob/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertHcmJob("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/hcmJob/eid:EXT-42", {});

    check areaClient->deleteHcmJob("42");
    assertRequest("DELETE", "/services/rest/record/v1/hcmJob/42");
}

@test:Config {}
function testPayrollItemOperations() returns error? {
    netsuite:PayrollItem fetched = check areaClient->getPayrollItem("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/payrollItem/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPayrollItems('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/payrollItem?limit=5");

    netsuite:RecordLocation created = check areaClient->createPayrollItem({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/payrollItem", {externalId: "value"});

    check areaClient->updatePayrollItem("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/payrollItem/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPayrollItem("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/payrollItem/eid:EXT-42", {});

    check areaClient->deletePayrollItem("42");
    assertRequest("DELETE", "/services/rest/record/v1/payrollItem/42");
}

@test:Config {}
function testPaycheckOperations() returns error? {
    netsuite:Paycheck fetched = check areaClient->getPaycheck("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paycheck/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaychecks('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paycheck?limit=5");

    check areaClient->updatePaycheck("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paycheck/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaycheck("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paycheck/eid:EXT-42", {});

    check areaClient->deletePaycheck("42");
    assertRequest("DELETE", "/services/rest/record/v1/paycheck/42");
}

@test:Config {}
function testPaycheckInsightStatementOperations() returns error? {
    netsuite:PaycheckInsightStatement fetched = check areaClient->getPaycheckInsightStatement("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paycheckInsightStatement/42?expandSubResources=true");

    netsuite:RecordLocation created = check areaClient->createPaycheckInsightStatement({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paycheckInsightStatement", {externalId: "value"});

    check areaClient->updatePaycheckInsightStatement("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paycheckInsightStatement/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaycheckInsightStatement("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paycheckInsightStatement/eid:EXT-42", {});
}

@test:Config {}
function testPaycheckJournalOperations() returns error? {
    netsuite:PaycheckJournal fetched = check areaClient->getPaycheckJournal("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/paycheckJournal/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listPaycheckJournals('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/paycheckJournal?limit=5");

    netsuite:RecordLocation created = check areaClient->createPaycheckJournal({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/paycheckJournal", {externalId: "value"});

    check areaClient->updatePaycheckJournal("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/paycheckJournal/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertPaycheckJournal("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/paycheckJournal/eid:EXT-42", {});

    check areaClient->deletePaycheckJournal("42");
    assertRequest("DELETE", "/services/rest/record/v1/paycheckJournal/42");
}

@test:Config {}
function testTimeBillOperations() returns error? {
    netsuite:TimeBill fetched = check areaClient->getTimeBill("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/timeBill/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTimeBills('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/timeBill?limit=5");

    netsuite:RecordLocation created = check areaClient->createTimeBill({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/timeBill", {externalId: "value"});

    check areaClient->updateTimeBill("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/timeBill/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTimeBill("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/timeBill/eid:EXT-42", {});

    check areaClient->deleteTimeBill("42");
    assertRequest("DELETE", "/services/rest/record/v1/timeBill/42");
}

@test:Config {}
function testTimeSheetOperations() returns error? {
    netsuite:TimeSheet fetched = check areaClient->getTimeSheet("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/timeSheet/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTimeSheets('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/timeSheet?limit=5");

    netsuite:RecordLocation created = check areaClient->createTimeSheet({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/timeSheet", {externalId: "value"});

    check areaClient->updateTimeSheet("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/timeSheet/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTimeSheet("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/timeSheet/eid:EXT-42", {});

    check areaClient->deleteTimeSheet("42");
    assertRequest("DELETE", "/services/rest/record/v1/timeSheet/42");
}

@test:Config {}
function testTimeOffRequestOperations() returns error? {
    netsuite:TimeOffRequest fetched = check areaClient->getTimeOffRequest("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/timeOffRequest/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listTimeOffRequests('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/timeOffRequest?limit=5");

    netsuite:RecordLocation created = check areaClient->createTimeOffRequest({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/timeOffRequest", {externalId: "value"});

    check areaClient->updateTimeOffRequest("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/timeOffRequest/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertTimeOffRequest("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/timeOffRequest/eid:EXT-42", {});

    check areaClient->deleteTimeOffRequest("42");
    assertRequest("DELETE", "/services/rest/record/v1/timeOffRequest/42");
}

@test:Config {}
function testExpenseReportOperations() returns error? {
    netsuite:ExpenseReport fetched = check areaClient->getExpenseReport("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/expenseReport/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listExpenseReports('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/expenseReport?limit=5");

    netsuite:RecordLocation created = check areaClient->createExpenseReport({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/expenseReport", {externalId: "value"});

    check areaClient->updateExpenseReport("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/expenseReport/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertExpenseReport("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/expenseReport/eid:EXT-42", {});

    check areaClient->deleteExpenseReport("42");
    assertRequest("DELETE", "/services/rest/record/v1/expenseReport/42");
}

@test:Config {}
function testExpenseOperations() returns error? {
    netsuite:Expense fetched = check areaClient->getExpense("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/expense/42?expandSubResources=true");

    netsuite:RecordCollection page = check areaClient->listExpenses('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/expense?limit=5");

    netsuite:RecordLocation created = check areaClient->createExpense({externalId: "value"});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/expense", {externalId: "value"});

    check areaClient->updateExpense("42", {externalId: "value"});
    assertRequest("PATCH", "/services/rest/record/v1/expense/42", {externalId: "value"});

    netsuite:RecordLocation? upserted = check areaClient->upsertExpense("EXT-42", {});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/expense/eid:EXT-42", {});

    check areaClient->deleteExpense("42");
    assertRequest("DELETE", "/services/rest/record/v1/expense/42");
}

@test:Config {}
function testInvalidIdIsRejected() {
    netsuite:Error? result = areaClient->deleteEmployee(" ");
    test:assertTrue(result is netsuite:Error);
}
