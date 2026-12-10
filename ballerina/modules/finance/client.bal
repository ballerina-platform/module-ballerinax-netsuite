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

# Client of the Finance records of Oracle NetSuite, with typed operations: accounts, journals, banking, budgets, currencies, taxes, payment instruments and revenue recognition.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Finance", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets an account.
    #
    # + id - Internal ID of the account, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The account, or a `netsuite:Error`
    remote isolated function getAccount(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Account|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("account", id, queries);
        netsuite:Account|error value = result.cloneWithType();
        return value is error ? conversionError("account", value) : value;
    }

    # Lists accounts. Each item carries the `id` and `links` of an account.
    #
    # + queries - Filter and paging options
    # + return - A page of accounts, or a `netsuite:Error`
    remote isolated function listAccounts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("account", queries);
    }

    # Creates an account.
    #
    # + payload - Fields of the account
    # + options - Options of the request
    # + return - The ID and URL of the new account, or a `netsuite:Error`
    remote isolated function createAccount(netsuite:Account payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("account", payload, options);
    }

    # Updates the given fields of an account.
    #
    # + id - Internal ID of the account, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAccount(string id, netsuite:Account payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("account", id, payload, options);
    }

    # Creates the account with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the account, with or without the `eid:` prefix
    # + payload - Fields of the account
    # + options - Options of the request
    # + return - The ID and URL of the account if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAccount(string externalId, netsuite:Account payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("account", externalId, payload, options);
    }

    # Deletes an account.
    #
    # + id - Internal ID of the account, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAccount(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("account", id);
    }

    # Gets an accounting book.
    #
    # + id - Internal ID of the accounting book, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The accounting book, or a `netsuite:Error`
    remote isolated function getAccountingBook(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AccountingBook|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("accountingBook", id, queries);
        netsuite:AccountingBook|error value = result.cloneWithType();
        return value is error ? conversionError("accounting book", value) : value;
    }

    # Lists accounting books. Each item carries the `id` and `links` of an accounting book.
    #
    # + queries - Filter and paging options
    # + return - A page of accounting books, or a `netsuite:Error`
    remote isolated function listAccountingBooks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("accountingBook", queries);
    }

    # Creates an accounting book.
    #
    # + payload - Fields of the accounting book
    # + options - Options of the request
    # + return - The ID and URL of the new accounting book, or a `netsuite:Error`
    remote isolated function createAccountingBook(netsuite:AccountingBook payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("accountingBook", payload, options);
    }

    # Updates the given fields of an accounting book.
    #
    # + id - Internal ID of the accounting book, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAccountingBook(string id, netsuite:AccountingBook payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("accountingBook", id, payload, options);
    }

    # Creates the accounting book with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the accounting book, with or without the `eid:` prefix
    # + payload - Fields of the accounting book
    # + options - Options of the request
    # + return - The ID and URL of the accounting book if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAccountingBook(string externalId, netsuite:AccountingBook payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("accountingBook", externalId, payload, options);
    }

    # Deletes an accounting book.
    #
    # + id - Internal ID of the accounting book, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAccountingBook(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("accountingBook", id);
    }

    # Gets an accounting period.
    #
    # + id - Internal ID of the accounting period, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The accounting period, or a `netsuite:Error`
    remote isolated function getAccountingPeriod(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AccountingPeriod|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("accountingPeriod", id, queries);
        netsuite:AccountingPeriod|error value = result.cloneWithType();
        return value is error ? conversionError("accounting period", value) : value;
    }

    # Lists accounting periods. Each item carries the `id` and `links` of an accounting period.
    #
    # + queries - Filter and paging options
    # + return - A page of accounting periods, or a `netsuite:Error`
    remote isolated function listAccountingPeriods(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("accountingPeriod", queries);
    }

    # Creates an accounting period.
    #
    # + payload - Fields of the accounting period
    # + options - Options of the request
    # + return - The ID and URL of the new accounting period, or a `netsuite:Error`
    remote isolated function createAccountingPeriod(netsuite:AccountingPeriod payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("accountingPeriod", payload, options);
    }

    # Updates the given fields of an accounting period.
    #
    # + id - Internal ID of the accounting period, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAccountingPeriod(string id, netsuite:AccountingPeriod payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("accountingPeriod", id, payload, options);
    }

    # Creates the accounting period with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the accounting period, with or without the `eid:` prefix
    # + payload - Fields of the accounting period
    # + options - Options of the request
    # + return - The ID and URL of the accounting period if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAccountingPeriod(string externalId, netsuite:AccountingPeriod payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("accountingPeriod", externalId, payload, options);
    }

    # Deletes an accounting period.
    #
    # + id - Internal ID of the accounting period, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAccountingPeriod(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("accountingPeriod", id);
    }

    # Gets a journal entry.
    #
    # + id - Internal ID of the journal entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The journal entry, or a `netsuite:Error`
    remote isolated function getJournalEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:JournalEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("journalEntry", id, queries);
        netsuite:JournalEntry|error value = result.cloneWithType();
        return value is error ? conversionError("journal entry", value) : value;
    }

    # Lists journal entries. Each item carries the `id` and `links` of a journal entry.
    #
    # + queries - Filter and paging options
    # + return - A page of journal entries, or a `netsuite:Error`
    remote isolated function listJournalEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("journalEntry", queries);
    }

    # Creates a journal entry.
    #
    # + payload - Fields of the journal entry
    # + options - Options of the request
    # + return - The ID and URL of the new journal entry, or a `netsuite:Error`
    remote isolated function createJournalEntry(netsuite:JournalEntry payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("journalEntry", payload, options);
    }

    # Updates the given fields of a journal entry.
    #
    # + id - Internal ID of the journal entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateJournalEntry(string id, netsuite:JournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("journalEntry", id, payload, options);
    }

    # Creates the journal entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the journal entry, with or without the `eid:` prefix
    # + payload - Fields of the journal entry
    # + options - Options of the request
    # + return - The ID and URL of the journal entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertJournalEntry(string externalId, netsuite:JournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("journalEntry", externalId, payload, options);
    }

    # Deletes a journal entry.
    #
    # + id - Internal ID of the journal entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteJournalEntry(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("journalEntry", id);
    }

    # Gets an advanced intercompany journal entry.
    #
    # + id - Internal ID of the advanced intercompany journal entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The advanced intercompany journal entry, or a `netsuite:Error`
    remote isolated function getAdvIntercompanyJournalEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AdvIntercompanyJournalEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("advIntercompanyJournalEntry", id, queries);
        netsuite:AdvIntercompanyJournalEntry|error value = result.cloneWithType();
        return value is error ? conversionError("advanced intercompany journal entry", value) : value;
    }

    # Lists advanced intercompany journal entries. Each item carries the `id` and `links` of an advanced intercompany journal entry.
    #
    # + queries - Filter and paging options
    # + return - A page of advanced intercompany journal entries, or a `netsuite:Error`
    remote isolated function listAdvIntercompanyJournalEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("advIntercompanyJournalEntry", queries);
    }

    # Creates an advanced intercompany journal entry.
    #
    # + payload - Fields of the advanced intercompany journal entry
    # + options - Options of the request
    # + return - The ID and URL of the new advanced intercompany journal entry, or a `netsuite:Error`
    remote isolated function createAdvIntercompanyJournalEntry(netsuite:AdvIntercompanyJournalEntry payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("advIntercompanyJournalEntry", payload, options);
    }

    # Updates the given fields of an advanced intercompany journal entry.
    #
    # + id - Internal ID of the advanced intercompany journal entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAdvIntercompanyJournalEntry(string id, netsuite:AdvIntercompanyJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("advIntercompanyJournalEntry", id, payload, options);
    }

    # Creates the advanced intercompany journal entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the advanced intercompany journal entry, with or without the `eid:` prefix
    # + payload - Fields of the advanced intercompany journal entry
    # + options - Options of the request
    # + return - The ID and URL of the advanced intercompany journal entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAdvIntercompanyJournalEntry(string externalId, netsuite:AdvIntercompanyJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("advIntercompanyJournalEntry", externalId, payload, options);
    }

    # Deletes an advanced intercompany journal entry.
    #
    # + id - Internal ID of the advanced intercompany journal entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAdvIntercompanyJournalEntry(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("advIntercompanyJournalEntry", id);
    }

    # Gets an intercompany journal entry.
    #
    # + id - Internal ID of the intercompany journal entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The intercompany journal entry, or a `netsuite:Error`
    remote isolated function getIntercompanyJournalEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:IntercompanyJournalEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("intercompanyJournalEntry", id, queries);
        netsuite:IntercompanyJournalEntry|error value = result.cloneWithType();
        return value is error ? conversionError("intercompany journal entry", value) : value;
    }

    # Lists intercompany journal entries. Each item carries the `id` and `links` of an intercompany journal entry.
    #
    # + queries - Filter and paging options
    # + return - A page of intercompany journal entries, or a `netsuite:Error`
    remote isolated function listIntercompanyJournalEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("intercompanyJournalEntry", queries);
    }

    # Creates an intercompany journal entry.
    #
    # + payload - Fields of the intercompany journal entry
    # + options - Options of the request
    # + return - The ID and URL of the new intercompany journal entry, or a `netsuite:Error`
    remote isolated function createIntercompanyJournalEntry(netsuite:IntercompanyJournalEntry payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("intercompanyJournalEntry", payload, options);
    }

    # Updates the given fields of an intercompany journal entry.
    #
    # + id - Internal ID of the intercompany journal entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateIntercompanyJournalEntry(string id, netsuite:IntercompanyJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("intercompanyJournalEntry", id, payload, options);
    }

    # Creates the intercompany journal entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the intercompany journal entry, with or without the `eid:` prefix
    # + payload - Fields of the intercompany journal entry
    # + options - Options of the request
    # + return - The ID and URL of the intercompany journal entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertIntercompanyJournalEntry(string externalId, netsuite:IntercompanyJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("intercompanyJournalEntry", externalId, payload, options);
    }

    # Deletes an intercompany journal entry.
    #
    # + id - Internal ID of the intercompany journal entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteIntercompanyJournalEntry(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("intercompanyJournalEntry", id);
    }

    # Gets a statistical journal entry.
    #
    # + id - Internal ID of the statistical journal entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The statistical journal entry, or a `netsuite:Error`
    remote isolated function getStatisticalJournalEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:StatisticalJournalEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("statisticalJournalEntry", id, queries);
        netsuite:StatisticalJournalEntry|error value = result.cloneWithType();
        return value is error ? conversionError("statistical journal entry", value) : value;
    }

    # Lists statistical journal entries. Each item carries the `id` and `links` of a statistical journal entry.
    #
    # + queries - Filter and paging options
    # + return - A page of statistical journal entries, or a `netsuite:Error`
    remote isolated function listStatisticalJournalEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("statisticalJournalEntry", queries);
    }

    # Creates a statistical journal entry.
    #
    # + payload - Fields of the statistical journal entry
    # + options - Options of the request
    # + return - The ID and URL of the new statistical journal entry, or a `netsuite:Error`
    remote isolated function createStatisticalJournalEntry(netsuite:StatisticalJournalEntry payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("statisticalJournalEntry", payload, options);
    }

    # Updates the given fields of a statistical journal entry.
    #
    # + id - Internal ID of the statistical journal entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateStatisticalJournalEntry(string id, netsuite:StatisticalJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("statisticalJournalEntry", id, payload, options);
    }

    # Creates the statistical journal entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the statistical journal entry, with or without the `eid:` prefix
    # + payload - Fields of the statistical journal entry
    # + options - Options of the request
    # + return - The ID and URL of the statistical journal entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertStatisticalJournalEntry(string externalId, netsuite:StatisticalJournalEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("statisticalJournalEntry", externalId, payload, options);
    }

    # Deletes a statistical journal entry.
    #
    # + id - Internal ID of the statistical journal entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteStatisticalJournalEntry(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("statisticalJournalEntry", id);
    }

    # Gets a period end journal.
    #
    # + id - Internal ID of the period end journal, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The period end journal, or a `netsuite:Error`
    remote isolated function getPeriodEndJournal(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PeriodEndJournal|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("periodEndJournal", id, queries);
        netsuite:PeriodEndJournal|error value = result.cloneWithType();
        return value is error ? conversionError("period end journal", value) : value;
    }

    # Lists period end journals. Each item carries the `id` and `links` of a period end journal.
    #
    # + queries - Filter and paging options
    # + return - A page of period end journals, or a `netsuite:Error`
    remote isolated function listPeriodEndJournals(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("periodEndJournal", queries);
    }

    # Updates the given fields of a period end journal.
    #
    # + id - Internal ID of the period end journal, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePeriodEndJournal(string id, netsuite:PeriodEndJournal payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("periodEndJournal", id, payload, options);
    }

    # Creates the period end journal with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the period end journal, with or without the `eid:` prefix
    # + payload - Fields of the period end journal
    # + options - Options of the request
    # + return - The ID and URL of the period end journal if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPeriodEndJournal(string externalId, netsuite:PeriodEndJournal payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("periodEndJournal", externalId, payload, options);
    }

    # Gets a tax adjustment journal entry.
    #
    # + id - Internal ID of the tax adjustment journal entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax adjustment journal entry, or a `netsuite:Error`
    remote isolated function getTaxAdjustmentJournalEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxAdjustmentJournalEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxAdjustmentJournalEntry", id, queries);
        netsuite:TaxAdjustmentJournalEntry|error value = result.cloneWithType();
        return value is error ? conversionError("tax adjustment journal entry", value) : value;
    }

    # Lists tax adjustment journal entries. Each item carries the `id` and `links` of a tax adjustment journal entry.
    #
    # + queries - Filter and paging options
    # + return - A page of tax adjustment journal entries, or a `netsuite:Error`
    remote isolated function listTaxAdjustmentJournalEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxAdjustmentJournalEntry", queries);
    }

    # Gets an analytical impact.
    #
    # + id - Internal ID of the analytical impact, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The analytical impact, or a `netsuite:Error`
    remote isolated function getAnalyticalImpact(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AnalyticalImpact|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("analyticalImpact", id, queries);
        netsuite:AnalyticalImpact|error value = result.cloneWithType();
        return value is error ? conversionError("analytical impact", value) : value;
    }

    # Lists analytical impacts. Each item carries the `id` and `links` of an analytical impact.
    #
    # + queries - Filter and paging options
    # + return - A page of analytical impacts, or a `netsuite:Error`
    remote isolated function listAnalyticalImpacts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("analyticalImpact", queries);
    }

    # Creates an analytical impact.
    #
    # + payload - Fields of the analytical impact
    # + options - Options of the request
    # + return - The ID and URL of the new analytical impact, or a `netsuite:Error`
    remote isolated function createAnalyticalImpact(netsuite:AnalyticalImpact payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("analyticalImpact", payload, options);
    }

    # Updates the given fields of an analytical impact.
    #
    # + id - Internal ID of the analytical impact, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAnalyticalImpact(string id, netsuite:AnalyticalImpact payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("analyticalImpact", id, payload, options);
    }

    # Creates the analytical impact with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the analytical impact, with or without the `eid:` prefix
    # + payload - Fields of the analytical impact
    # + options - Options of the request
    # + return - The ID and URL of the analytical impact if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAnalyticalImpact(string externalId, netsuite:AnalyticalImpact payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("analyticalImpact", externalId, payload, options);
    }

    # Deletes an analytical impact.
    #
    # + id - Internal ID of the analytical impact, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAnalyticalImpact(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("analyticalImpact", id);
    }

    # Gets an impact subcategory.
    #
    # + id - Internal ID of the impact subcategory, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The impact subcategory, or a `netsuite:Error`
    remote isolated function getImpactSubcategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ImpactSubcategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("impactSubcategory", id, queries);
        netsuite:ImpactSubcategory|error value = result.cloneWithType();
        return value is error ? conversionError("impact subcategory", value) : value;
    }

    # Lists impact subcategories. Each item carries the `id` and `links` of an impact subcategory.
    #
    # + queries - Filter and paging options
    # + return - A page of impact subcategories, or a `netsuite:Error`
    remote isolated function listImpactSubcategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("impactSubcategory", queries);
    }

    # Creates an impact subcategory.
    #
    # + payload - Fields of the impact subcategory
    # + options - Options of the request
    # + return - The ID and URL of the new impact subcategory, or a `netsuite:Error`
    remote isolated function createImpactSubcategory(netsuite:ImpactSubcategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("impactSubcategory", payload, options);
    }

    # Updates the given fields of an impact subcategory.
    #
    # + id - Internal ID of the impact subcategory, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateImpactSubcategory(string id, netsuite:ImpactSubcategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("impactSubcategory", id, payload, options);
    }

    # Creates the impact subcategory with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the impact subcategory, with or without the `eid:` prefix
    # + payload - Fields of the impact subcategory
    # + options - Options of the request
    # + return - The ID and URL of the impact subcategory if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertImpactSubcategory(string externalId, netsuite:ImpactSubcategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("impactSubcategory", externalId, payload, options);
    }

    # Deletes an impact subcategory.
    #
    # + id - Internal ID of the impact subcategory, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteImpactSubcategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("impactSubcategory", id);
    }

    # Gets a banking statement.
    #
    # + id - Internal ID of the banking statement, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The banking statement, or a `netsuite:Error`
    remote isolated function getBankingStatement(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BankingStatement|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bankingStatement", id, queries);
        netsuite:BankingStatement|error value = result.cloneWithType();
        return value is error ? conversionError("banking statement", value) : value;
    }

    # Lists banking statements. Each item carries the `id` and `links` of a banking statement.
    #
    # + queries - Filter and paging options
    # + return - A page of banking statements, or a `netsuite:Error`
    remote isolated function listBankingStatements(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bankingStatement", queries);
    }

    # Gets a banking transaction.
    #
    # + id - Internal ID of the banking transaction, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The banking transaction, or a `netsuite:Error`
    remote isolated function getBankingTransaction(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BankingTransaction|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bankingTransaction", id, queries);
        netsuite:BankingTransaction|error value = result.cloneWithType();
        return value is error ? conversionError("banking transaction", value) : value;
    }

    # Lists banking transactions. Each item carries the `id` and `links` of a banking transaction.
    #
    # + queries - Filter and paging options
    # + return - A page of banking transactions, or a `netsuite:Error`
    remote isolated function listBankingTransactions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bankingTransaction", queries);
    }

    # Gets a bank reconciliation suggestion.
    #
    # + id - Internal ID of the bank reconciliation suggestion, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bank reconciliation suggestion, or a `netsuite:Error`
    remote isolated function getBankRecSuggestion(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BankRecSuggestion|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bankRecSuggestion", id, queries);
        netsuite:BankRecSuggestion|error value = result.cloneWithType();
        return value is error ? conversionError("bank reconciliation suggestion", value) : value;
    }

    # Lists bank reconciliation suggestions. Each item carries the `id` and `links` of a bank reconciliation suggestion.
    #
    # + queries - Filter and paging options
    # + return - A page of bank reconciliation suggestions, or a `netsuite:Error`
    remote isolated function listBankRecSuggestions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bankRecSuggestion", queries);
    }

    # Gets a transaction match.
    #
    # + id - Internal ID of the transaction match, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The transaction match, or a `netsuite:Error`
    remote isolated function getTransactionMatch(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TransactionMatch|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("transactionMatch", id, queries);
        netsuite:TransactionMatch|error value = result.cloneWithType();
        return value is error ? conversionError("transaction match", value) : value;
    }

    # Lists transaction matches. Each item carries the `id` and `links` of a transaction match.
    #
    # + queries - Filter and paging options
    # + return - A page of transaction matches, or a `netsuite:Error`
    remote isolated function listTransactionMatches(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("transactionMatch", queries);
    }

    # Creates a transaction match.
    #
    # + payload - Fields of the transaction match
    # + options - Options of the request
    # + return - The ID and URL of the new transaction match, or a `netsuite:Error`
    remote isolated function createTransactionMatch(netsuite:TransactionMatch payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("transactionMatch", payload, options);
    }

    # Creates the transaction match with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the transaction match, with or without the `eid:` prefix
    # + payload - Fields of the transaction match
    # + options - Options of the request
    # + return - The ID and URL of the transaction match if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTransactionMatch(string externalId, netsuite:TransactionMatch payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("transactionMatch", externalId, payload, options);
    }

    # Gets a budget category.
    #
    # + id - Internal ID of the budget category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The budget category, or a `netsuite:Error`
    remote isolated function getBudgetCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BudgetCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("budgetCategory", id, queries);
        netsuite:BudgetCategory|error value = result.cloneWithType();
        return value is error ? conversionError("budget category", value) : value;
    }

    # Lists budget categories. Each item carries the `id` and `links` of a budget category.
    #
    # + queries - Filter and paging options
    # + return - A page of budget categories, or a `netsuite:Error`
    remote isolated function listBudgetCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("budgetCategory", queries);
    }

    # Creates a budget category.
    #
    # + payload - Fields of the budget category
    # + options - Options of the request
    # + return - The ID and URL of the new budget category, or a `netsuite:Error`
    remote isolated function createBudgetCategory(netsuite:BudgetCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("budgetCategory", payload, options);
    }

    # Updates the given fields of a budget category.
    #
    # + id - Internal ID of the budget category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBudgetCategory(string id, netsuite:BudgetCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("budgetCategory", id, payload, options);
    }

    # Creates the budget category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the budget category, with or without the `eid:` prefix
    # + payload - Fields of the budget category
    # + options - Options of the request
    # + return - The ID and URL of the budget category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBudgetCategory(string externalId, netsuite:BudgetCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("budgetCategory", externalId, payload, options);
    }

    # Deletes a budget category.
    #
    # + id - Internal ID of the budget category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBudgetCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("budgetCategory", id);
    }

    # Gets a budget exchange rate.
    #
    # + id - Internal ID of the budget exchange rate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The budget exchange rate, or a `netsuite:Error`
    remote isolated function getBudgetExchangeRate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BudgetExchangeRate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("budgetExchangeRate", id, queries);
        netsuite:BudgetExchangeRate|error value = result.cloneWithType();
        return value is error ? conversionError("budget exchange rate", value) : value;
    }

    # Lists budget exchange rates. Each item carries the `id` and `links` of a budget exchange rate.
    #
    # + queries - Filter and paging options
    # + return - A page of budget exchange rates, or a `netsuite:Error`
    remote isolated function listBudgetExchangeRates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("budgetExchangeRate", queries);
    }

    # Updates the given fields of a budget exchange rate.
    #
    # + id - Internal ID of the budget exchange rate, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBudgetExchangeRate(string id, netsuite:BudgetExchangeRate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("budgetExchangeRate", id, payload, options);
    }

    # Creates the budget exchange rate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the budget exchange rate, with or without the `eid:` prefix
    # + payload - Fields of the budget exchange rate
    # + options - Options of the request
    # + return - The ID and URL of the budget exchange rate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBudgetExchangeRate(string externalId, netsuite:BudgetExchangeRate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("budgetExchangeRate", externalId, payload, options);
    }

    # Gets a budget import.
    #
    # + id - Internal ID of the budget import, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The budget import, or a `netsuite:Error`
    remote isolated function getBudgetimport(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Budgetimport|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("budgetimport", id, queries);
        netsuite:Budgetimport|error value = result.cloneWithType();
        return value is error ? conversionError("budget import", value) : value;
    }

    # Lists budget imports. Each item carries the `id` and `links` of a budget import.
    #
    # + queries - Filter and paging options
    # + return - A page of budget imports, or a `netsuite:Error`
    remote isolated function listBudgetimports(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("budgetimport", queries);
    }

    # Creates a budget import.
    #
    # + payload - Fields of the budget import
    # + options - Options of the request
    # + return - The ID and URL of the new budget import, or a `netsuite:Error`
    remote isolated function createBudgetimport(netsuite:Budgetimport payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("budgetimport", payload, options);
    }

    # Updates the given fields of a budget import.
    #
    # + id - Internal ID of the budget import, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBudgetimport(string id, netsuite:Budgetimport payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("budgetimport", id, payload, options);
    }

    # Creates the budget import with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the budget import, with or without the `eid:` prefix
    # + payload - Fields of the budget import
    # + options - Options of the request
    # + return - The ID and URL of the budget import if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBudgetimport(string externalId, netsuite:Budgetimport payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("budgetimport", externalId, payload, options);
    }

    # Deletes a budget import.
    #
    # + id - Internal ID of the budget import, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBudgetimport(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("budgetimport", id);
    }

    # Gets a consolidated exchange rate.
    #
    # + id - Internal ID of the consolidated exchange rate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The consolidated exchange rate, or a `netsuite:Error`
    remote isolated function getConsolidatedExchangeRate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ConsolidatedExchangeRate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("consolidatedExchangeRate", id, queries);
        netsuite:ConsolidatedExchangeRate|error value = result.cloneWithType();
        return value is error ? conversionError("consolidated exchange rate", value) : value;
    }

    # Lists consolidated exchange rates. Each item carries the `id` and `links` of a consolidated exchange rate.
    #
    # + queries - Filter and paging options
    # + return - A page of consolidated exchange rates, or a `netsuite:Error`
    remote isolated function listConsolidatedExchangeRates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("consolidatedExchangeRate", queries);
    }

    # Updates the given fields of a consolidated exchange rate.
    #
    # + id - Internal ID of the consolidated exchange rate, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateConsolidatedExchangeRate(string id, netsuite:ConsolidatedExchangeRate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("consolidatedExchangeRate", id, payload, options);
    }

    # Creates the consolidated exchange rate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the consolidated exchange rate, with or without the `eid:` prefix
    # + payload - Fields of the consolidated exchange rate
    # + options - Options of the request
    # + return - The ID and URL of the consolidated exchange rate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertConsolidatedExchangeRate(string externalId, netsuite:ConsolidatedExchangeRate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("consolidatedExchangeRate", externalId, payload, options);
    }

    # Gets a currency.
    #
    # + id - Internal ID of the currency, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The currency, or a `netsuite:Error`
    remote isolated function getCurrency(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Currency|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("currency", id, queries);
        netsuite:Currency|error value = result.cloneWithType();
        return value is error ? conversionError("currency", value) : value;
    }

    # Lists currencies. Each item carries the `id` and `links` of a currency.
    #
    # + queries - Filter and paging options
    # + return - A page of currencies, or a `netsuite:Error`
    remote isolated function listCurrencies(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("currency", queries);
    }

    # Creates a currency.
    #
    # + payload - Fields of the currency
    # + options - Options of the request
    # + return - The ID and URL of the new currency, or a `netsuite:Error`
    remote isolated function createCurrency(netsuite:Currency payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("currency", payload, options);
    }

    # Updates the given fields of a currency.
    #
    # + id - Internal ID of the currency, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCurrency(string id, netsuite:Currency payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("currency", id, payload, options);
    }

    # Creates the currency with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the currency, with or without the `eid:` prefix
    # + payload - Fields of the currency
    # + options - Options of the request
    # + return - The ID and URL of the currency if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCurrency(string externalId, netsuite:Currency payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("currency", externalId, payload, options);
    }

    # Deletes a currency.
    #
    # + id - Internal ID of the currency, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCurrency(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("currency", id);
    }

    # Gets a currency rate.
    #
    # + id - Internal ID of the currency rate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The currency rate, or a `netsuite:Error`
    remote isolated function getCurrencyRate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CurrencyRate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("currencyRate", id, queries);
        netsuite:CurrencyRate|error value = result.cloneWithType();
        return value is error ? conversionError("currency rate", value) : value;
    }

    # Lists currency rates. Each item carries the `id` and `links` of a currency rate.
    #
    # + queries - Filter and paging options
    # + return - A page of currency rates, or a `netsuite:Error`
    remote isolated function listCurrencyRates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("currencyRate", queries);
    }

    # Creates a currency rate.
    #
    # + payload - Fields of the currency rate
    # + options - Options of the request
    # + return - The ID and URL of the new currency rate, or a `netsuite:Error`
    remote isolated function createCurrencyRate(netsuite:CurrencyRate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("currencyRate", payload, options);
    }

    # Creates the currency rate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the currency rate, with or without the `eid:` prefix
    # + payload - Fields of the currency rate
    # + options - Options of the request
    # + return - The ID and URL of the currency rate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCurrencyRate(string externalId, netsuite:CurrencyRate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("currencyRate", externalId, payload, options);
    }

    # Gets a check.
    #
    # + id - Internal ID of the check, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The check, or a `netsuite:Error`
    remote isolated function getCheck(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Check|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("check", id, queries);
        netsuite:Check|error value = result.cloneWithType();
        return value is error ? conversionError("check", value) : value;
    }

    # Lists checks. Each item carries the `id` and `links` of a check.
    #
    # + queries - Filter and paging options
    # + return - A page of checks, or a `netsuite:Error`
    remote isolated function listChecks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("check", queries);
    }

    # Creates a check.
    #
    # + payload - Fields of the check
    # + options - Options of the request
    # + return - The ID and URL of the new check, or a `netsuite:Error`
    remote isolated function createCheck(netsuite:Check payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("check", payload, options);
    }

    # Updates the given fields of a check.
    #
    # + id - Internal ID of the check, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCheck(string id, netsuite:Check payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("check", id, payload, options);
    }

    # Creates the check with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the check, with or without the `eid:` prefix
    # + payload - Fields of the check
    # + options - Options of the request
    # + return - The ID and URL of the check if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCheck(string externalId, netsuite:Check payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("check", externalId, payload, options);
    }

    # Deletes a check.
    #
    # + id - Internal ID of the check, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCheck(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("check", id);
    }

    # Gets a credit card charge.
    #
    # + id - Internal ID of the credit card charge, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The credit card charge, or a `netsuite:Error`
    remote isolated function getCreditCardCharge(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CreditCardCharge|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("creditCardCharge", id, queries);
        netsuite:CreditCardCharge|error value = result.cloneWithType();
        return value is error ? conversionError("credit card charge", value) : value;
    }

    # Lists credit card charges. Each item carries the `id` and `links` of a credit card charge.
    #
    # + queries - Filter and paging options
    # + return - A page of credit card charges, or a `netsuite:Error`
    remote isolated function listCreditCardCharges(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("creditCardCharge", queries);
    }

    # Creates a credit card charge.
    #
    # + payload - Fields of the credit card charge
    # + options - Options of the request
    # + return - The ID and URL of the new credit card charge, or a `netsuite:Error`
    remote isolated function createCreditCardCharge(netsuite:CreditCardCharge payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("creditCardCharge", payload, options);
    }

    # Updates the given fields of a credit card charge.
    #
    # + id - Internal ID of the credit card charge, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCreditCardCharge(string id, netsuite:CreditCardCharge payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("creditCardCharge", id, payload, options);
    }

    # Creates the credit card charge with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the credit card charge, with or without the `eid:` prefix
    # + payload - Fields of the credit card charge
    # + options - Options of the request
    # + return - The ID and URL of the credit card charge if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCreditCardCharge(string externalId, netsuite:CreditCardCharge payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("creditCardCharge", externalId, payload, options);
    }

    # Deletes a credit card charge.
    #
    # + id - Internal ID of the credit card charge, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCreditCardCharge(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("creditCardCharge", id);
    }

    # Gets a credit card refund.
    #
    # + id - Internal ID of the credit card refund, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The credit card refund, or a `netsuite:Error`
    remote isolated function getCreditCardRefund(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CreditCardRefund|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("creditCardRefund", id, queries);
        netsuite:CreditCardRefund|error value = result.cloneWithType();
        return value is error ? conversionError("credit card refund", value) : value;
    }

    # Lists credit card refunds. Each item carries the `id` and `links` of a credit card refund.
    #
    # + queries - Filter and paging options
    # + return - A page of credit card refunds, or a `netsuite:Error`
    remote isolated function listCreditCardRefunds(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("creditCardRefund", queries);
    }

    # Creates a credit card refund.
    #
    # + payload - Fields of the credit card refund
    # + options - Options of the request
    # + return - The ID and URL of the new credit card refund, or a `netsuite:Error`
    remote isolated function createCreditCardRefund(netsuite:CreditCardRefund payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("creditCardRefund", payload, options);
    }

    # Updates the given fields of a credit card refund.
    #
    # + id - Internal ID of the credit card refund, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCreditCardRefund(string id, netsuite:CreditCardRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("creditCardRefund", id, payload, options);
    }

    # Creates the credit card refund with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the credit card refund, with or without the `eid:` prefix
    # + payload - Fields of the credit card refund
    # + options - Options of the request
    # + return - The ID and URL of the credit card refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCreditCardRefund(string externalId, netsuite:CreditCardRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("creditCardRefund", externalId, payload, options);
    }

    # Deletes a credit card refund.
    #
    # + id - Internal ID of the credit card refund, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCreditCardRefund(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("creditCardRefund", id);
    }

    # Gets a deposit.
    #
    # + id - Internal ID of the deposit, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The deposit, or a `netsuite:Error`
    remote isolated function getDeposit(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Deposit|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("deposit", id, queries);
        netsuite:Deposit|error value = result.cloneWithType();
        return value is error ? conversionError("deposit", value) : value;
    }

    # Lists deposits. Each item carries the `id` and `links` of a deposit.
    #
    # + queries - Filter and paging options
    # + return - A page of deposits, or a `netsuite:Error`
    remote isolated function listDeposits(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("deposit", queries);
    }

    # Creates a deposit.
    #
    # + payload - Fields of the deposit
    # + options - Options of the request
    # + return - The ID and URL of the new deposit, or a `netsuite:Error`
    remote isolated function createDeposit(netsuite:Deposit payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("deposit", payload, options);
    }

    # Updates the given fields of a deposit.
    #
    # + id - Internal ID of the deposit, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDeposit(string id, netsuite:Deposit payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("deposit", id, payload, options);
    }

    # Creates the deposit with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the deposit, with or without the `eid:` prefix
    # + payload - Fields of the deposit
    # + options - Options of the request
    # + return - The ID and URL of the deposit if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDeposit(string externalId, netsuite:Deposit payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("deposit", externalId, payload, options);
    }

    # Deletes a deposit.
    #
    # + id - Internal ID of the deposit, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDeposit(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("deposit", id);
    }

    # Gets an expense category.
    #
    # + id - Internal ID of the expense category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The expense category, or a `netsuite:Error`
    remote isolated function getExpenseCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ExpenseCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("expenseCategory", id, queries);
        netsuite:ExpenseCategory|error value = result.cloneWithType();
        return value is error ? conversionError("expense category", value) : value;
    }

    # Lists expense categories. Each item carries the `id` and `links` of an expense category.
    #
    # + queries - Filter and paging options
    # + return - A page of expense categories, or a `netsuite:Error`
    remote isolated function listExpenseCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("expenseCategory", queries);
    }

    # Creates an expense category.
    #
    # + payload - Fields of the expense category
    # + options - Options of the request
    # + return - The ID and URL of the new expense category, or a `netsuite:Error`
    remote isolated function createExpenseCategory(netsuite:ExpenseCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("expenseCategory", payload, options);
    }

    # Updates the given fields of an expense category.
    #
    # + id - Internal ID of the expense category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateExpenseCategory(string id, netsuite:ExpenseCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("expenseCategory", id, payload, options);
    }

    # Creates the expense category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the expense category, with or without the `eid:` prefix
    # + payload - Fields of the expense category
    # + options - Options of the request
    # + return - The ID and URL of the expense category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertExpenseCategory(string externalId, netsuite:ExpenseCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("expenseCategory", externalId, payload, options);
    }

    # Deletes an expense category.
    #
    # + id - Internal ID of the expense category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteExpenseCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("expenseCategory", id);
    }

    # Gets a fair value formula.
    #
    # + id - Internal ID of the fair value formula, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The fair value formula, or a `netsuite:Error`
    remote isolated function getFairValueFormula(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:FairValueFormula|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("fairValueFormula", id, queries);
        netsuite:FairValueFormula|error value = result.cloneWithType();
        return value is error ? conversionError("fair value formula", value) : value;
    }

    # Lists fair value formulas. Each item carries the `id` and `links` of a fair value formula.
    #
    # + queries - Filter and paging options
    # + return - A page of fair value formulas, or a `netsuite:Error`
    remote isolated function listFairValueFormulas(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("fairValueFormula", queries);
    }

    # Creates a fair value formula.
    #
    # + payload - Fields of the fair value formula
    # + options - Options of the request
    # + return - The ID and URL of the new fair value formula, or a `netsuite:Error`
    remote isolated function createFairValueFormula(netsuite:FairValueFormula payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("fairValueFormula", payload, options);
    }

    # Updates the given fields of a fair value formula.
    #
    # + id - Internal ID of the fair value formula, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateFairValueFormula(string id, netsuite:FairValueFormula payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("fairValueFormula", id, payload, options);
    }

    # Creates the fair value formula with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the fair value formula, with or without the `eid:` prefix
    # + payload - Fields of the fair value formula
    # + options - Options of the request
    # + return - The ID and URL of the fair value formula if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertFairValueFormula(string externalId, netsuite:FairValueFormula payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("fairValueFormula", externalId, payload, options);
    }

    # Deletes a fair value formula.
    #
    # + id - Internal ID of the fair value formula, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteFairValueFormula(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("fairValueFormula", id);
    }

    # Gets a fair value price.
    #
    # + id - Internal ID of the fair value price, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The fair value price, or a `netsuite:Error`
    remote isolated function getFairValuePrice(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:FairValuePrice|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("fairValuePrice", id, queries);
        netsuite:FairValuePrice|error value = result.cloneWithType();
        return value is error ? conversionError("fair value price", value) : value;
    }

    # Lists fair value prices. Each item carries the `id` and `links` of a fair value price.
    #
    # + queries - Filter and paging options
    # + return - A page of fair value prices, or a `netsuite:Error`
    remote isolated function listFairValuePrices(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("fairValuePrice", queries);
    }

    # Creates a fair value price.
    #
    # + payload - Fields of the fair value price
    # + options - Options of the request
    # + return - The ID and URL of the new fair value price, or a `netsuite:Error`
    remote isolated function createFairValuePrice(netsuite:FairValuePrice payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("fairValuePrice", payload, options);
    }

    # Updates the given fields of a fair value price.
    #
    # + id - Internal ID of the fair value price, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateFairValuePrice(string id, netsuite:FairValuePrice payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("fairValuePrice", id, payload, options);
    }

    # Creates the fair value price with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the fair value price, with or without the `eid:` prefix
    # + payload - Fields of the fair value price
    # + options - Options of the request
    # + return - The ID and URL of the fair value price if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertFairValuePrice(string externalId, netsuite:FairValuePrice payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("fairValuePrice", externalId, payload, options);
    }

    # Deletes a fair value price.
    #
    # + id - Internal ID of the fair value price, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteFairValuePrice(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("fairValuePrice", id);
    }

    # Gets a GL numbering sequence.
    #
    # + id - Internal ID of the GL numbering sequence, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The GL numbering sequence, or a `netsuite:Error`
    remote isolated function getGLNumberingSequence(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:GLNumberingSequence|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("gLNumberingSequence", id, queries);
        netsuite:GLNumberingSequence|error value = result.cloneWithType();
        return value is error ? conversionError("GL numbering sequence", value) : value;
    }

    # Lists GL numbering sequences. Each item carries the `id` and `links` of a GL numbering sequence.
    #
    # + queries - Filter and paging options
    # + return - A page of GL numbering sequences, or a `netsuite:Error`
    remote isolated function listGLNumberingSequences(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("gLNumberingSequence", queries);
    }

    # Creates a GL numbering sequence.
    #
    # + payload - Fields of the GL numbering sequence
    # + options - Options of the request
    # + return - The ID and URL of the new GL numbering sequence, or a `netsuite:Error`
    remote isolated function createGLNumberingSequence(netsuite:GLNumberingSequence payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("gLNumberingSequence", payload, options);
    }

    # Updates the given fields of a GL numbering sequence.
    #
    # + id - Internal ID of the GL numbering sequence, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGLNumberingSequence(string id, netsuite:GLNumberingSequence payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("gLNumberingSequence", id, payload, options);
    }

    # Creates the GL numbering sequence with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the GL numbering sequence, with or without the `eid:` prefix
    # + payload - Fields of the GL numbering sequence
    # + options - Options of the request
    # + return - The ID and URL of the GL numbering sequence if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGLNumberingSequence(string externalId, netsuite:GLNumberingSequence payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("gLNumberingSequence", externalId, payload, options);
    }

    # Gets a global account mapping.
    #
    # + id - Internal ID of the global account mapping, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The global account mapping, or a `netsuite:Error`
    remote isolated function getGlobalAccountMapping(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:GlobalAccountMapping|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("globalAccountMapping", id, queries);
        netsuite:GlobalAccountMapping|error value = result.cloneWithType();
        return value is error ? conversionError("global account mapping", value) : value;
    }

    # Lists global account mappings. Each item carries the `id` and `links` of a global account mapping.
    #
    # + queries - Filter and paging options
    # + return - A page of global account mappings, or a `netsuite:Error`
    remote isolated function listGlobalAccountMappings(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("globalAccountMapping", queries);
    }

    # Creates a global account mapping.
    #
    # + payload - Fields of the global account mapping
    # + options - Options of the request
    # + return - The ID and URL of the new global account mapping, or a `netsuite:Error`
    remote isolated function createGlobalAccountMapping(netsuite:GlobalAccountMapping payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("globalAccountMapping", payload, options);
    }

    # Updates the given fields of a global account mapping.
    #
    # + id - Internal ID of the global account mapping, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGlobalAccountMapping(string id, netsuite:GlobalAccountMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("globalAccountMapping", id, payload, options);
    }

    # Creates the global account mapping with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the global account mapping, with or without the `eid:` prefix
    # + payload - Fields of the global account mapping
    # + options - Options of the request
    # + return - The ID and URL of the global account mapping if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGlobalAccountMapping(string externalId, netsuite:GlobalAccountMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("globalAccountMapping", externalId, payload, options);
    }

    # Deletes a global account mapping.
    #
    # + id - Internal ID of the global account mapping, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteGlobalAccountMapping(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("globalAccountMapping", id);
    }

    # Gets an item account mapping.
    #
    # + id - Internal ID of the item account mapping, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item account mapping, or a `netsuite:Error`
    remote isolated function getItemAccountMapping(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemAccountMapping|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemAccountMapping", id, queries);
        netsuite:ItemAccountMapping|error value = result.cloneWithType();
        return value is error ? conversionError("item account mapping", value) : value;
    }

    # Lists item account mappings. Each item carries the `id` and `links` of an item account mapping.
    #
    # + queries - Filter and paging options
    # + return - A page of item account mappings, or a `netsuite:Error`
    remote isolated function listItemAccountMappings(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemAccountMapping", queries);
    }

    # Creates an item account mapping.
    #
    # + payload - Fields of the item account mapping
    # + options - Options of the request
    # + return - The ID and URL of the new item account mapping, or a `netsuite:Error`
    remote isolated function createItemAccountMapping(netsuite:ItemAccountMapping payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemAccountMapping", payload, options);
    }

    # Updates the given fields of an item account mapping.
    #
    # + id - Internal ID of the item account mapping, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemAccountMapping(string id, netsuite:ItemAccountMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemAccountMapping", id, payload, options);
    }

    # Creates the item account mapping with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item account mapping, with or without the `eid:` prefix
    # + payload - Fields of the item account mapping
    # + options - Options of the request
    # + return - The ID and URL of the item account mapping if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemAccountMapping(string externalId, netsuite:ItemAccountMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemAccountMapping", externalId, payload, options);
    }

    # Deletes an item account mapping.
    #
    # + id - Internal ID of the item account mapping, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemAccountMapping(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemAccountMapping", id);
    }

    # Gets a nexus.
    #
    # + id - Internal ID of the nexus, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The nexus, or a `netsuite:Error`
    remote isolated function getNexus(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Nexus|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("nexus", id, queries);
        netsuite:Nexus|error value = result.cloneWithType();
        return value is error ? conversionError("nexus", value) : value;
    }

    # Lists nexuses. Each item carries the `id` and `links` of a nexus.
    #
    # + queries - Filter and paging options
    # + return - A page of nexuses, or a `netsuite:Error`
    remote isolated function listNexuses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("nexus", queries);
    }

    # Creates a nexus.
    #
    # + payload - Fields of the nexus
    # + options - Options of the request
    # + return - The ID and URL of the new nexus, or a `netsuite:Error`
    remote isolated function createNexus(netsuite:Nexus payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("nexus", payload, options);
    }

    # Updates the given fields of a nexus.
    #
    # + id - Internal ID of the nexus, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateNexus(string id, netsuite:Nexus payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("nexus", id, payload, options);
    }

    # Creates the nexus with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the nexus, with or without the `eid:` prefix
    # + payload - Fields of the nexus
    # + options - Options of the request
    # + return - The ID and URL of the nexus if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertNexus(string externalId, netsuite:Nexus payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("nexus", externalId, payload, options);
    }

    # Deletes a nexus.
    #
    # + id - Internal ID of the nexus, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteNexus(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("nexus", id);
    }

    # Gets a sales tax item.
    #
    # + id - Internal ID of the sales tax item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales tax item, or a `netsuite:Error`
    remote isolated function getSalesTaxItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesTaxItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesTaxItem", id, queries);
        netsuite:SalesTaxItem|error value = result.cloneWithType();
        return value is error ? conversionError("sales tax item", value) : value;
    }

    # Lists sales tax items. Each item carries the `id` and `links` of a sales tax item.
    #
    # + queries - Filter and paging options
    # + return - A page of sales tax items, or a `netsuite:Error`
    remote isolated function listSalesTaxItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("salesTaxItem", queries);
    }

    # Creates a sales tax item.
    #
    # + payload - Fields of the sales tax item
    # + options - Options of the request
    # + return - The ID and URL of the new sales tax item, or a `netsuite:Error`
    remote isolated function createSalesTaxItem(netsuite:SalesTaxItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesTaxItem", payload, options);
    }

    # Updates the given fields of a sales tax item.
    #
    # + id - Internal ID of the sales tax item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesTaxItem(string id, netsuite:SalesTaxItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesTaxItem", id, payload, options);
    }

    # Creates the sales tax item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales tax item, with or without the `eid:` prefix
    # + payload - Fields of the sales tax item
    # + options - Options of the request
    # + return - The ID and URL of the sales tax item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesTaxItem(string externalId, netsuite:SalesTaxItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesTaxItem", externalId, payload, options);
    }

    # Deletes a sales tax item.
    #
    # + id - Internal ID of the sales tax item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesTaxItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesTaxItem", id);
    }

    # Gets a tax account.
    #
    # + id - Internal ID of the tax account, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax account, or a `netsuite:Error`
    remote isolated function getTaxAcct(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxAcct|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxAcct", id, queries);
        netsuite:TaxAcct|error value = result.cloneWithType();
        return value is error ? conversionError("tax account", value) : value;
    }

    # Lists tax accounts. Each item carries the `id` and `links` of a tax account.
    #
    # + queries - Filter and paging options
    # + return - A page of tax accounts, or a `netsuite:Error`
    remote isolated function listTaxAccts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxAcct", queries);
    }

    # Creates a tax account.
    #
    # + payload - Fields of the tax account
    # + options - Options of the request
    # + return - The ID and URL of the new tax account, or a `netsuite:Error`
    remote isolated function createTaxAcct(netsuite:TaxAcct payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("taxAcct", payload, options);
    }

    # Updates the given fields of a tax account.
    #
    # + id - Internal ID of the tax account, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTaxAcct(string id, netsuite:TaxAcct payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("taxAcct", id, payload, options);
    }

    # Creates the tax account with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the tax account, with or without the `eid:` prefix
    # + payload - Fields of the tax account
    # + options - Options of the request
    # + return - The ID and URL of the tax account if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTaxAcct(string externalId, netsuite:TaxAcct payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("taxAcct", externalId, payload, options);
    }

    # Deletes a tax account.
    #
    # + id - Internal ID of the tax account, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTaxAcct(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("taxAcct", id);
    }

    # Gets a tax group.
    #
    # + id - Internal ID of the tax group, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax group, or a `netsuite:Error`
    remote isolated function getTaxGroup(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxGroup|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxGroup", id, queries);
        netsuite:TaxGroup|error value = result.cloneWithType();
        return value is error ? conversionError("tax group", value) : value;
    }

    # Lists tax groups. Each item carries the `id` and `links` of a tax group.
    #
    # + queries - Filter and paging options
    # + return - A page of tax groups, or a `netsuite:Error`
    remote isolated function listTaxGroups(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxGroup", queries);
    }

    # Creates a tax group.
    #
    # + payload - Fields of the tax group
    # + options - Options of the request
    # + return - The ID and URL of the new tax group, or a `netsuite:Error`
    remote isolated function createTaxGroup(netsuite:TaxGroup payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("taxGroup", payload, options);
    }

    # Updates the given fields of a tax group.
    #
    # + id - Internal ID of the tax group, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTaxGroup(string id, netsuite:TaxGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("taxGroup", id, payload, options);
    }

    # Creates the tax group with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the tax group, with or without the `eid:` prefix
    # + payload - Fields of the tax group
    # + options - Options of the request
    # + return - The ID and URL of the tax group if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTaxGroup(string externalId, netsuite:TaxGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("taxGroup", externalId, payload, options);
    }

    # Deletes a tax group.
    #
    # + id - Internal ID of the tax group, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTaxGroup(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("taxGroup", id);
    }

    # Gets a tax liability payment.
    #
    # + id - Internal ID of the tax liability payment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax liability payment, or a `netsuite:Error`
    remote isolated function getTaxLiabilityPayment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxLiabilityPayment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxLiabilityPayment", id, queries);
        netsuite:TaxLiabilityPayment|error value = result.cloneWithType();
        return value is error ? conversionError("tax liability payment", value) : value;
    }

    # Lists tax liability payments. Each item carries the `id` and `links` of a tax liability payment.
    #
    # + queries - Filter and paging options
    # + return - A page of tax liability payments, or a `netsuite:Error`
    remote isolated function listTaxLiabilityPayments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxLiabilityPayment", queries);
    }

    # Creates a tax liability payment.
    #
    # + payload - Fields of the tax liability payment
    # + options - Options of the request
    # + return - The ID and URL of the new tax liability payment, or a `netsuite:Error`
    remote isolated function createTaxLiabilityPayment(netsuite:TaxLiabilityPayment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("taxLiabilityPayment", payload, options);
    }

    # Updates the given fields of a tax liability payment.
    #
    # + id - Internal ID of the tax liability payment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTaxLiabilityPayment(string id, netsuite:TaxLiabilityPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("taxLiabilityPayment", id, payload, options);
    }

    # Creates the tax liability payment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the tax liability payment, with or without the `eid:` prefix
    # + payload - Fields of the tax liability payment
    # + options - Options of the request
    # + return - The ID and URL of the tax liability payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTaxLiabilityPayment(string externalId, netsuite:TaxLiabilityPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("taxLiabilityPayment", externalId, payload, options);
    }

    # Deletes a tax liability payment.
    #
    # + id - Internal ID of the tax liability payment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTaxLiabilityPayment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("taxLiabilityPayment", id);
    }

    # Gets a tax schedule.
    #
    # + id - Internal ID of the tax schedule, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax schedule, or a `netsuite:Error`
    remote isolated function getTaxSchedule(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxSchedule|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxSchedule", id, queries);
        netsuite:TaxSchedule|error value = result.cloneWithType();
        return value is error ? conversionError("tax schedule", value) : value;
    }

    # Lists tax schedules. Each item carries the `id` and `links` of a tax schedule.
    #
    # + queries - Filter and paging options
    # + return - A page of tax schedules, or a `netsuite:Error`
    remote isolated function listTaxSchedules(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxSchedule", queries);
    }

    # Creates a tax schedule.
    #
    # + payload - Fields of the tax schedule
    # + options - Options of the request
    # + return - The ID and URL of the new tax schedule, or a `netsuite:Error`
    remote isolated function createTaxSchedule(netsuite:TaxSchedule payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("taxSchedule", payload, options);
    }

    # Updates the given fields of a tax schedule.
    #
    # + id - Internal ID of the tax schedule, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTaxSchedule(string id, netsuite:TaxSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("taxSchedule", id, payload, options);
    }

    # Creates the tax schedule with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the tax schedule, with or without the `eid:` prefix
    # + payload - Fields of the tax schedule
    # + options - Options of the request
    # + return - The ID and URL of the tax schedule if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTaxSchedule(string externalId, netsuite:TaxSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("taxSchedule", externalId, payload, options);
    }

    # Deletes a tax schedule.
    #
    # + id - Internal ID of the tax schedule, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTaxSchedule(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("taxSchedule", id);
    }

    # Gets a tax type.
    #
    # + id - Internal ID of the tax type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The tax type, or a `netsuite:Error`
    remote isolated function getTaxType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TaxType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("taxType", id, queries);
        netsuite:TaxType|error value = result.cloneWithType();
        return value is error ? conversionError("tax type", value) : value;
    }

    # Lists tax types. Each item carries the `id` and `links` of a tax type.
    #
    # + queries - Filter and paging options
    # + return - A page of tax types, or a `netsuite:Error`
    remote isolated function listTaxTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("taxType", queries);
    }

    # Creates a tax type.
    #
    # + payload - Fields of the tax type
    # + options - Options of the request
    # + return - The ID and URL of the new tax type, or a `netsuite:Error`
    remote isolated function createTaxType(netsuite:TaxType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("taxType", payload, options);
    }

    # Updates the given fields of a tax type.
    #
    # + id - Internal ID of the tax type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTaxType(string id, netsuite:TaxType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("taxType", id, payload, options);
    }

    # Creates the tax type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the tax type, with or without the `eid:` prefix
    # + payload - Fields of the tax type
    # + options - Options of the request
    # + return - The ID and URL of the tax type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTaxType(string externalId, netsuite:TaxType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("taxType", externalId, payload, options);
    }

    # Deletes a tax type.
    #
    # + id - Internal ID of the tax type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTaxType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("taxType", id);
    }

    # Gets a payment term.
    #
    # + id - Internal ID of the payment term, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment term, or a `netsuite:Error`
    remote isolated function getTerm(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Term|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("term", id, queries);
        netsuite:Term|error value = result.cloneWithType();
        return value is error ? conversionError("payment term", value) : value;
    }

    # Lists payment terms. Each item carries the `id` and `links` of a payment term.
    #
    # + queries - Filter and paging options
    # + return - A page of payment terms, or a `netsuite:Error`
    remote isolated function listTerms(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("term", queries);
    }

    # Creates a payment term.
    #
    # + payload - Fields of the payment term
    # + options - Options of the request
    # + return - The ID and URL of the new payment term, or a `netsuite:Error`
    remote isolated function createTerm(netsuite:Term payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("term", payload, options);
    }

    # Updates the given fields of a payment term.
    #
    # + id - Internal ID of the payment term, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTerm(string id, netsuite:Term payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("term", id, payload, options);
    }

    # Creates the payment term with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment term, with or without the `eid:` prefix
    # + payload - Fields of the payment term
    # + options - Options of the request
    # + return - The ID and URL of the payment term if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTerm(string externalId, netsuite:Term payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("term", externalId, payload, options);
    }

    # Deletes a payment term.
    #
    # + id - Internal ID of the payment term, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTerm(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("term", id);
    }

    # Gets a payment method.
    #
    # + id - Internal ID of the payment method, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment method, or a `netsuite:Error`
    remote isolated function getPaymentMethod(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentMethod|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentMethod", id, queries);
        netsuite:PaymentMethod|error value = result.cloneWithType();
        return value is error ? conversionError("payment method", value) : value;
    }

    # Lists payment methods. Each item carries the `id` and `links` of a payment method.
    #
    # + queries - Filter and paging options
    # + return - A page of payment methods, or a `netsuite:Error`
    remote isolated function listPaymentMethods(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentMethod", queries);
    }

    # Creates a payment method.
    #
    # + payload - Fields of the payment method
    # + options - Options of the request
    # + return - The ID and URL of the new payment method, or a `netsuite:Error`
    remote isolated function createPaymentMethod(netsuite:PaymentMethod payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentMethod", payload, options);
    }

    # Updates the given fields of a payment method.
    #
    # + id - Internal ID of the payment method, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentMethod(string id, netsuite:PaymentMethod payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentMethod", id, payload, options);
    }

    # Creates the payment method with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment method, with or without the `eid:` prefix
    # + payload - Fields of the payment method
    # + options - Options of the request
    # + return - The ID and URL of the payment method if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentMethod(string externalId, netsuite:PaymentMethod payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentMethod", externalId, payload, options);
    }

    # Deletes a payment method.
    #
    # + id - Internal ID of the payment method, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentMethod(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentMethod", id);
    }

    # Gets a payment adjustment.
    #
    # + id - Internal ID of the payment adjustment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment adjustment, or a `netsuite:Error`
    remote isolated function getPaymentAdjustment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentAdjustment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentAdjustment", id, queries);
        netsuite:PaymentAdjustment|error value = result.cloneWithType();
        return value is error ? conversionError("payment adjustment", value) : value;
    }

    # Lists payment adjustments. Each item carries the `id` and `links` of a payment adjustment.
    #
    # + queries - Filter and paging options
    # + return - A page of payment adjustments, or a `netsuite:Error`
    remote isolated function listPaymentAdjustments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentAdjustment", queries);
    }

    # Creates a payment adjustment.
    #
    # + payload - Fields of the payment adjustment
    # + options - Options of the request
    # + return - The ID and URL of the new payment adjustment, or a `netsuite:Error`
    remote isolated function createPaymentAdjustment(netsuite:PaymentAdjustment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentAdjustment", payload, options);
    }

    # Updates the given fields of a payment adjustment.
    #
    # + id - Internal ID of the payment adjustment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentAdjustment(string id, netsuite:PaymentAdjustment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentAdjustment", id, payload, options);
    }

    # Creates the payment adjustment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment adjustment, with or without the `eid:` prefix
    # + payload - Fields of the payment adjustment
    # + options - Options of the request
    # + return - The ID and URL of the payment adjustment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentAdjustment(string externalId, netsuite:PaymentAdjustment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentAdjustment", externalId, payload, options);
    }

    # Deletes a payment adjustment.
    #
    # + id - Internal ID of the payment adjustment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentAdjustment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentAdjustment", id);
    }

    # Gets a payment card.
    #
    # + id - Internal ID of the payment card, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment card, or a `netsuite:Error`
    remote isolated function getPaymentCard(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentCard|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentCard", id, queries);
        netsuite:PaymentCard|error value = result.cloneWithType();
        return value is error ? conversionError("payment card", value) : value;
    }

    # Lists payment cards. Each item carries the `id` and `links` of a payment card.
    #
    # + queries - Filter and paging options
    # + return - A page of payment cards, or a `netsuite:Error`
    remote isolated function listPaymentCards(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentCard", queries);
    }

    # Creates a payment card.
    #
    # + payload - Fields of the payment card
    # + options - Options of the request
    # + return - The ID and URL of the new payment card, or a `netsuite:Error`
    remote isolated function createPaymentCard(netsuite:PaymentCard payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentCard", payload, options);
    }

    # Updates the given fields of a payment card.
    #
    # + id - Internal ID of the payment card, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentCard(string id, netsuite:PaymentCard payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentCard", id, payload, options);
    }

    # Creates the payment card with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment card, with or without the `eid:` prefix
    # + payload - Fields of the payment card
    # + options - Options of the request
    # + return - The ID and URL of the payment card if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentCard(string externalId, netsuite:PaymentCard payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentCard", externalId, payload, options);
    }

    # Deletes a payment card.
    #
    # + id - Internal ID of the payment card, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentCard(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentCard", id);
    }

    # Gets a payment card token.
    #
    # + id - Internal ID of the payment card token, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment card token, or a `netsuite:Error`
    remote isolated function getPaymentCardToken(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentCardToken|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentCardToken", id, queries);
        netsuite:PaymentCardToken|error value = result.cloneWithType();
        return value is error ? conversionError("payment card token", value) : value;
    }

    # Lists payment card tokens. Each item carries the `id` and `links` of a payment card token.
    #
    # + queries - Filter and paging options
    # + return - A page of payment card tokens, or a `netsuite:Error`
    remote isolated function listPaymentCardTokens(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentCardToken", queries);
    }

    # Creates a payment card token.
    #
    # + payload - Fields of the payment card token
    # + options - Options of the request
    # + return - The ID and URL of the new payment card token, or a `netsuite:Error`
    remote isolated function createPaymentCardToken(netsuite:PaymentCardToken payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentCardToken", payload, options);
    }

    # Updates the given fields of a payment card token.
    #
    # + id - Internal ID of the payment card token, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentCardToken(string id, netsuite:PaymentCardToken payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentCardToken", id, payload, options);
    }

    # Creates the payment card token with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment card token, with or without the `eid:` prefix
    # + payload - Fields of the payment card token
    # + options - Options of the request
    # + return - The ID and URL of the payment card token if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentCardToken(string externalId, netsuite:PaymentCardToken payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentCardToken", externalId, payload, options);
    }

    # Deletes a payment card token.
    #
    # + id - Internal ID of the payment card token, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentCardToken(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentCardToken", id);
    }

    # Gets a payment token type.
    #
    # + id - Internal ID of the payment token type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment token type, or a `netsuite:Error`
    remote isolated function getPaymentTokenType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentTokenType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentTokenType", id, queries);
        netsuite:PaymentTokenType|error value = result.cloneWithType();
        return value is error ? conversionError("payment token type", value) : value;
    }

    # Lists payment token types. Each item carries the `id` and `links` of a payment token type.
    #
    # + queries - Filter and paging options
    # + return - A page of payment token types, or a `netsuite:Error`
    remote isolated function listPaymentTokenTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentTokenType", queries);
    }

    # Creates a payment token type.
    #
    # + payload - Fields of the payment token type
    # + options - Options of the request
    # + return - The ID and URL of the new payment token type, or a `netsuite:Error`
    remote isolated function createPaymentTokenType(netsuite:PaymentTokenType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentTokenType", payload, options);
    }

    # Updates the given fields of a payment token type.
    #
    # + id - Internal ID of the payment token type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentTokenType(string id, netsuite:PaymentTokenType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentTokenType", id, payload, options);
    }

    # Creates the payment token type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment token type, with or without the `eid:` prefix
    # + payload - Fields of the payment token type
    # + options - Options of the request
    # + return - The ID and URL of the payment token type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentTokenType(string externalId, netsuite:PaymentTokenType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentTokenType", externalId, payload, options);
    }

    # Deletes a payment token type.
    #
    # + id - Internal ID of the payment token type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentTokenType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentTokenType", id);
    }

    # Gets a general token.
    #
    # + id - Internal ID of the general token, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The general token, or a `netsuite:Error`
    remote isolated function getGeneralToken(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:GeneralToken|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("generalToken", id, queries);
        netsuite:GeneralToken|error value = result.cloneWithType();
        return value is error ? conversionError("general token", value) : value;
    }

    # Lists general tokens. Each item carries the `id` and `links` of a general token.
    #
    # + queries - Filter and paging options
    # + return - A page of general tokens, or a `netsuite:Error`
    remote isolated function listGeneralTokens(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("generalToken", queries);
    }

    # Creates a general token.
    #
    # + payload - Fields of the general token
    # + options - Options of the request
    # + return - The ID and URL of the new general token, or a `netsuite:Error`
    remote isolated function createGeneralToken(netsuite:GeneralToken payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("generalToken", payload, options);
    }

    # Updates the given fields of a general token.
    #
    # + id - Internal ID of the general token, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGeneralToken(string id, netsuite:GeneralToken payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("generalToken", id, payload, options);
    }

    # Creates the general token with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the general token, with or without the `eid:` prefix
    # + payload - Fields of the general token
    # + options - Options of the request
    # + return - The ID and URL of the general token if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGeneralToken(string externalId, netsuite:GeneralToken payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("generalToken", externalId, payload, options);
    }

    # Deletes a general token.
    #
    # + id - Internal ID of the general token, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteGeneralToken(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("generalToken", id);
    }

    # Gets an automated clearing house (ACH) record.
    #
    # + id - Internal ID of the automated clearing house (ACH) record, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The automated clearing house (ACH) record, or a `netsuite:Error`
    remote isolated function getAutomatedClearingHouse(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AutomatedClearingHouse|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("automatedClearingHouse", id, queries);
        netsuite:AutomatedClearingHouse|error value = result.cloneWithType();
        return value is error ? conversionError("automated clearing house (ACH) record", value) : value;
    }

    # Lists automated clearing house (ACH) records. Each item carries the `id` and `links` of an automated clearing house (ACH) record.
    #
    # + queries - Filter and paging options
    # + return - A page of automated clearing house (ACH) records, or a `netsuite:Error`
    remote isolated function listAutomatedClearingHouses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("automatedClearingHouse", queries);
    }

    # Creates an automated clearing house (ACH) record.
    #
    # + payload - Fields of the automated clearing house (ACH) record
    # + options - Options of the request
    # + return - The ID and URL of the new automated clearing house (ACH) record, or a `netsuite:Error`
    remote isolated function createAutomatedClearingHouse(netsuite:AutomatedClearingHouse payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("automatedClearingHouse", payload, options);
    }

    # Updates the given fields of an automated clearing house (ACH) record.
    #
    # + id - Internal ID of the automated clearing house (ACH) record, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAutomatedClearingHouse(string id, netsuite:AutomatedClearingHouse payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("automatedClearingHouse", id, payload, options);
    }

    # Creates the automated clearing house (ACH) record with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the automated clearing house (ACH) record, with or without the `eid:` prefix
    # + payload - Fields of the automated clearing house (ACH) record
    # + options - Options of the request
    # + return - The ID and URL of the automated clearing house (ACH) record if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAutomatedClearingHouse(string externalId, netsuite:AutomatedClearingHouse payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("automatedClearingHouse", externalId, payload, options);
    }

    # Deletes an automated clearing house (ACH) record.
    #
    # + id - Internal ID of the automated clearing house (ACH) record, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAutomatedClearingHouse(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("automatedClearingHouse", id);
    }

    # Gets a digital wallet configuration.
    #
    # + id - Internal ID of the digital wallet configuration, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The digital wallet configuration, or a `netsuite:Error`
    remote isolated function getDigitalWalletConfiguration(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:DigitalWalletConfiguration|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("digitalWalletConfiguration", id, queries);
        netsuite:DigitalWalletConfiguration|error value = result.cloneWithType();
        return value is error ? conversionError("digital wallet configuration", value) : value;
    }

    # Lists digital wallet configurations. Each item carries the `id` and `links` of a digital wallet configuration.
    #
    # + queries - Filter and paging options
    # + return - A page of digital wallet configurations, or a `netsuite:Error`
    remote isolated function listDigitalWalletConfigurations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("digitalWalletConfiguration", queries);
    }

    # Creates a digital wallet configuration.
    #
    # + payload - Fields of the digital wallet configuration
    # + options - Options of the request
    # + return - The ID and URL of the new digital wallet configuration, or a `netsuite:Error`
    remote isolated function createDigitalWalletConfiguration(netsuite:DigitalWalletConfiguration payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("digitalWalletConfiguration", payload, options);
    }

    # Updates the given fields of a digital wallet configuration.
    #
    # + id - Internal ID of the digital wallet configuration, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDigitalWalletConfiguration(string id, netsuite:DigitalWalletConfiguration payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("digitalWalletConfiguration", id, payload, options);
    }

    # Creates the digital wallet configuration with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the digital wallet configuration, with or without the `eid:` prefix
    # + payload - Fields of the digital wallet configuration
    # + options - Options of the request
    # + return - The ID and URL of the digital wallet configuration if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDigitalWalletConfiguration(string externalId, netsuite:DigitalWalletConfiguration payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("digitalWalletConfiguration", externalId, payload, options);
    }

    # Deletes a digital wallet configuration.
    #
    # + id - Internal ID of the digital wallet configuration, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDigitalWalletConfiguration(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("digitalWalletConfiguration", id);
    }

    # Gets a revenue recognition field mapping.
    #
    # + id - Internal ID of the revenue recognition field mapping, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The revenue recognition field mapping, or a `netsuite:Error`
    remote isolated function getRevRecFieldMapping(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:RevRecFieldMapping|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("revRecFieldMapping", id, queries);
        netsuite:RevRecFieldMapping|error value = result.cloneWithType();
        return value is error ? conversionError("revenue recognition field mapping", value) : value;
    }

    # Lists revenue recognition field mappings. Each item carries the `id` and `links` of a revenue recognition field mapping.
    #
    # + queries - Filter and paging options
    # + return - A page of revenue recognition field mappings, or a `netsuite:Error`
    remote isolated function listRevRecFieldMappings(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("revRecFieldMapping", queries);
    }

    # Creates a revenue recognition field mapping.
    #
    # + payload - Fields of the revenue recognition field mapping
    # + options - Options of the request
    # + return - The ID and URL of the new revenue recognition field mapping, or a `netsuite:Error`
    remote isolated function createRevRecFieldMapping(netsuite:RevRecFieldMapping payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("revRecFieldMapping", payload, options);
    }

    # Updates the given fields of a revenue recognition field mapping.
    #
    # + id - Internal ID of the revenue recognition field mapping, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateRevRecFieldMapping(string id, netsuite:RevRecFieldMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("revRecFieldMapping", id, payload, options);
    }

    # Creates the revenue recognition field mapping with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the revenue recognition field mapping, with or without the `eid:` prefix
    # + payload - Fields of the revenue recognition field mapping
    # + options - Options of the request
    # + return - The ID and URL of the revenue recognition field mapping if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertRevRecFieldMapping(string externalId, netsuite:RevRecFieldMapping payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("revRecFieldMapping", externalId, payload, options);
    }

    # Deletes a revenue recognition field mapping.
    #
    # + id - Internal ID of the revenue recognition field mapping, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteRevRecFieldMapping(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("revRecFieldMapping", id);
    }

    # Gets a revenue recognition schedule.
    #
    # + id - Internal ID of the revenue recognition schedule, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The revenue recognition schedule, or a `netsuite:Error`
    remote isolated function getRevRecSchedule(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:RevRecSchedule|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("revRecSchedule", id, queries);
        netsuite:RevRecSchedule|error value = result.cloneWithType();
        return value is error ? conversionError("revenue recognition schedule", value) : value;
    }

    # Lists revenue recognition schedules. Each item carries the `id` and `links` of a revenue recognition schedule.
    #
    # + queries - Filter and paging options
    # + return - A page of revenue recognition schedules, or a `netsuite:Error`
    remote isolated function listRevRecSchedules(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("revRecSchedule", queries);
    }

    # Creates a revenue recognition schedule.
    #
    # + payload - Fields of the revenue recognition schedule
    # + options - Options of the request
    # + return - The ID and URL of the new revenue recognition schedule, or a `netsuite:Error`
    remote isolated function createRevRecSchedule(netsuite:RevRecSchedule payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("revRecSchedule", payload, options);
    }

    # Updates the given fields of a revenue recognition schedule.
    #
    # + id - Internal ID of the revenue recognition schedule, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateRevRecSchedule(string id, netsuite:RevRecSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("revRecSchedule", id, payload, options);
    }

    # Creates the revenue recognition schedule with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the revenue recognition schedule, with or without the `eid:` prefix
    # + payload - Fields of the revenue recognition schedule
    # + options - Options of the request
    # + return - The ID and URL of the revenue recognition schedule if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertRevRecSchedule(string externalId, netsuite:RevRecSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("revRecSchedule", externalId, payload, options);
    }

    # Gets a revenue recognition template.
    #
    # + id - Internal ID of the revenue recognition template, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The revenue recognition template, or a `netsuite:Error`
    remote isolated function getRevRecTemplate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:RevRecTemplate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("revRecTemplate", id, queries);
        netsuite:RevRecTemplate|error value = result.cloneWithType();
        return value is error ? conversionError("revenue recognition template", value) : value;
    }

    # Lists revenue recognition templates. Each item carries the `id` and `links` of a revenue recognition template.
    #
    # + queries - Filter and paging options
    # + return - A page of revenue recognition templates, or a `netsuite:Error`
    remote isolated function listRevRecTemplates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("revRecTemplate", queries);
    }

    # Creates a revenue recognition template.
    #
    # + payload - Fields of the revenue recognition template
    # + options - Options of the request
    # + return - The ID and URL of the new revenue recognition template, or a `netsuite:Error`
    remote isolated function createRevRecTemplate(netsuite:RevRecTemplate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("revRecTemplate", payload, options);
    }

    # Updates the given fields of a revenue recognition template.
    #
    # + id - Internal ID of the revenue recognition template, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateRevRecTemplate(string id, netsuite:RevRecTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("revRecTemplate", id, payload, options);
    }

    # Creates the revenue recognition template with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the revenue recognition template, with or without the `eid:` prefix
    # + payload - Fields of the revenue recognition template
    # + options - Options of the request
    # + return - The ID and URL of the revenue recognition template if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertRevRecTemplate(string externalId, netsuite:RevRecTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("revRecTemplate", externalId, payload, options);
    }

    # Deletes a revenue recognition template.
    #
    # + id - Internal ID of the revenue recognition template, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteRevRecTemplate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("revRecTemplate", id);
    }

    # Gets an other name record.
    #
    # + id - Internal ID of the other name record, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The other name record, or a `netsuite:Error`
    remote isolated function getOtherName(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:OtherName|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("otherName", id, queries);
        netsuite:OtherName|error value = result.cloneWithType();
        return value is error ? conversionError("other name record", value) : value;
    }

    # Lists other name records. Each item carries the `id` and `links` of an other name record.
    #
    # + queries - Filter and paging options
    # + return - A page of other name records, or a `netsuite:Error`
    remote isolated function listOtherNames(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("otherName", queries);
    }

    # Creates an other name record.
    #
    # + payload - Fields of the other name record
    # + options - Options of the request
    # + return - The ID and URL of the new other name record, or a `netsuite:Error`
    remote isolated function createOtherName(netsuite:OtherName payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("otherName", payload, options);
    }

    # Updates the given fields of an other name record.
    #
    # + id - Internal ID of the other name record, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOtherName(string id, netsuite:OtherName payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("otherName", id, payload, options);
    }

    # Creates the other name record with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the other name record, with or without the `eid:` prefix
    # + payload - Fields of the other name record
    # + options - Options of the request
    # + return - The ID and URL of the other name record if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOtherName(string externalId, netsuite:OtherName payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("otherName", externalId, payload, options);
    }

    # Deletes an other name record.
    #
    # + id - Internal ID of the other name record, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOtherName(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("otherName", id);
    }

    # Gets an other name category.
    #
    # + id - Internal ID of the other name category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The other name category, or a `netsuite:Error`
    remote isolated function getOtherNameCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:OtherNameCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("otherNameCategory", id, queries);
        netsuite:OtherNameCategory|error value = result.cloneWithType();
        return value is error ? conversionError("other name category", value) : value;
    }

    # Lists other name categories. Each item carries the `id` and `links` of an other name category.
    #
    # + queries - Filter and paging options
    # + return - A page of other name categories, or a `netsuite:Error`
    remote isolated function listOtherNameCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("otherNameCategory", queries);
    }

    # Creates an other name category.
    #
    # + payload - Fields of the other name category
    # + options - Options of the request
    # + return - The ID and URL of the new other name category, or a `netsuite:Error`
    remote isolated function createOtherNameCategory(netsuite:OtherNameCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("otherNameCategory", payload, options);
    }

    # Updates the given fields of an other name category.
    #
    # + id - Internal ID of the other name category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOtherNameCategory(string id, netsuite:OtherNameCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("otherNameCategory", id, payload, options);
    }

    # Creates the other name category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the other name category, with or without the `eid:` prefix
    # + payload - Fields of the other name category
    # + options - Options of the request
    # + return - The ID and URL of the other name category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOtherNameCategory(string externalId, netsuite:OtherNameCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("otherNameCategory", externalId, payload, options);
    }

    # Deletes an other name category.
    #
    # + id - Internal ID of the other name category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOtherNameCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("otherNameCategory", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
