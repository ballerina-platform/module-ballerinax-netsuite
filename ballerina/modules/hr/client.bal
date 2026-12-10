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

import ballerinax/netsuite;

# Client of the HR records of Oracle NetSuite, with typed operations: employees, payroll, time tracking, time off and expenses.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite HR", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets an employee.
    #
    # + id - Internal ID of the employee, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The employee, or a `netsuite:Error`
    remote isolated function getEmployee(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Employee|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("employee", id, queries);
        netsuite:Employee|error value = result.cloneWithType();
        return value is error ? conversionError("employee", value) : value;
    }

    # Lists employees. Each item carries the `id` and `links` of an employee.
    #
    # + queries - Filter and paging options
    # + return - A page of employees, or a `netsuite:Error`
    remote isolated function listEmployees(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("employee", queries);
    }

    # Creates an employee.
    #
    # + payload - Fields of the employee
    # + options - Options of the request
    # + return - The ID and URL of the new employee, or a `netsuite:Error`
    remote isolated function createEmployee(netsuite:Employee payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("employee", payload, options);
    }

    # Updates the given fields of an employee.
    #
    # + id - Internal ID of the employee, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateEmployee(string id, netsuite:Employee payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("employee", id, payload, options);
    }

    # Creates the employee with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the employee, with or without the `eid:` prefix
    # + payload - Fields of the employee
    # + options - Options of the request
    # + return - The ID and URL of the employee if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertEmployee(string externalId, netsuite:Employee payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("employee", externalId, payload, options);
    }

    # Deletes an employee.
    #
    # + id - Internal ID of the employee, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteEmployee(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("employee", id);
    }

    # Creates an expense report from an employee.
    #
    # + id - Internal ID of the employee, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new expense report
    # + options - Options of the request
    # + return - The ID and URL of the new expense report if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformEmployeeToExpenseReport(string id, netsuite:ExpenseReport payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("employee", id, "expenseReport", payload, options);
    }

    # Creates a time entry from an employee.
    #
    # + id - Internal ID of the employee, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new time entry
    # + options - Options of the request
    # + return - The ID and URL of the new time entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformEmployeeToTimeBill(string id, netsuite:TimeBill payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("employee", id, "timeBill", payload, options);
    }

    # Gets an HCM job.
    #
    # + id - Internal ID of the HCM job, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The HCM job, or a `netsuite:Error`
    remote isolated function getHcmJob(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:HcmJob|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("hcmJob", id, queries);
        netsuite:HcmJob|error value = result.cloneWithType();
        return value is error ? conversionError("HCM job", value) : value;
    }

    # Lists HCM jobs. Each item carries the `id` and `links` of an HCM job.
    #
    # + queries - Filter and paging options
    # + return - A page of HCM jobs, or a `netsuite:Error`
    remote isolated function listHcmJobs(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("hcmJob", queries);
    }

    # Creates an HCM job.
    #
    # + payload - Fields of the HCM job
    # + options - Options of the request
    # + return - The ID and URL of the new HCM job, or a `netsuite:Error`
    remote isolated function createHcmJob(netsuite:HcmJob payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("hcmJob", payload, options);
    }

    # Updates the given fields of an HCM job.
    #
    # + id - Internal ID of the HCM job, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateHcmJob(string id, netsuite:HcmJob payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("hcmJob", id, payload, options);
    }

    # Creates the HCM job with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the HCM job, with or without the `eid:` prefix
    # + payload - Fields of the HCM job
    # + options - Options of the request
    # + return - The ID and URL of the HCM job if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertHcmJob(string externalId, netsuite:HcmJob payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("hcmJob", externalId, payload, options);
    }

    # Deletes an HCM job.
    #
    # + id - Internal ID of the HCM job, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteHcmJob(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("hcmJob", id);
    }

    # Gets a payroll item.
    #
    # + id - Internal ID of the payroll item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payroll item, or a `netsuite:Error`
    remote isolated function getPayrollItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PayrollItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("payrollItem", id, queries);
        netsuite:PayrollItem|error value = result.cloneWithType();
        return value is error ? conversionError("payroll item", value) : value;
    }

    # Lists payroll items. Each item carries the `id` and `links` of a payroll item.
    #
    # + queries - Filter and paging options
    # + return - A page of payroll items, or a `netsuite:Error`
    remote isolated function listPayrollItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("payrollItem", queries);
    }

    # Creates a payroll item.
    #
    # + payload - Fields of the payroll item
    # + options - Options of the request
    # + return - The ID and URL of the new payroll item, or a `netsuite:Error`
    remote isolated function createPayrollItem(netsuite:PayrollItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("payrollItem", payload, options);
    }

    # Updates the given fields of a payroll item.
    #
    # + id - Internal ID of the payroll item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePayrollItem(string id, netsuite:PayrollItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("payrollItem", id, payload, options);
    }

    # Creates the payroll item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payroll item, with or without the `eid:` prefix
    # + payload - Fields of the payroll item
    # + options - Options of the request
    # + return - The ID and URL of the payroll item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPayrollItem(string externalId, netsuite:PayrollItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("payrollItem", externalId, payload, options);
    }

    # Deletes a payroll item.
    #
    # + id - Internal ID of the payroll item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePayrollItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("payrollItem", id);
    }

    # Gets a paycheck.
    #
    # + id - Internal ID of the paycheck, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The paycheck, or a `netsuite:Error`
    remote isolated function getPaycheck(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Paycheck|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paycheck", id, queries);
        netsuite:Paycheck|error value = result.cloneWithType();
        return value is error ? conversionError("paycheck", value) : value;
    }

    # Lists paychecks. Each item carries the `id` and `links` of a paycheck.
    #
    # + queries - Filter and paging options
    # + return - A page of paychecks, or a `netsuite:Error`
    remote isolated function listPaychecks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paycheck", queries);
    }

    # Updates the given fields of a paycheck.
    #
    # + id - Internal ID of the paycheck, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaycheck(string id, netsuite:Paycheck payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paycheck", id, payload, options);
    }

    # Creates the paycheck with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the paycheck, with or without the `eid:` prefix
    # + payload - Fields of the paycheck
    # + options - Options of the request
    # + return - The ID and URL of the paycheck if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaycheck(string externalId, netsuite:Paycheck payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paycheck", externalId, payload, options);
    }

    # Deletes a paycheck.
    #
    # + id - Internal ID of the paycheck, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaycheck(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paycheck", id);
    }

    # Gets a paycheck insight statement.
    #
    # + id - Internal ID of the paycheck insight statement, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The paycheck insight statement, or a `netsuite:Error`
    remote isolated function getPaycheckInsightStatement(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaycheckInsightStatement|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paycheckInsightStatement", id, queries);
        netsuite:PaycheckInsightStatement|error value = result.cloneWithType();
        return value is error ? conversionError("paycheck insight statement", value) : value;
    }

    # Creates a paycheck insight statement.
    #
    # + payload - Fields of the paycheck insight statement
    # + options - Options of the request
    # + return - The ID and URL of the new paycheck insight statement, or a `netsuite:Error`
    remote isolated function createPaycheckInsightStatement(netsuite:PaycheckInsightStatement payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paycheckInsightStatement", payload, options);
    }

    # Updates the given fields of a paycheck insight statement.
    #
    # + id - Internal ID of the paycheck insight statement, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaycheckInsightStatement(string id, netsuite:PaycheckInsightStatement payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paycheckInsightStatement", id, payload, options);
    }

    # Creates the paycheck insight statement with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the paycheck insight statement, with or without the `eid:` prefix
    # + payload - Fields of the paycheck insight statement
    # + options - Options of the request
    # + return - The ID and URL of the paycheck insight statement if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaycheckInsightStatement(string externalId, netsuite:PaycheckInsightStatement payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paycheckInsightStatement", externalId, payload, options);
    }

    # Gets a paycheck journal.
    #
    # + id - Internal ID of the paycheck journal, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The paycheck journal, or a `netsuite:Error`
    remote isolated function getPaycheckJournal(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaycheckJournal|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paycheckJournal", id, queries);
        netsuite:PaycheckJournal|error value = result.cloneWithType();
        return value is error ? conversionError("paycheck journal", value) : value;
    }

    # Lists paycheck journals. Each item carries the `id` and `links` of a paycheck journal.
    #
    # + queries - Filter and paging options
    # + return - A page of paycheck journals, or a `netsuite:Error`
    remote isolated function listPaycheckJournals(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paycheckJournal", queries);
    }

    # Creates a paycheck journal.
    #
    # + payload - Fields of the paycheck journal
    # + options - Options of the request
    # + return - The ID and URL of the new paycheck journal, or a `netsuite:Error`
    remote isolated function createPaycheckJournal(netsuite:PaycheckJournal payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paycheckJournal", payload, options);
    }

    # Updates the given fields of a paycheck journal.
    #
    # + id - Internal ID of the paycheck journal, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaycheckJournal(string id, netsuite:PaycheckJournal payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paycheckJournal", id, payload, options);
    }

    # Creates the paycheck journal with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the paycheck journal, with or without the `eid:` prefix
    # + payload - Fields of the paycheck journal
    # + options - Options of the request
    # + return - The ID and URL of the paycheck journal if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaycheckJournal(string externalId, netsuite:PaycheckJournal payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paycheckJournal", externalId, payload, options);
    }

    # Deletes a paycheck journal.
    #
    # + id - Internal ID of the paycheck journal, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaycheckJournal(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paycheckJournal", id);
    }

    # Gets a time entry.
    #
    # + id - Internal ID of the time entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The time entry, or a `netsuite:Error`
    remote isolated function getTimeBill(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TimeBill|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("timeBill", id, queries);
        netsuite:TimeBill|error value = result.cloneWithType();
        return value is error ? conversionError("time entry", value) : value;
    }

    # Lists time entries. Each item carries the `id` and `links` of a time entry.
    #
    # + queries - Filter and paging options
    # + return - A page of time entries, or a `netsuite:Error`
    remote isolated function listTimeBills(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("timeBill", queries);
    }

    # Creates a time entry.
    #
    # + payload - Fields of the time entry
    # + options - Options of the request
    # + return - The ID and URL of the new time entry, or a `netsuite:Error`
    remote isolated function createTimeBill(netsuite:TimeBill payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("timeBill", payload, options);
    }

    # Updates the given fields of a time entry.
    #
    # + id - Internal ID of the time entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTimeBill(string id, netsuite:TimeBill payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("timeBill", id, payload, options);
    }

    # Creates the time entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the time entry, with or without the `eid:` prefix
    # + payload - Fields of the time entry
    # + options - Options of the request
    # + return - The ID and URL of the time entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTimeBill(string externalId, netsuite:TimeBill payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("timeBill", externalId, payload, options);
    }

    # Deletes a time entry.
    #
    # + id - Internal ID of the time entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTimeBill(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("timeBill", id);
    }

    # Gets a timesheet.
    #
    # + id - Internal ID of the timesheet, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The timesheet, or a `netsuite:Error`
    remote isolated function getTimeSheet(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TimeSheet|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("timeSheet", id, queries);
        netsuite:TimeSheet|error value = result.cloneWithType();
        return value is error ? conversionError("timesheet", value) : value;
    }

    # Lists timesheets. Each item carries the `id` and `links` of a timesheet.
    #
    # + queries - Filter and paging options
    # + return - A page of timesheets, or a `netsuite:Error`
    remote isolated function listTimeSheets(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("timeSheet", queries);
    }

    # Creates a timesheet.
    #
    # + payload - Fields of the timesheet
    # + options - Options of the request
    # + return - The ID and URL of the new timesheet, or a `netsuite:Error`
    remote isolated function createTimeSheet(netsuite:TimeSheet payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("timeSheet", payload, options);
    }

    # Updates the given fields of a timesheet.
    #
    # + id - Internal ID of the timesheet, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTimeSheet(string id, netsuite:TimeSheet payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("timeSheet", id, payload, options);
    }

    # Creates the timesheet with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the timesheet, with or without the `eid:` prefix
    # + payload - Fields of the timesheet
    # + options - Options of the request
    # + return - The ID and URL of the timesheet if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTimeSheet(string externalId, netsuite:TimeSheet payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("timeSheet", externalId, payload, options);
    }

    # Deletes a timesheet.
    #
    # + id - Internal ID of the timesheet, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTimeSheet(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("timeSheet", id);
    }

    # Gets a time off request.
    #
    # + id - Internal ID of the time off request, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The time off request, or a `netsuite:Error`
    remote isolated function getTimeOffRequest(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TimeOffRequest|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("timeOffRequest", id, queries);
        netsuite:TimeOffRequest|error value = result.cloneWithType();
        return value is error ? conversionError("time off request", value) : value;
    }

    # Lists time off requests. Each item carries the `id` and `links` of a time off request.
    #
    # + queries - Filter and paging options
    # + return - A page of time off requests, or a `netsuite:Error`
    remote isolated function listTimeOffRequests(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("timeOffRequest", queries);
    }

    # Creates a time off request.
    #
    # + payload - Fields of the time off request
    # + options - Options of the request
    # + return - The ID and URL of the new time off request, or a `netsuite:Error`
    remote isolated function createTimeOffRequest(netsuite:TimeOffRequest payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("timeOffRequest", payload, options);
    }

    # Updates the given fields of a time off request.
    #
    # + id - Internal ID of the time off request, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTimeOffRequest(string id, netsuite:TimeOffRequest payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("timeOffRequest", id, payload, options);
    }

    # Creates the time off request with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the time off request, with or without the `eid:` prefix
    # + payload - Fields of the time off request
    # + options - Options of the request
    # + return - The ID and URL of the time off request if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTimeOffRequest(string externalId, netsuite:TimeOffRequest payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("timeOffRequest", externalId, payload, options);
    }

    # Deletes a time off request.
    #
    # + id - Internal ID of the time off request, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTimeOffRequest(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("timeOffRequest", id);
    }

    # Gets an expense report.
    #
    # + id - Internal ID of the expense report, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The expense report, or a `netsuite:Error`
    remote isolated function getExpenseReport(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ExpenseReport|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("expenseReport", id, queries);
        netsuite:ExpenseReport|error value = result.cloneWithType();
        return value is error ? conversionError("expense report", value) : value;
    }

    # Lists expense reports. Each item carries the `id` and `links` of an expense report.
    #
    # + queries - Filter and paging options
    # + return - A page of expense reports, or a `netsuite:Error`
    remote isolated function listExpenseReports(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("expenseReport", queries);
    }

    # Creates an expense report.
    #
    # + payload - Fields of the expense report
    # + options - Options of the request
    # + return - The ID and URL of the new expense report, or a `netsuite:Error`
    remote isolated function createExpenseReport(netsuite:ExpenseReport payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("expenseReport", payload, options);
    }

    # Updates the given fields of an expense report.
    #
    # + id - Internal ID of the expense report, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateExpenseReport(string id, netsuite:ExpenseReport payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("expenseReport", id, payload, options);
    }

    # Creates the expense report with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the expense report, with or without the `eid:` prefix
    # + payload - Fields of the expense report
    # + options - Options of the request
    # + return - The ID and URL of the expense report if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertExpenseReport(string externalId, netsuite:ExpenseReport payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("expenseReport", externalId, payload, options);
    }

    # Deletes an expense report.
    #
    # + id - Internal ID of the expense report, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteExpenseReport(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("expenseReport", id);
    }

    # Gets an expense.
    #
    # + id - Internal ID of the expense, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The expense, or a `netsuite:Error`
    remote isolated function getExpense(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Expense|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("expense", id, queries);
        netsuite:Expense|error value = result.cloneWithType();
        return value is error ? conversionError("expense", value) : value;
    }

    # Lists expenses. Each item carries the `id` and `links` of an expense.
    #
    # + queries - Filter and paging options
    # + return - A page of expenses, or a `netsuite:Error`
    remote isolated function listExpenses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("expense", queries);
    }

    # Creates an expense.
    #
    # + payload - Fields of the expense
    # + options - Options of the request
    # + return - The ID and URL of the new expense, or a `netsuite:Error`
    remote isolated function createExpense(netsuite:Expense payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("expense", payload, options);
    }

    # Updates the given fields of an expense.
    #
    # + id - Internal ID of the expense, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateExpense(string id, netsuite:Expense payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("expense", id, payload, options);
    }

    # Creates the expense with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the expense, with or without the `eid:` prefix
    # + payload - Fields of the expense
    # + options - Options of the request
    # + return - The ID and URL of the expense if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertExpense(string externalId, netsuite:Expense payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("expense", externalId, payload, options);
    }

    # Deletes an expense.
    #
    # + id - Internal ID of the expense, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteExpense(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("expense", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
