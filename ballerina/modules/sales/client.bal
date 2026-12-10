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

# Client of the Sales records of Oracle NetSuite, with typed operations: customers, contacts, opportunities, estimates, sales orders, fulfillments, invoices, payments, refunds and returns.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Sales", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer, or a `netsuite:Error`
    remote isolated function getCustomer(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Customer|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customer", id, queries);
        netsuite:Customer|error value = result.cloneWithType();
        return value is error ? conversionError("customer", value) : value;
    }

    # Lists customers. Each item carries the `id` and `links` of a customer.
    #
    # + queries - Filter and paging options
    # + return - A page of customers, or a `netsuite:Error`
    remote isolated function listCustomers(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customer", queries);
    }

    # Creates a customer.
    #
    # + payload - Fields of the customer
    # + options - Options of the request
    # + return - The ID and URL of the new customer, or a `netsuite:Error`
    remote isolated function createCustomer(netsuite:Customer payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customer", payload, options);
    }

    # Updates the given fields of a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomer(string id, netsuite:Customer payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customer", id, payload, options);
    }

    # Creates the customer with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer, with or without the `eid:` prefix
    # + payload - Fields of the customer
    # + options - Options of the request
    # + return - The ID and URL of the customer if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomer(string externalId, netsuite:Customer payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customer", externalId, payload, options);
    }

    # Deletes a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomer(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customer", id);
    }

    # Creates a cash sale from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToCashSale(string id, netsuite:CashSale payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "cashSale", payload, options);
    }

    # Creates a customer payment from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer payment
    # + options - Options of the request
    # + return - The ID and URL of the new customer payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToCustomerPayment(string id, netsuite:CustomerPayment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "customerPayment", payload, options);
    }

    # Creates an estimate from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new estimate
    # + options - Options of the request
    # + return - The ID and URL of the new estimate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToEstimate(string id, netsuite:Estimate payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "estimate", payload, options);
    }

    # Creates an invoice from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToInvoice(string id, netsuite:Invoice payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "invoice", payload, options);
    }

    # Creates an opportunity from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new opportunity
    # + options - Options of the request
    # + return - The ID and URL of the new opportunity if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToOpportunity(string id, netsuite:Opportunity payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "opportunity", payload, options);
    }

    # Creates a sales order from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new sales order
    # + options - Options of the request
    # + return - The ID and URL of the new sales order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToSalesOrder(string id, netsuite:SalesOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "salesOrder", payload, options);
    }

    # Creates a vendor from a customer.
    #
    # + id - Internal ID of the customer, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor
    # + options - Options of the request
    # + return - The ID and URL of the new vendor if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerToVendor(string id, netsuite:Vendor payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customer", id, "vendor", payload, options);
    }

    # Gets a contact.
    #
    # + id - Internal ID of the contact, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The contact, or a `netsuite:Error`
    remote isolated function getContact(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Contact|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("contact", id, queries);
        netsuite:Contact|error value = result.cloneWithType();
        return value is error ? conversionError("contact", value) : value;
    }

    # Lists contacts. Each item carries the `id` and `links` of a contact.
    #
    # + queries - Filter and paging options
    # + return - A page of contacts, or a `netsuite:Error`
    remote isolated function listContacts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("contact", queries);
    }

    # Creates a contact.
    #
    # + payload - Fields of the contact
    # + options - Options of the request
    # + return - The ID and URL of the new contact, or a `netsuite:Error`
    remote isolated function createContact(netsuite:Contact payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("contact", payload, options);
    }

    # Updates the given fields of a contact.
    #
    # + id - Internal ID of the contact, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateContact(string id, netsuite:Contact payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("contact", id, payload, options);
    }

    # Creates the contact with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the contact, with or without the `eid:` prefix
    # + payload - Fields of the contact
    # + options - Options of the request
    # + return - The ID and URL of the contact if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertContact(string externalId, netsuite:Contact payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("contact", externalId, payload, options);
    }

    # Deletes a contact.
    #
    # + id - Internal ID of the contact, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteContact(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("contact", id);
    }

    # Gets an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The opportunity, or a `netsuite:Error`
    remote isolated function getOpportunity(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Opportunity|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("opportunity", id, queries);
        netsuite:Opportunity|error value = result.cloneWithType();
        return value is error ? conversionError("opportunity", value) : value;
    }

    # Lists opportunities. Each item carries the `id` and `links` of an opportunity.
    #
    # + queries - Filter and paging options
    # + return - A page of opportunities, or a `netsuite:Error`
    remote isolated function listOpportunities(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("opportunity", queries);
    }

    # Creates an opportunity.
    #
    # + payload - Fields of the opportunity
    # + options - Options of the request
    # + return - The ID and URL of the new opportunity, or a `netsuite:Error`
    remote isolated function createOpportunity(netsuite:Opportunity payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("opportunity", payload, options);
    }

    # Updates the given fields of an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOpportunity(string id, netsuite:Opportunity payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("opportunity", id, payload, options);
    }

    # Creates the opportunity with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the opportunity, with or without the `eid:` prefix
    # + payload - Fields of the opportunity
    # + options - Options of the request
    # + return - The ID and URL of the opportunity if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOpportunity(string externalId, netsuite:Opportunity payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("opportunity", externalId, payload, options);
    }

    # Deletes an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOpportunity(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("opportunity", id);
    }

    # Creates a cash sale from an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformOpportunityToCashSale(string id, netsuite:CashSale payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("opportunity", id, "cashSale", payload, options);
    }

    # Creates an estimate from an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new estimate
    # + options - Options of the request
    # + return - The ID and URL of the new estimate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformOpportunityToEstimate(string id, netsuite:Estimate payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("opportunity", id, "estimate", payload, options);
    }

    # Creates an invoice from an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformOpportunityToInvoice(string id, netsuite:Invoice payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("opportunity", id, "invoice", payload, options);
    }

    # Creates a sales order from an opportunity.
    #
    # + id - Internal ID of the opportunity, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new sales order
    # + options - Options of the request
    # + return - The ID and URL of the new sales order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformOpportunityToSalesOrder(string id, netsuite:SalesOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("opportunity", id, "salesOrder", payload, options);
    }

    # Gets an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The estimate, or a `netsuite:Error`
    remote isolated function getEstimate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Estimate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("estimate", id, queries);
        netsuite:Estimate|error value = result.cloneWithType();
        return value is error ? conversionError("estimate", value) : value;
    }

    # Lists estimates. Each item carries the `id` and `links` of an estimate.
    #
    # + queries - Filter and paging options
    # + return - A page of estimates, or a `netsuite:Error`
    remote isolated function listEstimates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("estimate", queries);
    }

    # Creates an estimate.
    #
    # + payload - Fields of the estimate
    # + options - Options of the request
    # + return - The ID and URL of the new estimate, or a `netsuite:Error`
    remote isolated function createEstimate(netsuite:Estimate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("estimate", payload, options);
    }

    # Updates the given fields of an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateEstimate(string id, netsuite:Estimate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("estimate", id, payload, options);
    }

    # Creates the estimate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the estimate, with or without the `eid:` prefix
    # + payload - Fields of the estimate
    # + options - Options of the request
    # + return - The ID and URL of the estimate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertEstimate(string externalId, netsuite:Estimate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("estimate", externalId, payload, options);
    }

    # Deletes an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteEstimate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("estimate", id);
    }

    # Creates a cash sale from an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformEstimateToCashSale(string id, netsuite:CashSale payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("estimate", id, "cashSale", payload, options);
    }

    # Creates an invoice from an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformEstimateToInvoice(string id, netsuite:Invoice payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("estimate", id, "invoice", payload, options);
    }

    # Creates a sales order from an estimate.
    #
    # + id - Internal ID of the estimate, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new sales order
    # + options - Options of the request
    # + return - The ID and URL of the new sales order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformEstimateToSalesOrder(string id, netsuite:SalesOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("estimate", id, "salesOrder", payload, options);
    }

    # Gets a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales order, or a `netsuite:Error`
    remote isolated function getSalesOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesOrder", id, queries);
        netsuite:SalesOrder|error value = result.cloneWithType();
        return value is error ? conversionError("sales order", value) : value;
    }

    # Lists sales orders. Each item carries the `id` and `links` of a sales order.
    #
    # + queries - Filter and paging options
    # + return - A page of sales orders, or a `netsuite:Error`
    remote isolated function listSalesOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("salesOrder", queries);
    }

    # Creates a sales order.
    #
    # + payload - Fields of the sales order
    # + options - Options of the request
    # + return - The ID and URL of the new sales order, or a `netsuite:Error`
    remote isolated function createSalesOrder(netsuite:SalesOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesOrder", payload, options);
    }

    # Updates the given fields of a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesOrder(string id, netsuite:SalesOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesOrder", id, payload, options);
    }

    # Creates the sales order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales order, with or without the `eid:` prefix
    # + payload - Fields of the sales order
    # + options - Options of the request
    # + return - The ID and URL of the sales order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesOrder(string externalId, netsuite:SalesOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesOrder", externalId, payload, options);
    }

    # Deletes a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesOrder", id);
    }

    # Creates a cash sale from a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformSalesOrderToCashSale(string id, netsuite:CashSale payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("salesOrder", id, "cashSale", payload, options);
    }

    # Creates a fulfillment request from a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new fulfillment request
    # + options - Options of the request
    # + return - The ID and URL of the new fulfillment request if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformSalesOrderToFulfillmentRequest(string id, netsuite:FulfillmentRequest payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("salesOrder", id, "fulfillmentRequest", payload, options);
    }

    # Creates an invoice from a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformSalesOrderToInvoice(string id, netsuite:Invoice payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("salesOrder", id, "invoice", payload, options);
    }

    # Creates an item fulfillment from a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the new item fulfillment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformSalesOrderToItemFulfillment(string id, netsuite:ItemFulfillment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("salesOrder", id, "itemFulfillment", payload, options);
    }

    # Creates a return authorization from a sales order.
    #
    # + id - Internal ID of the sales order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformSalesOrderToReturnAuthorization(string id, netsuite:ReturnAuthorization payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("salesOrder", id, "returnAuthorization", payload, options);
    }

    # Gets an item fulfillment.
    #
    # + id - Internal ID of the item fulfillment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item fulfillment, or a `netsuite:Error`
    remote isolated function getItemFulfillment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemFulfillment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemFulfillment", id, queries);
        netsuite:ItemFulfillment|error value = result.cloneWithType();
        return value is error ? conversionError("item fulfillment", value) : value;
    }

    # Lists item fulfillments. Each item carries the `id` and `links` of an item fulfillment.
    #
    # + queries - Filter and paging options
    # + return - A page of item fulfillments, or a `netsuite:Error`
    remote isolated function listItemFulfillments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemFulfillment", queries);
    }

    # Creates an item fulfillment.
    #
    # + payload - Fields of the item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the new item fulfillment, or a `netsuite:Error`
    remote isolated function createItemFulfillment(netsuite:ItemFulfillment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemFulfillment", payload, options);
    }

    # Updates the given fields of an item fulfillment.
    #
    # + id - Internal ID of the item fulfillment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemFulfillment(string id, netsuite:ItemFulfillment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemFulfillment", id, payload, options);
    }

    # Creates the item fulfillment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item fulfillment, with or without the `eid:` prefix
    # + payload - Fields of the item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the item fulfillment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemFulfillment(string externalId, netsuite:ItemFulfillment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemFulfillment", externalId, payload, options);
    }

    # Deletes an item fulfillment.
    #
    # + id - Internal ID of the item fulfillment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemFulfillment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemFulfillment", id);
    }

    # Gets a fulfillment request.
    #
    # + id - Internal ID of the fulfillment request, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The fulfillment request, or a `netsuite:Error`
    remote isolated function getFulfillmentRequest(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:FulfillmentRequest|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("fulfillmentRequest", id, queries);
        netsuite:FulfillmentRequest|error value = result.cloneWithType();
        return value is error ? conversionError("fulfillment request", value) : value;
    }

    # Lists fulfillment requests. Each item carries the `id` and `links` of a fulfillment request.
    #
    # + queries - Filter and paging options
    # + return - A page of fulfillment requests, or a `netsuite:Error`
    remote isolated function listFulfillmentRequests(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("fulfillmentRequest", queries);
    }

    # Creates a fulfillment request.
    #
    # + payload - Fields of the fulfillment request
    # + options - Options of the request
    # + return - The ID and URL of the new fulfillment request, or a `netsuite:Error`
    remote isolated function createFulfillmentRequest(netsuite:FulfillmentRequest payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("fulfillmentRequest", payload, options);
    }

    # Updates the given fields of a fulfillment request.
    #
    # + id - Internal ID of the fulfillment request, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateFulfillmentRequest(string id, netsuite:FulfillmentRequest payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("fulfillmentRequest", id, payload, options);
    }

    # Creates the fulfillment request with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the fulfillment request, with or without the `eid:` prefix
    # + payload - Fields of the fulfillment request
    # + options - Options of the request
    # + return - The ID and URL of the fulfillment request if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertFulfillmentRequest(string externalId, netsuite:FulfillmentRequest payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("fulfillmentRequest", externalId, payload, options);
    }

    # Deletes a fulfillment request.
    #
    # + id - Internal ID of the fulfillment request, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteFulfillmentRequest(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("fulfillmentRequest", id);
    }

    # Gets an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The invoice, or a `netsuite:Error`
    remote isolated function getInvoice(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Invoice|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("invoice", id, queries);
        netsuite:Invoice|error value = result.cloneWithType();
        return value is error ? conversionError("invoice", value) : value;
    }

    # Lists invoices. Each item carries the `id` and `links` of an invoice.
    #
    # + queries - Filter and paging options
    # + return - A page of invoices, or a `netsuite:Error`
    remote isolated function listInvoices(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("invoice", queries);
    }

    # Creates an invoice.
    #
    # + payload - Fields of the invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice, or a `netsuite:Error`
    remote isolated function createInvoice(netsuite:Invoice payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("invoice", payload, options);
    }

    # Updates the given fields of an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInvoice(string id, netsuite:Invoice payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("invoice", id, payload, options);
    }

    # Creates the invoice with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the invoice, with or without the `eid:` prefix
    # + payload - Fields of the invoice
    # + options - Options of the request
    # + return - The ID and URL of the invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInvoice(string externalId, netsuite:Invoice payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("invoice", externalId, payload, options);
    }

    # Deletes an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInvoice(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("invoice", id);
    }

    # Creates a credit memo from an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new credit memo
    # + options - Options of the request
    # + return - The ID and URL of the new credit memo if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformInvoiceToCreditMemo(string id, netsuite:CreditMemo payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("invoice", id, "creditMemo", payload, options);
    }

    # Creates a customer payment from an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer payment
    # + options - Options of the request
    # + return - The ID and URL of the new customer payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformInvoiceToCustomerPayment(string id, netsuite:CustomerPayment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("invoice", id, "customerPayment", payload, options);
    }

    # Creates a return authorization from an invoice.
    #
    # + id - Internal ID of the invoice, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformInvoiceToReturnAuthorization(string id, netsuite:ReturnAuthorization payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("invoice", id, "returnAuthorization", payload, options);
    }

    # Gets a cash sale.
    #
    # + id - Internal ID of the cash sale, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The cash sale, or a `netsuite:Error`
    remote isolated function getCashSale(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CashSale|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("cashSale", id, queries);
        netsuite:CashSale|error value = result.cloneWithType();
        return value is error ? conversionError("cash sale", value) : value;
    }

    # Lists cash sales. Each item carries the `id` and `links` of a cash sale.
    #
    # + queries - Filter and paging options
    # + return - A page of cash sales, or a `netsuite:Error`
    remote isolated function listCashSales(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("cashSale", queries);
    }

    # Creates a cash sale.
    #
    # + payload - Fields of the cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale, or a `netsuite:Error`
    remote isolated function createCashSale(netsuite:CashSale payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("cashSale", payload, options);
    }

    # Updates the given fields of a cash sale.
    #
    # + id - Internal ID of the cash sale, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCashSale(string id, netsuite:CashSale payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("cashSale", id, payload, options);
    }

    # Creates the cash sale with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the cash sale, with or without the `eid:` prefix
    # + payload - Fields of the cash sale
    # + options - Options of the request
    # + return - The ID and URL of the cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCashSale(string externalId, netsuite:CashSale payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("cashSale", externalId, payload, options);
    }

    # Deletes a cash sale.
    #
    # + id - Internal ID of the cash sale, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCashSale(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("cashSale", id);
    }

    # Creates a cash refund from a cash sale.
    #
    # + id - Internal ID of the cash sale, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash refund
    # + options - Options of the request
    # + return - The ID and URL of the new cash refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCashSaleToCashRefund(string id, netsuite:CashRefund payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("cashSale", id, "cashRefund", payload, options);
    }

    # Creates a return authorization from a cash sale.
    #
    # + id - Internal ID of the cash sale, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCashSaleToReturnAuthorization(string id, netsuite:ReturnAuthorization payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("cashSale", id, "returnAuthorization", payload, options);
    }

    # Gets a cash refund.
    #
    # + id - Internal ID of the cash refund, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The cash refund, or a `netsuite:Error`
    remote isolated function getCashRefund(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CashRefund|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("cashRefund", id, queries);
        netsuite:CashRefund|error value = result.cloneWithType();
        return value is error ? conversionError("cash refund", value) : value;
    }

    # Lists cash refunds. Each item carries the `id` and `links` of a cash refund.
    #
    # + queries - Filter and paging options
    # + return - A page of cash refunds, or a `netsuite:Error`
    remote isolated function listCashRefunds(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("cashRefund", queries);
    }

    # Creates a cash refund.
    #
    # + payload - Fields of the cash refund
    # + options - Options of the request
    # + return - The ID and URL of the new cash refund, or a `netsuite:Error`
    remote isolated function createCashRefund(netsuite:CashRefund payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("cashRefund", payload, options);
    }

    # Updates the given fields of a cash refund.
    #
    # + id - Internal ID of the cash refund, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCashRefund(string id, netsuite:CashRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("cashRefund", id, payload, options);
    }

    # Creates the cash refund with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the cash refund, with or without the `eid:` prefix
    # + payload - Fields of the cash refund
    # + options - Options of the request
    # + return - The ID and URL of the cash refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCashRefund(string externalId, netsuite:CashRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("cashRefund", externalId, payload, options);
    }

    # Deletes a cash refund.
    #
    # + id - Internal ID of the cash refund, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCashRefund(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("cashRefund", id);
    }

    # Creates a credit memo from a cash refund.
    #
    # + id - Internal ID of the cash refund, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new credit memo
    # + options - Options of the request
    # + return - The ID and URL of the new credit memo if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCashRefundToCreditMemo(string id, netsuite:CreditMemo payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("cashRefund", id, "creditMemo", payload, options);
    }

    # Gets a customer payment.
    #
    # + id - Internal ID of the customer payment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer payment, or a `netsuite:Error`
    remote isolated function getCustomerPayment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerPayment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerPayment", id, queries);
        netsuite:CustomerPayment|error value = result.cloneWithType();
        return value is error ? conversionError("customer payment", value) : value;
    }

    # Lists customer payments. Each item carries the `id` and `links` of a customer payment.
    #
    # + queries - Filter and paging options
    # + return - A page of customer payments, or a `netsuite:Error`
    remote isolated function listCustomerPayments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerPayment", queries);
    }

    # Creates a customer payment.
    #
    # + payload - Fields of the customer payment
    # + options - Options of the request
    # + return - The ID and URL of the new customer payment, or a `netsuite:Error`
    remote isolated function createCustomerPayment(netsuite:CustomerPayment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerPayment", payload, options);
    }

    # Updates the given fields of a customer payment.
    #
    # + id - Internal ID of the customer payment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerPayment(string id, netsuite:CustomerPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerPayment", id, payload, options);
    }

    # Creates the customer payment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer payment, with or without the `eid:` prefix
    # + payload - Fields of the customer payment
    # + options - Options of the request
    # + return - The ID and URL of the customer payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerPayment(string externalId, netsuite:CustomerPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerPayment", externalId, payload, options);
    }

    # Deletes a customer payment.
    #
    # + id - Internal ID of the customer payment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerPayment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerPayment", id);
    }

    # Creates a customer refund from a customer payment.
    #
    # + id - Internal ID of the customer payment, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer refund
    # + options - Options of the request
    # + return - The ID and URL of the new customer refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerPaymentToCustomerRefund(string id, netsuite:CustomerRefund payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customerPayment", id, "customerRefund", payload, options);
    }

    # Gets a customer deposit.
    #
    # + id - Internal ID of the customer deposit, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer deposit, or a `netsuite:Error`
    remote isolated function getCustomerDeposit(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerDeposit|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerDeposit", id, queries);
        netsuite:CustomerDeposit|error value = result.cloneWithType();
        return value is error ? conversionError("customer deposit", value) : value;
    }

    # Lists customer deposits. Each item carries the `id` and `links` of a customer deposit.
    #
    # + queries - Filter and paging options
    # + return - A page of customer deposits, or a `netsuite:Error`
    remote isolated function listCustomerDeposits(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerDeposit", queries);
    }

    # Creates a customer deposit.
    #
    # + payload - Fields of the customer deposit
    # + options - Options of the request
    # + return - The ID and URL of the new customer deposit, or a `netsuite:Error`
    remote isolated function createCustomerDeposit(netsuite:CustomerDeposit payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerDeposit", payload, options);
    }

    # Updates the given fields of a customer deposit.
    #
    # + id - Internal ID of the customer deposit, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerDeposit(string id, netsuite:CustomerDeposit payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerDeposit", id, payload, options);
    }

    # Creates the customer deposit with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer deposit, with or without the `eid:` prefix
    # + payload - Fields of the customer deposit
    # + options - Options of the request
    # + return - The ID and URL of the customer deposit if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerDeposit(string externalId, netsuite:CustomerDeposit payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerDeposit", externalId, payload, options);
    }

    # Deletes a customer deposit.
    #
    # + id - Internal ID of the customer deposit, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerDeposit(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerDeposit", id);
    }

    # Creates a customer refund from a customer deposit.
    #
    # + id - Internal ID of the customer deposit, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer refund
    # + options - Options of the request
    # + return - The ID and URL of the new customer refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerDepositToCustomerRefund(string id, netsuite:CustomerRefund payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customerDeposit", id, "customerRefund", payload, options);
    }

    # Creates a deposit application from a customer deposit.
    #
    # + id - Internal ID of the customer deposit, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new deposit application
    # + options - Options of the request
    # + return - The ID and URL of the new deposit application if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCustomerDepositToDepositApplication(string id, netsuite:DepositApplication payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("customerDeposit", id, "depositApplication", payload, options);
    }

    # Gets a deposit application.
    #
    # + id - Internal ID of the deposit application, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The deposit application, or a `netsuite:Error`
    remote isolated function getDepositApplication(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:DepositApplication|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("depositApplication", id, queries);
        netsuite:DepositApplication|error value = result.cloneWithType();
        return value is error ? conversionError("deposit application", value) : value;
    }

    # Lists deposit applications. Each item carries the `id` and `links` of a deposit application.
    #
    # + queries - Filter and paging options
    # + return - A page of deposit applications, or a `netsuite:Error`
    remote isolated function listDepositApplications(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("depositApplication", queries);
    }

    # Creates a deposit application.
    #
    # + payload - Fields of the deposit application
    # + options - Options of the request
    # + return - The ID and URL of the new deposit application, or a `netsuite:Error`
    remote isolated function createDepositApplication(netsuite:DepositApplication payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("depositApplication", payload, options);
    }

    # Updates the given fields of a deposit application.
    #
    # + id - Internal ID of the deposit application, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDepositApplication(string id, netsuite:DepositApplication payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("depositApplication", id, payload, options);
    }

    # Creates the deposit application with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the deposit application, with or without the `eid:` prefix
    # + payload - Fields of the deposit application
    # + options - Options of the request
    # + return - The ID and URL of the deposit application if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDepositApplication(string externalId, netsuite:DepositApplication payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("depositApplication", externalId, payload, options);
    }

    # Deletes a deposit application.
    #
    # + id - Internal ID of the deposit application, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDepositApplication(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("depositApplication", id);
    }

    # Gets a customer refund.
    #
    # + id - Internal ID of the customer refund, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer refund, or a `netsuite:Error`
    remote isolated function getCustomerRefund(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerRefund|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerRefund", id, queries);
        netsuite:CustomerRefund|error value = result.cloneWithType();
        return value is error ? conversionError("customer refund", value) : value;
    }

    # Lists customer refunds. Each item carries the `id` and `links` of a customer refund.
    #
    # + queries - Filter and paging options
    # + return - A page of customer refunds, or a `netsuite:Error`
    remote isolated function listCustomerRefunds(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerRefund", queries);
    }

    # Creates a customer refund.
    #
    # + payload - Fields of the customer refund
    # + options - Options of the request
    # + return - The ID and URL of the new customer refund, or a `netsuite:Error`
    remote isolated function createCustomerRefund(netsuite:CustomerRefund payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerRefund", payload, options);
    }

    # Updates the given fields of a customer refund.
    #
    # + id - Internal ID of the customer refund, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerRefund(string id, netsuite:CustomerRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerRefund", id, payload, options);
    }

    # Creates the customer refund with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer refund, with or without the `eid:` prefix
    # + payload - Fields of the customer refund
    # + options - Options of the request
    # + return - The ID and URL of the customer refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerRefund(string externalId, netsuite:CustomerRefund payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerRefund", externalId, payload, options);
    }

    # Deletes a customer refund.
    #
    # + id - Internal ID of the customer refund, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerRefund(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerRefund", id);
    }

    # Gets a credit memo.
    #
    # + id - Internal ID of the credit memo, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The credit memo, or a `netsuite:Error`
    remote isolated function getCreditMemo(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CreditMemo|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("creditMemo", id, queries);
        netsuite:CreditMemo|error value = result.cloneWithType();
        return value is error ? conversionError("credit memo", value) : value;
    }

    # Lists credit memos. Each item carries the `id` and `links` of a credit memo.
    #
    # + queries - Filter and paging options
    # + return - A page of credit memos, or a `netsuite:Error`
    remote isolated function listCreditMemos(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("creditMemo", queries);
    }

    # Creates a credit memo.
    #
    # + payload - Fields of the credit memo
    # + options - Options of the request
    # + return - The ID and URL of the new credit memo, or a `netsuite:Error`
    remote isolated function createCreditMemo(netsuite:CreditMemo payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("creditMemo", payload, options);
    }

    # Updates the given fields of a credit memo.
    #
    # + id - Internal ID of the credit memo, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCreditMemo(string id, netsuite:CreditMemo payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("creditMemo", id, payload, options);
    }

    # Creates the credit memo with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the credit memo, with or without the `eid:` prefix
    # + payload - Fields of the credit memo
    # + options - Options of the request
    # + return - The ID and URL of the credit memo if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCreditMemo(string externalId, netsuite:CreditMemo payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("creditMemo", externalId, payload, options);
    }

    # Deletes a credit memo.
    #
    # + id - Internal ID of the credit memo, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCreditMemo(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("creditMemo", id);
    }

    # Creates a customer refund from a credit memo.
    #
    # + id - Internal ID of the credit memo, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer refund
    # + options - Options of the request
    # + return - The ID and URL of the new customer refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformCreditMemoToCustomerRefund(string id, netsuite:CustomerRefund payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("creditMemo", id, "customerRefund", payload, options);
    }

    # Gets a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The return authorization, or a `netsuite:Error`
    remote isolated function getReturnAuthorization(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ReturnAuthorization|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("returnAuthorization", id, queries);
        netsuite:ReturnAuthorization|error value = result.cloneWithType();
        return value is error ? conversionError("return authorization", value) : value;
    }

    # Lists return authorizations. Each item carries the `id` and `links` of a return authorization.
    #
    # + queries - Filter and paging options
    # + return - A page of return authorizations, or a `netsuite:Error`
    remote isolated function listReturnAuthorizations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("returnAuthorization", queries);
    }

    # Creates a return authorization.
    #
    # + payload - Fields of the return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new return authorization, or a `netsuite:Error`
    remote isolated function createReturnAuthorization(netsuite:ReturnAuthorization payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("returnAuthorization", payload, options);
    }

    # Updates the given fields of a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateReturnAuthorization(string id, netsuite:ReturnAuthorization payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("returnAuthorization", id, payload, options);
    }

    # Creates the return authorization with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the return authorization, with or without the `eid:` prefix
    # + payload - Fields of the return authorization
    # + options - Options of the request
    # + return - The ID and URL of the return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertReturnAuthorization(string externalId, netsuite:ReturnAuthorization payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("returnAuthorization", externalId, payload, options);
    }

    # Deletes a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteReturnAuthorization(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("returnAuthorization", id);
    }

    # Creates a cash refund from a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash refund
    # + options - Options of the request
    # + return - The ID and URL of the new cash refund if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformReturnAuthorizationToCashRefund(string id, netsuite:CashRefund payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("returnAuthorization", id, "cashRefund", payload, options);
    }

    # Creates a credit memo from a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new credit memo
    # + options - Options of the request
    # + return - The ID and URL of the new credit memo if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformReturnAuthorizationToCreditMemo(string id, netsuite:CreditMemo payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("returnAuthorization", id, "creditMemo", payload, options);
    }

    # Creates an item receipt from a return authorization.
    #
    # + id - Internal ID of the return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item receipt
    # + options - Options of the request
    # + return - The ID and URL of the new item receipt if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformReturnAuthorizationToItemReceipt(string id, netsuite:ItemReceipt payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("returnAuthorization", id, "itemReceipt", payload, options);
    }

    # Gets a customer category.
    #
    # + id - Internal ID of the customer category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer category, or a `netsuite:Error`
    remote isolated function getCustomerCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerCategory", id, queries);
        netsuite:CustomerCategory|error value = result.cloneWithType();
        return value is error ? conversionError("customer category", value) : value;
    }

    # Lists customer categories. Each item carries the `id` and `links` of a customer category.
    #
    # + queries - Filter and paging options
    # + return - A page of customer categories, or a `netsuite:Error`
    remote isolated function listCustomerCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerCategory", queries);
    }

    # Creates a customer category.
    #
    # + payload - Fields of the customer category
    # + options - Options of the request
    # + return - The ID and URL of the new customer category, or a `netsuite:Error`
    remote isolated function createCustomerCategory(netsuite:CustomerCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerCategory", payload, options);
    }

    # Updates the given fields of a customer category.
    #
    # + id - Internal ID of the customer category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerCategory(string id, netsuite:CustomerCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerCategory", id, payload, options);
    }

    # Creates the customer category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer category, with or without the `eid:` prefix
    # + payload - Fields of the customer category
    # + options - Options of the request
    # + return - The ID and URL of the customer category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerCategory(string externalId, netsuite:CustomerCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerCategory", externalId, payload, options);
    }

    # Deletes a customer category.
    #
    # + id - Internal ID of the customer category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerCategory", id);
    }

    # Gets a customer status.
    #
    # + id - Internal ID of the customer status, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer status, or a `netsuite:Error`
    remote isolated function getCustomerStatus(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerStatus|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerStatus", id, queries);
        netsuite:CustomerStatus|error value = result.cloneWithType();
        return value is error ? conversionError("customer status", value) : value;
    }

    # Lists customer statuses. Each item carries the `id` and `links` of a customer status.
    #
    # + queries - Filter and paging options
    # + return - A page of customer statuses, or a `netsuite:Error`
    remote isolated function listCustomerStatuses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerStatus", queries);
    }

    # Creates a customer status.
    #
    # + payload - Fields of the customer status
    # + options - Options of the request
    # + return - The ID and URL of the new customer status, or a `netsuite:Error`
    remote isolated function createCustomerStatus(netsuite:CustomerStatus payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerStatus", payload, options);
    }

    # Updates the given fields of a customer status.
    #
    # + id - Internal ID of the customer status, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerStatus(string id, netsuite:CustomerStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerStatus", id, payload, options);
    }

    # Creates the customer status with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer status, with or without the `eid:` prefix
    # + payload - Fields of the customer status
    # + options - Options of the request
    # + return - The ID and URL of the customer status if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerStatus(string externalId, netsuite:CustomerStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerStatus", externalId, payload, options);
    }

    # Deletes a customer status.
    #
    # + id - Internal ID of the customer status, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerStatus(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerStatus", id);
    }

    # Gets a customer message.
    #
    # + id - Internal ID of the customer message, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer message, or a `netsuite:Error`
    remote isolated function getCustomerMessage(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerMessage|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerMessage", id, queries);
        netsuite:CustomerMessage|error value = result.cloneWithType();
        return value is error ? conversionError("customer message", value) : value;
    }

    # Lists customer messages. Each item carries the `id` and `links` of a customer message.
    #
    # + queries - Filter and paging options
    # + return - A page of customer messages, or a `netsuite:Error`
    remote isolated function listCustomerMessages(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerMessage", queries);
    }

    # Creates a customer message.
    #
    # + payload - Fields of the customer message
    # + options - Options of the request
    # + return - The ID and URL of the new customer message, or a `netsuite:Error`
    remote isolated function createCustomerMessage(netsuite:CustomerMessage payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerMessage", payload, options);
    }

    # Updates the given fields of a customer message.
    #
    # + id - Internal ID of the customer message, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerMessage(string id, netsuite:CustomerMessage payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerMessage", id, payload, options);
    }

    # Creates the customer message with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer message, with or without the `eid:` prefix
    # + payload - Fields of the customer message
    # + options - Options of the request
    # + return - The ID and URL of the customer message if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerMessage(string externalId, netsuite:CustomerMessage payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerMessage", externalId, payload, options);
    }

    # Deletes a customer message.
    #
    # + id - Internal ID of the customer message, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerMessage(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerMessage", id);
    }

    # Gets a customer subsidiary relationship.
    #
    # + id - Internal ID of the customer subsidiary relationship, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer subsidiary relationship, or a `netsuite:Error`
    remote isolated function getCustomerSubsidiaryRelationship(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerSubsidiaryRelationship|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerSubsidiaryRelationship", id, queries);
        netsuite:CustomerSubsidiaryRelationship|error value = result.cloneWithType();
        return value is error ? conversionError("customer subsidiary relationship", value) : value;
    }

    # Lists customer subsidiary relationships. Each item carries the `id` and `links` of a customer subsidiary relationship.
    #
    # + queries - Filter and paging options
    # + return - A page of customer subsidiary relationships, or a `netsuite:Error`
    remote isolated function listCustomerSubsidiaryRelationships(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerSubsidiaryRelationship", queries);
    }

    # Creates a customer subsidiary relationship.
    #
    # + payload - Fields of the customer subsidiary relationship
    # + options - Options of the request
    # + return - The ID and URL of the new customer subsidiary relationship, or a `netsuite:Error`
    remote isolated function createCustomerSubsidiaryRelationship(netsuite:CustomerSubsidiaryRelationship payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("customerSubsidiaryRelationship", payload, options);
    }

    # Updates the given fields of a customer subsidiary relationship.
    #
    # + id - Internal ID of the customer subsidiary relationship, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerSubsidiaryRelationship(string id, netsuite:CustomerSubsidiaryRelationship payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerSubsidiaryRelationship", id, payload, options);
    }

    # Creates the customer subsidiary relationship with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer subsidiary relationship, with or without the `eid:` prefix
    # + payload - Fields of the customer subsidiary relationship
    # + options - Options of the request
    # + return - The ID and URL of the customer subsidiary relationship if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerSubsidiaryRelationship(string externalId, netsuite:CustomerSubsidiaryRelationship payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerSubsidiaryRelationship", externalId, payload, options);
    }

    # Deletes a customer subsidiary relationship.
    #
    # + id - Internal ID of the customer subsidiary relationship, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCustomerSubsidiaryRelationship(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("customerSubsidiaryRelationship", id);
    }

    # Gets a customer health overview.
    #
    # + id - Internal ID of the customer health overview, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer health overview, or a `netsuite:Error`
    remote isolated function getCustomerHealthOverview(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerHealthOverview|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerHealthOverview", id, queries);
        netsuite:CustomerHealthOverview|error value = result.cloneWithType();
        return value is error ? conversionError("customer health overview", value) : value;
    }

    # Lists customer health overviews. Each item carries the `id` and `links` of a customer health overview.
    #
    # + queries - Filter and paging options
    # + return - A page of customer health overviews, or a `netsuite:Error`
    remote isolated function listCustomerHealthOverviews(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerHealthOverview", queries);
    }

    # Updates the given fields of a customer health overview.
    #
    # + id - Internal ID of the customer health overview, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerHealthOverview(string id, netsuite:CustomerHealthOverview payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerHealthOverview", id, payload, options);
    }

    # Creates the customer health overview with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer health overview, with or without the `eid:` prefix
    # + payload - Fields of the customer health overview
    # + options - Options of the request
    # + return - The ID and URL of the customer health overview if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerHealthOverview(string externalId, netsuite:CustomerHealthOverview payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerHealthOverview", externalId, payload, options);
    }

    # Gets a customer health score.
    #
    # + id - Internal ID of the customer health score, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The customer health score, or a `netsuite:Error`
    remote isolated function getCustomerHealthScore(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CustomerHealthScore|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("customerHealthScore", id, queries);
        netsuite:CustomerHealthScore|error value = result.cloneWithType();
        return value is error ? conversionError("customer health score", value) : value;
    }

    # Lists customer health scores. Each item carries the `id` and `links` of a customer health score.
    #
    # + queries - Filter and paging options
    # + return - A page of customer health scores, or a `netsuite:Error`
    remote isolated function listCustomerHealthScores(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("customerHealthScore", queries);
    }

    # Updates the given fields of a customer health score.
    #
    # + id - Internal ID of the customer health score, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCustomerHealthScore(string id, netsuite:CustomerHealthScore payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("customerHealthScore", id, payload, options);
    }

    # Creates the customer health score with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the customer health score, with or without the `eid:` prefix
    # + payload - Fields of the customer health score
    # + options - Options of the request
    # + return - The ID and URL of the customer health score if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCustomerHealthScore(string externalId, netsuite:CustomerHealthScore payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("customerHealthScore", externalId, payload, options);
    }

    # Gets a contact category.
    #
    # + id - Internal ID of the contact category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The contact category, or a `netsuite:Error`
    remote isolated function getContactCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ContactCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("contactCategory", id, queries);
        netsuite:ContactCategory|error value = result.cloneWithType();
        return value is error ? conversionError("contact category", value) : value;
    }

    # Lists contact categories. Each item carries the `id` and `links` of a contact category.
    #
    # + queries - Filter and paging options
    # + return - A page of contact categories, or a `netsuite:Error`
    remote isolated function listContactCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("contactCategory", queries);
    }

    # Creates a contact category.
    #
    # + payload - Fields of the contact category
    # + options - Options of the request
    # + return - The ID and URL of the new contact category, or a `netsuite:Error`
    remote isolated function createContactCategory(netsuite:ContactCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("contactCategory", payload, options);
    }

    # Updates the given fields of a contact category.
    #
    # + id - Internal ID of the contact category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateContactCategory(string id, netsuite:ContactCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("contactCategory", id, payload, options);
    }

    # Creates the contact category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the contact category, with or without the `eid:` prefix
    # + payload - Fields of the contact category
    # + options - Options of the request
    # + return - The ID and URL of the contact category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertContactCategory(string externalId, netsuite:ContactCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("contactCategory", externalId, payload, options);
    }

    # Deletes a contact category.
    #
    # + id - Internal ID of the contact category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteContactCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("contactCategory", id);
    }

    # Gets a contact role.
    #
    # + id - Internal ID of the contact role, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The contact role, or a `netsuite:Error`
    remote isolated function getContactRole(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ContactRole|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("contactRole", id, queries);
        netsuite:ContactRole|error value = result.cloneWithType();
        return value is error ? conversionError("contact role", value) : value;
    }

    # Lists contact roles. Each item carries the `id` and `links` of a contact role.
    #
    # + queries - Filter and paging options
    # + return - A page of contact roles, or a `netsuite:Error`
    remote isolated function listContactRoles(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("contactRole", queries);
    }

    # Creates a contact role.
    #
    # + payload - Fields of the contact role
    # + options - Options of the request
    # + return - The ID and URL of the new contact role, or a `netsuite:Error`
    remote isolated function createContactRole(netsuite:ContactRole payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("contactRole", payload, options);
    }

    # Updates the given fields of a contact role.
    #
    # + id - Internal ID of the contact role, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateContactRole(string id, netsuite:ContactRole payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("contactRole", id, payload, options);
    }

    # Creates the contact role with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the contact role, with or without the `eid:` prefix
    # + payload - Fields of the contact role
    # + options - Options of the request
    # + return - The ID and URL of the contact role if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertContactRole(string externalId, netsuite:ContactRole payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("contactRole", externalId, payload, options);
    }

    # Deletes a contact role.
    #
    # + id - Internal ID of the contact role, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteContactRole(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("contactRole", id);
    }

    # Gets a partner.
    #
    # + id - Internal ID of the partner, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The partner, or a `netsuite:Error`
    remote isolated function getPartner(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Partner|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("partner", id, queries);
        netsuite:Partner|error value = result.cloneWithType();
        return value is error ? conversionError("partner", value) : value;
    }

    # Lists partners. Each item carries the `id` and `links` of a partner.
    #
    # + queries - Filter and paging options
    # + return - A page of partners, or a `netsuite:Error`
    remote isolated function listPartners(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("partner", queries);
    }

    # Creates a partner.
    #
    # + payload - Fields of the partner
    # + options - Options of the request
    # + return - The ID and URL of the new partner, or a `netsuite:Error`
    remote isolated function createPartner(netsuite:Partner payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("partner", payload, options);
    }

    # Updates the given fields of a partner.
    #
    # + id - Internal ID of the partner, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePartner(string id, netsuite:Partner payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("partner", id, payload, options);
    }

    # Creates the partner with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the partner, with or without the `eid:` prefix
    # + payload - Fields of the partner
    # + options - Options of the request
    # + return - The ID and URL of the partner if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPartner(string externalId, netsuite:Partner payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("partner", externalId, payload, options);
    }

    # Deletes a partner.
    #
    # + id - Internal ID of the partner, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePartner(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("partner", id);
    }

    # Gets a partner category.
    #
    # + id - Internal ID of the partner category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The partner category, or a `netsuite:Error`
    remote isolated function getPartnerCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PartnerCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("partnerCategory", id, queries);
        netsuite:PartnerCategory|error value = result.cloneWithType();
        return value is error ? conversionError("partner category", value) : value;
    }

    # Lists partner categories. Each item carries the `id` and `links` of a partner category.
    #
    # + queries - Filter and paging options
    # + return - A page of partner categories, or a `netsuite:Error`
    remote isolated function listPartnerCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("partnerCategory", queries);
    }

    # Creates a partner category.
    #
    # + payload - Fields of the partner category
    # + options - Options of the request
    # + return - The ID and URL of the new partner category, or a `netsuite:Error`
    remote isolated function createPartnerCategory(netsuite:PartnerCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("partnerCategory", payload, options);
    }

    # Updates the given fields of a partner category.
    #
    # + id - Internal ID of the partner category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePartnerCategory(string id, netsuite:PartnerCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("partnerCategory", id, payload, options);
    }

    # Creates the partner category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the partner category, with or without the `eid:` prefix
    # + payload - Fields of the partner category
    # + options - Options of the request
    # + return - The ID and URL of the partner category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPartnerCategory(string externalId, netsuite:PartnerCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("partnerCategory", externalId, payload, options);
    }

    # Deletes a partner category.
    #
    # + id - Internal ID of the partner category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePartnerCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("partnerCategory", id);
    }

    # Gets a competitor.
    #
    # + id - Internal ID of the competitor, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The competitor, or a `netsuite:Error`
    remote isolated function getCompetitor(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Competitor|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("competitor", id, queries);
        netsuite:Competitor|error value = result.cloneWithType();
        return value is error ? conversionError("competitor", value) : value;
    }

    # Lists competitors. Each item carries the `id` and `links` of a competitor.
    #
    # + queries - Filter and paging options
    # + return - A page of competitors, or a `netsuite:Error`
    remote isolated function listCompetitors(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("competitor", queries);
    }

    # Creates a competitor.
    #
    # + payload - Fields of the competitor
    # + options - Options of the request
    # + return - The ID and URL of the new competitor, or a `netsuite:Error`
    remote isolated function createCompetitor(netsuite:Competitor payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("competitor", payload, options);
    }

    # Updates the given fields of a competitor.
    #
    # + id - Internal ID of the competitor, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCompetitor(string id, netsuite:Competitor payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("competitor", id, payload, options);
    }

    # Creates the competitor with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the competitor, with or without the `eid:` prefix
    # + payload - Fields of the competitor
    # + options - Options of the request
    # + return - The ID and URL of the competitor if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCompetitor(string externalId, netsuite:Competitor payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("competitor", externalId, payload, options);
    }

    # Deletes a competitor.
    #
    # + id - Internal ID of the competitor, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCompetitor(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("competitor", id);
    }

    # Gets a lead source.
    #
    # + id - Internal ID of the lead source, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The lead source, or a `netsuite:Error`
    remote isolated function getLeadSource(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:LeadSource|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("leadSource", id, queries);
        netsuite:LeadSource|error value = result.cloneWithType();
        return value is error ? conversionError("lead source", value) : value;
    }

    # Lists lead sources. Each item carries the `id` and `links` of a lead source.
    #
    # + queries - Filter and paging options
    # + return - A page of lead sources, or a `netsuite:Error`
    remote isolated function listLeadSources(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("leadSource", queries);
    }

    # Creates a lead source.
    #
    # + payload - Fields of the lead source
    # + options - Options of the request
    # + return - The ID and URL of the new lead source, or a `netsuite:Error`
    remote isolated function createLeadSource(netsuite:LeadSource payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("leadSource", payload, options);
    }

    # Updates the given fields of a lead source.
    #
    # + id - Internal ID of the lead source, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateLeadSource(string id, netsuite:LeadSource payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("leadSource", id, payload, options);
    }

    # Creates the lead source with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the lead source, with or without the `eid:` prefix
    # + payload - Fields of the lead source
    # + options - Options of the request
    # + return - The ID and URL of the lead source if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertLeadSource(string externalId, netsuite:LeadSource payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("leadSource", externalId, payload, options);
    }

    # Deletes a lead source.
    #
    # + id - Internal ID of the lead source, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteLeadSource(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("leadSource", id);
    }

    # Gets a sales role.
    #
    # + id - Internal ID of the sales role, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales role, or a `netsuite:Error`
    remote isolated function getSalesRole(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesRole|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesRole", id, queries);
        netsuite:SalesRole|error value = result.cloneWithType();
        return value is error ? conversionError("sales role", value) : value;
    }

    # Lists sales roles. Each item carries the `id` and `links` of a sales role.
    #
    # + queries - Filter and paging options
    # + return - A page of sales roles, or a `netsuite:Error`
    remote isolated function listSalesRoles(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("salesRole", queries);
    }

    # Creates a sales role.
    #
    # + payload - Fields of the sales role
    # + options - Options of the request
    # + return - The ID and URL of the new sales role, or a `netsuite:Error`
    remote isolated function createSalesRole(netsuite:SalesRole payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesRole", payload, options);
    }

    # Updates the given fields of a sales role.
    #
    # + id - Internal ID of the sales role, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesRole(string id, netsuite:SalesRole payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesRole", id, payload, options);
    }

    # Creates the sales role with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales role, with or without the `eid:` prefix
    # + payload - Fields of the sales role
    # + options - Options of the request
    # + return - The ID and URL of the sales role if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesRole(string externalId, netsuite:SalesRole payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesRole", externalId, payload, options);
    }

    # Deletes a sales role.
    #
    # + id - Internal ID of the sales role, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesRole(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesRole", id);
    }

    # Gets a win loss reason.
    #
    # + id - Internal ID of the win loss reason, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The win loss reason, or a `netsuite:Error`
    remote isolated function getWinLossReason(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WinLossReason|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("winLossReason", id, queries);
        netsuite:WinLossReason|error value = result.cloneWithType();
        return value is error ? conversionError("win loss reason", value) : value;
    }

    # Lists win loss reasons. Each item carries the `id` and `links` of a win loss reason.
    #
    # + queries - Filter and paging options
    # + return - A page of win loss reasons, or a `netsuite:Error`
    remote isolated function listWinLossReasons(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("winLossReason", queries);
    }

    # Creates a win loss reason.
    #
    # + payload - Fields of the win loss reason
    # + options - Options of the request
    # + return - The ID and URL of the new win loss reason, or a `netsuite:Error`
    remote isolated function createWinLossReason(netsuite:WinLossReason payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("winLossReason", payload, options);
    }

    # Updates the given fields of a win loss reason.
    #
    # + id - Internal ID of the win loss reason, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWinLossReason(string id, netsuite:WinLossReason payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("winLossReason", id, payload, options);
    }

    # Creates the win loss reason with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the win loss reason, with or without the `eid:` prefix
    # + payload - Fields of the win loss reason
    # + options - Options of the request
    # + return - The ID and URL of the win loss reason if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWinLossReason(string externalId, netsuite:WinLossReason payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("winLossReason", externalId, payload, options);
    }

    # Deletes a win loss reason.
    #
    # + id - Internal ID of the win loss reason, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWinLossReason(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("winLossReason", id);
    }

    # Gets a promotion code.
    #
    # + id - Internal ID of the promotion code, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The promotion code, or a `netsuite:Error`
    remote isolated function getPromotionCode(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PromotionCode|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("promotionCode", id, queries);
        netsuite:PromotionCode|error value = result.cloneWithType();
        return value is error ? conversionError("promotion code", value) : value;
    }

    # Lists promotion codes. Each item carries the `id` and `links` of a promotion code.
    #
    # + queries - Filter and paging options
    # + return - A page of promotion codes, or a `netsuite:Error`
    remote isolated function listPromotionCodes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("promotionCode", queries);
    }

    # Creates a promotion code.
    #
    # + payload - Fields of the promotion code
    # + options - Options of the request
    # + return - The ID and URL of the new promotion code, or a `netsuite:Error`
    remote isolated function createPromotionCode(netsuite:PromotionCode payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("promotionCode", payload, options);
    }

    # Updates the given fields of a promotion code.
    #
    # + id - Internal ID of the promotion code, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePromotionCode(string id, netsuite:PromotionCode payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("promotionCode", id, payload, options);
    }

    # Creates the promotion code with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the promotion code, with or without the `eid:` prefix
    # + payload - Fields of the promotion code
    # + options - Options of the request
    # + return - The ID and URL of the promotion code if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPromotionCode(string externalId, netsuite:PromotionCode payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("promotionCode", externalId, payload, options);
    }

    # Deletes a promotion code.
    #
    # + id - Internal ID of the promotion code, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePromotionCode(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("promotionCode", id);
    }

    # Gets a coupon code.
    #
    # + id - Internal ID of the coupon code, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The coupon code, or a `netsuite:Error`
    remote isolated function getCouponCode(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CouponCode|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("couponCode", id, queries);
        netsuite:CouponCode|error value = result.cloneWithType();
        return value is error ? conversionError("coupon code", value) : value;
    }

    # Lists coupon codes. Each item carries the `id` and `links` of a coupon code.
    #
    # + queries - Filter and paging options
    # + return - A page of coupon codes, or a `netsuite:Error`
    remote isolated function listCouponCodes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("couponCode", queries);
    }

    # Creates a coupon code.
    #
    # + payload - Fields of the coupon code
    # + options - Options of the request
    # + return - The ID and URL of the new coupon code, or a `netsuite:Error`
    remote isolated function createCouponCode(netsuite:CouponCode payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("couponCode", payload, options);
    }

    # Updates the given fields of a coupon code.
    #
    # + id - Internal ID of the coupon code, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCouponCode(string id, netsuite:CouponCode payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("couponCode", id, payload, options);
    }

    # Creates the coupon code with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the coupon code, with or without the `eid:` prefix
    # + payload - Fields of the coupon code
    # + options - Options of the request
    # + return - The ID and URL of the coupon code if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCouponCode(string externalId, netsuite:CouponCode payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("couponCode", externalId, payload, options);
    }

    # Deletes a coupon code.
    #
    # + id - Internal ID of the coupon code, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCouponCode(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("couponCode", id);
    }

    # Gets a sales price rule.
    #
    # + id - Internal ID of the sales price rule, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales price rule, or a `netsuite:Error`
    remote isolated function getSalesPriceRule(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesPriceRule|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesPriceRule", id, queries);
        netsuite:SalesPriceRule|error value = result.cloneWithType();
        return value is error ? conversionError("sales price rule", value) : value;
    }

    # Lists sales price rules. Each item carries the `id` and `links` of a sales price rule.
    #
    # + queries - Filter and paging options
    # + return - A page of sales price rules, or a `netsuite:Error`
    remote isolated function listSalesPriceRules(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("salesPriceRule", queries);
    }

    # Creates a sales price rule.
    #
    # + payload - Fields of the sales price rule
    # + options - Options of the request
    # + return - The ID and URL of the new sales price rule, or a `netsuite:Error`
    remote isolated function createSalesPriceRule(netsuite:SalesPriceRule payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesPriceRule", payload, options);
    }

    # Updates the given fields of a sales price rule.
    #
    # + id - Internal ID of the sales price rule, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesPriceRule(string id, netsuite:SalesPriceRule payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesPriceRule", id, payload, options);
    }

    # Creates the sales price rule with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales price rule, with or without the `eid:` prefix
    # + payload - Fields of the sales price rule
    # + options - Options of the request
    # + return - The ID and URL of the sales price rule if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesPriceRule(string externalId, netsuite:SalesPriceRule payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesPriceRule", externalId, payload, options);
    }

    # Deletes a sales price rule.
    #
    # + id - Internal ID of the sales price rule, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesPriceRule(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesPriceRule", id);
    }

    # Gets a sales price rule entry.
    #
    # + id - Internal ID of the sales price rule entry, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales price rule entry, or a `netsuite:Error`
    remote isolated function getSalesPriceRuleEntry(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesPriceRuleEntry|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesPriceRuleEntry", id, queries);
        netsuite:SalesPriceRuleEntry|error value = result.cloneWithType();
        return value is error ? conversionError("sales price rule entry", value) : value;
    }

    # Lists sales price rule entries. Each item carries the `id` and `links` of a sales price rule entry.
    #
    # + queries - Filter and paging options
    # + return - A page of sales price rule entries, or a `netsuite:Error`
    remote isolated function listSalesPriceRuleEntries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("salesPriceRuleEntry", queries);
    }

    # Creates a sales price rule entry.
    #
    # + payload - Fields of the sales price rule entry
    # + options - Options of the request
    # + return - The ID and URL of the new sales price rule entry, or a `netsuite:Error`
    remote isolated function createSalesPriceRuleEntry(netsuite:SalesPriceRuleEntry payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesPriceRuleEntry", payload, options);
    }

    # Updates the given fields of a sales price rule entry.
    #
    # + id - Internal ID of the sales price rule entry, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesPriceRuleEntry(string id, netsuite:SalesPriceRuleEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesPriceRuleEntry", id, payload, options);
    }

    # Creates the sales price rule entry with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales price rule entry, with or without the `eid:` prefix
    # + payload - Fields of the sales price rule entry
    # + options - Options of the request
    # + return - The ID and URL of the sales price rule entry if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesPriceRuleEntry(string externalId, netsuite:SalesPriceRuleEntry payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesPriceRuleEntry", externalId, payload, options);
    }

    # Deletes a sales price rule entry.
    #
    # + id - Internal ID of the sales price rule entry, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesPriceRuleEntry(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesPriceRuleEntry", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
