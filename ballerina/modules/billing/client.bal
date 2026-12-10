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

# Client of the Billing records of Oracle NetSuite, with typed operations: billing accounts, schedules, charges, subscriptions, price plans and usage.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Billing", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a billing account.
    #
    # + id - Internal ID of the billing account, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The billing account, or a `netsuite:Error`
    remote isolated function getBillingAccount(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BillingAccount|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("billingAccount", id, queries);
        netsuite:BillingAccount|error value = result.cloneWithType();
        return value is error ? conversionError("billing account", value) : value;
    }

    # Lists billing accounts. Each item carries the `id` and `links` of a billing account.
    #
    # + queries - Filter and paging options
    # + return - A page of billing accounts, or a `netsuite:Error`
    remote isolated function listBillingAccounts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("billingAccount", queries);
    }

    # Creates a billing account.
    #
    # + payload - Fields of the billing account
    # + options - Options of the request
    # + return - The ID and URL of the new billing account, or a `netsuite:Error`
    remote isolated function createBillingAccount(netsuite:BillingAccount payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("billingAccount", payload, options);
    }

    # Updates the given fields of a billing account.
    #
    # + id - Internal ID of the billing account, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBillingAccount(string id, netsuite:BillingAccount payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("billingAccount", id, payload, options);
    }

    # Creates the billing account with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the billing account, with or without the `eid:` prefix
    # + payload - Fields of the billing account
    # + options - Options of the request
    # + return - The ID and URL of the billing account if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBillingAccount(string externalId, netsuite:BillingAccount payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("billingAccount", externalId, payload, options);
    }

    # Deletes a billing account.
    #
    # + id - Internal ID of the billing account, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBillingAccount(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("billingAccount", id);
    }

    # Gets a billing schedule.
    #
    # + id - Internal ID of the billing schedule, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The billing schedule, or a `netsuite:Error`
    remote isolated function getBillingSchedule(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BillingSchedule|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("billingSchedule", id, queries);
        netsuite:BillingSchedule|error value = result.cloneWithType();
        return value is error ? conversionError("billing schedule", value) : value;
    }

    # Lists billing schedules. Each item carries the `id` and `links` of a billing schedule.
    #
    # + queries - Filter and paging options
    # + return - A page of billing schedules, or a `netsuite:Error`
    remote isolated function listBillingSchedules(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("billingSchedule", queries);
    }

    # Creates a billing schedule.
    #
    # + payload - Fields of the billing schedule
    # + options - Options of the request
    # + return - The ID and URL of the new billing schedule, or a `netsuite:Error`
    remote isolated function createBillingSchedule(netsuite:BillingSchedule payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("billingSchedule", payload, options);
    }

    # Updates the given fields of a billing schedule.
    #
    # + id - Internal ID of the billing schedule, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBillingSchedule(string id, netsuite:BillingSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("billingSchedule", id, payload, options);
    }

    # Creates the billing schedule with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the billing schedule, with or without the `eid:` prefix
    # + payload - Fields of the billing schedule
    # + options - Options of the request
    # + return - The ID and URL of the billing schedule if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBillingSchedule(string externalId, netsuite:BillingSchedule payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("billingSchedule", externalId, payload, options);
    }

    # Deletes a billing schedule.
    #
    # + id - Internal ID of the billing schedule, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBillingSchedule(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("billingSchedule", id);
    }

    # Gets a billing revenue event.
    #
    # + id - Internal ID of the billing revenue event, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The billing revenue event, or a `netsuite:Error`
    remote isolated function getBillingRevenueEvent(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BillingRevenueEvent|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("billingRevenueEvent", id, queries);
        netsuite:BillingRevenueEvent|error value = result.cloneWithType();
        return value is error ? conversionError("billing revenue event", value) : value;
    }

    # Lists billing revenue events. Each item carries the `id` and `links` of a billing revenue event.
    #
    # + queries - Filter and paging options
    # + return - A page of billing revenue events, or a `netsuite:Error`
    remote isolated function listBillingRevenueEvents(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("billingRevenueEvent", queries);
    }

    # Creates a billing revenue event.
    #
    # + payload - Fields of the billing revenue event
    # + options - Options of the request
    # + return - The ID and URL of the new billing revenue event, or a `netsuite:Error`
    remote isolated function createBillingRevenueEvent(netsuite:BillingRevenueEvent payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("billingRevenueEvent", payload, options);
    }

    # Updates the given fields of a billing revenue event.
    #
    # + id - Internal ID of the billing revenue event, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBillingRevenueEvent(string id, netsuite:BillingRevenueEvent payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("billingRevenueEvent", id, payload, options);
    }

    # Creates the billing revenue event with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the billing revenue event, with or without the `eid:` prefix
    # + payload - Fields of the billing revenue event
    # + options - Options of the request
    # + return - The ID and URL of the billing revenue event if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBillingRevenueEvent(string externalId, netsuite:BillingRevenueEvent payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("billingRevenueEvent", externalId, payload, options);
    }

    # Deletes a billing revenue event.
    #
    # + id - Internal ID of the billing revenue event, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBillingRevenueEvent(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("billingRevenueEvent", id);
    }

    # Gets a charge.
    #
    # + id - Internal ID of the charge, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The charge, or a `netsuite:Error`
    remote isolated function getCharge(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Charge|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("charge", id, queries);
        netsuite:Charge|error value = result.cloneWithType();
        return value is error ? conversionError("charge", value) : value;
    }

    # Lists charges. Each item carries the `id` and `links` of a charge.
    #
    # + queries - Filter and paging options
    # + return - A page of charges, or a `netsuite:Error`
    remote isolated function listCharges(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("charge", queries);
    }

    # Creates a charge.
    #
    # + payload - Fields of the charge
    # + options - Options of the request
    # + return - The ID and URL of the new charge, or a `netsuite:Error`
    remote isolated function createCharge(netsuite:Charge payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("charge", payload, options);
    }

    # Updates the given fields of a charge.
    #
    # + id - Internal ID of the charge, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCharge(string id, netsuite:Charge payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("charge", id, payload, options);
    }

    # Creates the charge with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the charge, with or without the `eid:` prefix
    # + payload - Fields of the charge
    # + options - Options of the request
    # + return - The ID and URL of the charge if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCharge(string externalId, netsuite:Charge payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("charge", externalId, payload, options);
    }

    # Deletes a charge.
    #
    # + id - Internal ID of the charge, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCharge(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("charge", id);
    }

    # Gets a subscription.
    #
    # + id - Internal ID of the subscription, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subscription, or a `netsuite:Error`
    remote isolated function getSubscription(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Subscription|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subscription", id, queries);
        netsuite:Subscription|error value = result.cloneWithType();
        return value is error ? conversionError("subscription", value) : value;
    }

    # Lists subscriptions. Each item carries the `id` and `links` of a subscription.
    #
    # + queries - Filter and paging options
    # + return - A page of subscriptions, or a `netsuite:Error`
    remote isolated function listSubscriptions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subscription", queries);
    }

    # Creates a subscription.
    #
    # + payload - Fields of the subscription
    # + options - Options of the request
    # + return - The ID and URL of the new subscription, or a `netsuite:Error`
    remote isolated function createSubscription(netsuite:Subscription payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subscription", payload, options);
    }

    # Updates the given fields of a subscription.
    #
    # + id - Internal ID of the subscription, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubscription(string id, netsuite:Subscription payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subscription", id, payload, options);
    }

    # Creates the subscription with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subscription, with or without the `eid:` prefix
    # + payload - Fields of the subscription
    # + options - Options of the request
    # + return - The ID and URL of the subscription if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubscription(string externalId, netsuite:Subscription payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subscription", externalId, payload, options);
    }

    # Deletes a subscription.
    #
    # + id - Internal ID of the subscription, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubscription(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subscription", id);
    }

    # Gets a subscription change order.
    #
    # + id - Internal ID of the subscription change order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subscription change order, or a `netsuite:Error`
    remote isolated function getSubscriptionChangeOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SubscriptionChangeOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subscriptionChangeOrder", id, queries);
        netsuite:SubscriptionChangeOrder|error value = result.cloneWithType();
        return value is error ? conversionError("subscription change order", value) : value;
    }

    # Lists subscription change orders. Each item carries the `id` and `links` of a subscription change order.
    #
    # + queries - Filter and paging options
    # + return - A page of subscription change orders, or a `netsuite:Error`
    remote isolated function listSubscriptionChangeOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subscriptionChangeOrder", queries);
    }

    # Creates a subscription change order.
    #
    # + payload - Fields of the subscription change order
    # + options - Options of the request
    # + return - The ID and URL of the new subscription change order, or a `netsuite:Error`
    remote isolated function createSubscriptionChangeOrder(netsuite:SubscriptionChangeOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subscriptionChangeOrder", payload, options);
    }

    # Updates the given fields of a subscription change order.
    #
    # + id - Internal ID of the subscription change order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubscriptionChangeOrder(string id, netsuite:SubscriptionChangeOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subscriptionChangeOrder", id, payload, options);
    }

    # Creates the subscription change order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subscription change order, with or without the `eid:` prefix
    # + payload - Fields of the subscription change order
    # + options - Options of the request
    # + return - The ID and URL of the subscription change order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubscriptionChangeOrder(string externalId, netsuite:SubscriptionChangeOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subscriptionChangeOrder", externalId, payload, options);
    }

    # Deletes a subscription change order.
    #
    # + id - Internal ID of the subscription change order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubscriptionChangeOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subscriptionChangeOrder", id);
    }

    # Gets a subscription line.
    #
    # + id - Internal ID of the subscription line, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subscription line, or a `netsuite:Error`
    remote isolated function getSubscriptionLine(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SubscriptionLine|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subscriptionLine", id, queries);
        netsuite:SubscriptionLine|error value = result.cloneWithType();
        return value is error ? conversionError("subscription line", value) : value;
    }

    # Lists subscription lines. Each item carries the `id` and `links` of a subscription line.
    #
    # + queries - Filter and paging options
    # + return - A page of subscription lines, or a `netsuite:Error`
    remote isolated function listSubscriptionLines(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subscriptionLine", queries);
    }

    # Creates a subscription line.
    #
    # + payload - Fields of the subscription line
    # + options - Options of the request
    # + return - The ID and URL of the new subscription line, or a `netsuite:Error`
    remote isolated function createSubscriptionLine(netsuite:SubscriptionLine payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subscriptionLine", payload, options);
    }

    # Updates the given fields of a subscription line.
    #
    # + id - Internal ID of the subscription line, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubscriptionLine(string id, netsuite:SubscriptionLine payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subscriptionLine", id, payload, options);
    }

    # Creates the subscription line with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subscription line, with or without the `eid:` prefix
    # + payload - Fields of the subscription line
    # + options - Options of the request
    # + return - The ID and URL of the subscription line if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubscriptionLine(string externalId, netsuite:SubscriptionLine payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subscriptionLine", externalId, payload, options);
    }

    # Deletes a subscription line.
    #
    # + id - Internal ID of the subscription line, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubscriptionLine(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subscriptionLine", id);
    }

    # Gets a subscription plan.
    #
    # + id - Internal ID of the subscription plan, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subscription plan, or a `netsuite:Error`
    remote isolated function getSubscriptionPlan(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SubscriptionPlan|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subscriptionPlan", id, queries);
        netsuite:SubscriptionPlan|error value = result.cloneWithType();
        return value is error ? conversionError("subscription plan", value) : value;
    }

    # Lists subscription plans. Each item carries the `id` and `links` of a subscription plan.
    #
    # + queries - Filter and paging options
    # + return - A page of subscription plans, or a `netsuite:Error`
    remote isolated function listSubscriptionPlans(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subscriptionPlan", queries);
    }

    # Creates a subscription plan.
    #
    # + payload - Fields of the subscription plan
    # + options - Options of the request
    # + return - The ID and URL of the new subscription plan, or a `netsuite:Error`
    remote isolated function createSubscriptionPlan(netsuite:SubscriptionPlan payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subscriptionPlan", payload, options);
    }

    # Updates the given fields of a subscription plan.
    #
    # + id - Internal ID of the subscription plan, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubscriptionPlan(string id, netsuite:SubscriptionPlan payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subscriptionPlan", id, payload, options);
    }

    # Creates the subscription plan with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subscription plan, with or without the `eid:` prefix
    # + payload - Fields of the subscription plan
    # + options - Options of the request
    # + return - The ID and URL of the subscription plan if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubscriptionPlan(string externalId, netsuite:SubscriptionPlan payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subscriptionPlan", externalId, payload, options);
    }

    # Deletes a subscription plan.
    #
    # + id - Internal ID of the subscription plan, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubscriptionPlan(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subscriptionPlan", id);
    }

    # Gets a subscription term.
    #
    # + id - Internal ID of the subscription term, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subscription term, or a `netsuite:Error`
    remote isolated function getSubscriptionTerm(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SubscriptionTerm|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subscriptionTerm", id, queries);
        netsuite:SubscriptionTerm|error value = result.cloneWithType();
        return value is error ? conversionError("subscription term", value) : value;
    }

    # Lists subscription terms. Each item carries the `id` and `links` of a subscription term.
    #
    # + queries - Filter and paging options
    # + return - A page of subscription terms, or a `netsuite:Error`
    remote isolated function listSubscriptionTerms(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subscriptionTerm", queries);
    }

    # Creates a subscription term.
    #
    # + payload - Fields of the subscription term
    # + options - Options of the request
    # + return - The ID and URL of the new subscription term, or a `netsuite:Error`
    remote isolated function createSubscriptionTerm(netsuite:SubscriptionTerm payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subscriptionTerm", payload, options);
    }

    # Updates the given fields of a subscription term.
    #
    # + id - Internal ID of the subscription term, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubscriptionTerm(string id, netsuite:SubscriptionTerm payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subscriptionTerm", id, payload, options);
    }

    # Creates the subscription term with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subscription term, with or without the `eid:` prefix
    # + payload - Fields of the subscription term
    # + options - Options of the request
    # + return - The ID and URL of the subscription term if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubscriptionTerm(string externalId, netsuite:SubscriptionTerm payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subscriptionTerm", externalId, payload, options);
    }

    # Deletes a subscription term.
    #
    # + id - Internal ID of the subscription term, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubscriptionTerm(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subscriptionTerm", id);
    }

    # Gets a price book.
    #
    # + id - Internal ID of the price book, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The price book, or a `netsuite:Error`
    remote isolated function getPriceBook(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PriceBook|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("priceBook", id, queries);
        netsuite:PriceBook|error value = result.cloneWithType();
        return value is error ? conversionError("price book", value) : value;
    }

    # Lists price books. Each item carries the `id` and `links` of a price book.
    #
    # + queries - Filter and paging options
    # + return - A page of price books, or a `netsuite:Error`
    remote isolated function listPriceBooks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("priceBook", queries);
    }

    # Creates a price book.
    #
    # + payload - Fields of the price book
    # + options - Options of the request
    # + return - The ID and URL of the new price book, or a `netsuite:Error`
    remote isolated function createPriceBook(netsuite:PriceBook payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("priceBook", payload, options);
    }

    # Updates the given fields of a price book.
    #
    # + id - Internal ID of the price book, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePriceBook(string id, netsuite:PriceBook payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("priceBook", id, payload, options);
    }

    # Creates the price book with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the price book, with or without the `eid:` prefix
    # + payload - Fields of the price book
    # + options - Options of the request
    # + return - The ID and URL of the price book if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPriceBook(string externalId, netsuite:PriceBook payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("priceBook", externalId, payload, options);
    }

    # Deletes a price book.
    #
    # + id - Internal ID of the price book, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePriceBook(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("priceBook", id);
    }

    # Gets a price plan.
    #
    # + id - Internal ID of the price plan, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The price plan, or a `netsuite:Error`
    remote isolated function getPricePlan(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PricePlan|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("pricePlan", id, queries);
        netsuite:PricePlan|error value = result.cloneWithType();
        return value is error ? conversionError("price plan", value) : value;
    }

    # Lists price plans. Each item carries the `id` and `links` of a price plan.
    #
    # + queries - Filter and paging options
    # + return - A page of price plans, or a `netsuite:Error`
    remote isolated function listPricePlans(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("pricePlan", queries);
    }

    # Creates a price plan.
    #
    # + payload - Fields of the price plan
    # + options - Options of the request
    # + return - The ID and URL of the new price plan, or a `netsuite:Error`
    remote isolated function createPricePlan(netsuite:PricePlan payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("pricePlan", payload, options);
    }

    # Updates the given fields of a price plan.
    #
    # + id - Internal ID of the price plan, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePricePlan(string id, netsuite:PricePlan payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("pricePlan", id, payload, options);
    }

    # Creates the price plan with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the price plan, with or without the `eid:` prefix
    # + payload - Fields of the price plan
    # + options - Options of the request
    # + return - The ID and URL of the price plan if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPricePlan(string externalId, netsuite:PricePlan payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("pricePlan", externalId, payload, options);
    }

    # Deletes a price plan.
    #
    # + id - Internal ID of the price plan, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePricePlan(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("pricePlan", id);
    }

    # Gets an usage record.
    #
    # + id - Internal ID of the usage record, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The usage record, or a `netsuite:Error`
    remote isolated function getUsage(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Usage|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("usage", id, queries);
        netsuite:Usage|error value = result.cloneWithType();
        return value is error ? conversionError("usage record", value) : value;
    }

    # Lists usage records. Each item carries the `id` and `links` of an usage record.
    #
    # + queries - Filter and paging options
    # + return - A page of usage records, or a `netsuite:Error`
    remote isolated function listUsages(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("usage", queries);
    }

    # Creates an usage record.
    #
    # + payload - Fields of the usage record
    # + options - Options of the request
    # + return - The ID and URL of the new usage record, or a `netsuite:Error`
    remote isolated function createUsage(netsuite:Usage payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("usage", payload, options);
    }

    # Updates the given fields of an usage record.
    #
    # + id - Internal ID of the usage record, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateUsage(string id, netsuite:Usage payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("usage", id, payload, options);
    }

    # Creates the usage record with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the usage record, with or without the `eid:` prefix
    # + payload - Fields of the usage record
    # + options - Options of the request
    # + return - The ID and URL of the usage record if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertUsage(string externalId, netsuite:Usage payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("usage", externalId, payload, options);
    }

    # Deletes an usage record.
    #
    # + id - Internal ID of the usage record, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteUsage(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("usage", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
