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

# Client of the Purchasing records of Oracle NetSuite, with typed operations: vendors, purchase orders, receipts, vendor bills, payments, credits and returns.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Purchasing", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor, or a `netsuite:Error`
    remote isolated function getVendor(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Vendor|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendor", id, queries);
        netsuite:Vendor|error value = result.cloneWithType();
        return value is error ? conversionError("vendor", value) : value;
    }

    # Lists vendors. Each item carries the `id` and `links` of a vendor.
    #
    # + queries - Filter and paging options
    # + return - A page of vendors, or a `netsuite:Error`
    remote isolated function listVendors(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendor", queries);
    }

    # Creates a vendor.
    #
    # + payload - Fields of the vendor
    # + options - Options of the request
    # + return - The ID and URL of the new vendor, or a `netsuite:Error`
    remote isolated function createVendor(netsuite:Vendor payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendor", payload, options);
    }

    # Updates the given fields of a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendor(string id, netsuite:Vendor payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendor", id, payload, options);
    }

    # Creates the vendor with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor, with or without the `eid:` prefix
    # + payload - Fields of the vendor
    # + options - Options of the request
    # + return - The ID and URL of the vendor if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendor(string externalId, netsuite:Vendor payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendor", externalId, payload, options);
    }

    # Deletes a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendor(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendor", id);
    }

    # Creates a customer from a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new customer
    # + options - Options of the request
    # + return - The ID and URL of the new customer if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorToCustomer(string id, netsuite:Customer payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendor", id, "customer", payload, options);
    }

    # Creates a purchase order from a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new purchase order
    # + options - Options of the request
    # + return - The ID and URL of the new purchase order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorToPurchaseOrder(string id, netsuite:PurchaseOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendor", id, "purchaseOrder", payload, options);
    }

    # Creates a vendor bill from a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor bill
    # + options - Options of the request
    # + return - The ID and URL of the new vendor bill if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorToVendorBill(string id, netsuite:VendorBill payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendor", id, "vendorBill", payload, options);
    }

    # Creates a vendor payment from a vendor.
    #
    # + id - Internal ID of the vendor, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor payment
    # + options - Options of the request
    # + return - The ID and URL of the new vendor payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorToVendorPayment(string id, netsuite:VendorPayment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendor", id, "vendorPayment", payload, options);
    }

    # Gets a vendor category.
    #
    # + id - Internal ID of the vendor category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor category, or a `netsuite:Error`
    remote isolated function getVendorCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorCategory", id, queries);
        netsuite:VendorCategory|error value = result.cloneWithType();
        return value is error ? conversionError("vendor category", value) : value;
    }

    # Lists vendor categories. Each item carries the `id` and `links` of a vendor category.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor categories, or a `netsuite:Error`
    remote isolated function listVendorCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorCategory", queries);
    }

    # Creates a vendor category.
    #
    # + payload - Fields of the vendor category
    # + options - Options of the request
    # + return - The ID and URL of the new vendor category, or a `netsuite:Error`
    remote isolated function createVendorCategory(netsuite:VendorCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorCategory", payload, options);
    }

    # Updates the given fields of a vendor category.
    #
    # + id - Internal ID of the vendor category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorCategory(string id, netsuite:VendorCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorCategory", id, payload, options);
    }

    # Creates the vendor category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor category, with or without the `eid:` prefix
    # + payload - Fields of the vendor category
    # + options - Options of the request
    # + return - The ID and URL of the vendor category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorCategory(string externalId, netsuite:VendorCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorCategory", externalId, payload, options);
    }

    # Deletes a vendor category.
    #
    # + id - Internal ID of the vendor category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorCategory", id);
    }

    # Gets a vendor subsidiary relationship.
    #
    # + id - Internal ID of the vendor subsidiary relationship, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor subsidiary relationship, or a `netsuite:Error`
    remote isolated function getVendorSubsidiaryRelationship(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorSubsidiaryRelationship|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorSubsidiaryRelationship", id, queries);
        netsuite:VendorSubsidiaryRelationship|error value = result.cloneWithType();
        return value is error ? conversionError("vendor subsidiary relationship", value) : value;
    }

    # Lists vendor subsidiary relationships. Each item carries the `id` and `links` of a vendor subsidiary relationship.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor subsidiary relationships, or a `netsuite:Error`
    remote isolated function listVendorSubsidiaryRelationships(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorSubsidiaryRelationship", queries);
    }

    # Creates a vendor subsidiary relationship.
    #
    # + payload - Fields of the vendor subsidiary relationship
    # + options - Options of the request
    # + return - The ID and URL of the new vendor subsidiary relationship, or a `netsuite:Error`
    remote isolated function createVendorSubsidiaryRelationship(netsuite:VendorSubsidiaryRelationship payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorSubsidiaryRelationship", payload, options);
    }

    # Updates the given fields of a vendor subsidiary relationship.
    #
    # + id - Internal ID of the vendor subsidiary relationship, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorSubsidiaryRelationship(string id, netsuite:VendorSubsidiaryRelationship payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorSubsidiaryRelationship", id, payload, options);
    }

    # Creates the vendor subsidiary relationship with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor subsidiary relationship, with or without the `eid:` prefix
    # + payload - Fields of the vendor subsidiary relationship
    # + options - Options of the request
    # + return - The ID and URL of the vendor subsidiary relationship if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorSubsidiaryRelationship(string externalId, netsuite:VendorSubsidiaryRelationship payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorSubsidiaryRelationship", externalId, payload, options);
    }

    # Deletes a vendor subsidiary relationship.
    #
    # + id - Internal ID of the vendor subsidiary relationship, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorSubsidiaryRelationship(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorSubsidiaryRelationship", id);
    }

    # Gets a purchase requisition.
    #
    # + id - Internal ID of the purchase requisition, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The purchase requisition, or a `netsuite:Error`
    remote isolated function getPurchaseRequisition(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PurchaseRequisition|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("purchaseRequisition", id, queries);
        netsuite:PurchaseRequisition|error value = result.cloneWithType();
        return value is error ? conversionError("purchase requisition", value) : value;
    }

    # Lists purchase requisitions. Each item carries the `id` and `links` of a purchase requisition.
    #
    # + queries - Filter and paging options
    # + return - A page of purchase requisitions, or a `netsuite:Error`
    remote isolated function listPurchaseRequisitions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("purchaseRequisition", queries);
    }

    # Creates a purchase requisition.
    #
    # + payload - Fields of the purchase requisition
    # + options - Options of the request
    # + return - The ID and URL of the new purchase requisition, or a `netsuite:Error`
    remote isolated function createPurchaseRequisition(netsuite:PurchaseRequisition payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("purchaseRequisition", payload, options);
    }

    # Updates the given fields of a purchase requisition.
    #
    # + id - Internal ID of the purchase requisition, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePurchaseRequisition(string id, netsuite:PurchaseRequisition payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("purchaseRequisition", id, payload, options);
    }

    # Creates the purchase requisition with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the purchase requisition, with or without the `eid:` prefix
    # + payload - Fields of the purchase requisition
    # + options - Options of the request
    # + return - The ID and URL of the purchase requisition if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPurchaseRequisition(string externalId, netsuite:PurchaseRequisition payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("purchaseRequisition", externalId, payload, options);
    }

    # Deletes a purchase requisition.
    #
    # + id - Internal ID of the purchase requisition, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePurchaseRequisition(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("purchaseRequisition", id);
    }

    # Creates a purchase order from a purchase requisition.
    #
    # + id - Internal ID of the purchase requisition, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new purchase order
    # + options - Options of the request
    # + return - The ID and URL of the new purchase order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformPurchaseRequisitionToPurchaseOrder(string id, netsuite:PurchaseOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("purchaseRequisition", id, "purchaseOrder", payload, options);
    }

    # Gets a purchase contract.
    #
    # + id - Internal ID of the purchase contract, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The purchase contract, or a `netsuite:Error`
    remote isolated function getPurchaseContract(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PurchaseContract|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("purchaseContract", id, queries);
        netsuite:PurchaseContract|error value = result.cloneWithType();
        return value is error ? conversionError("purchase contract", value) : value;
    }

    # Lists purchase contracts. Each item carries the `id` and `links` of a purchase contract.
    #
    # + queries - Filter and paging options
    # + return - A page of purchase contracts, or a `netsuite:Error`
    remote isolated function listPurchaseContracts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("purchaseContract", queries);
    }

    # Creates a purchase contract.
    #
    # + payload - Fields of the purchase contract
    # + options - Options of the request
    # + return - The ID and URL of the new purchase contract, or a `netsuite:Error`
    remote isolated function createPurchaseContract(netsuite:PurchaseContract payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("purchaseContract", payload, options);
    }

    # Updates the given fields of a purchase contract.
    #
    # + id - Internal ID of the purchase contract, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePurchaseContract(string id, netsuite:PurchaseContract payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("purchaseContract", id, payload, options);
    }

    # Creates the purchase contract with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the purchase contract, with or without the `eid:` prefix
    # + payload - Fields of the purchase contract
    # + options - Options of the request
    # + return - The ID and URL of the purchase contract if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPurchaseContract(string externalId, netsuite:PurchaseContract payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("purchaseContract", externalId, payload, options);
    }

    # Deletes a purchase contract.
    #
    # + id - Internal ID of the purchase contract, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePurchaseContract(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("purchaseContract", id);
    }

    # Gets a blanket purchase order.
    #
    # + id - Internal ID of the blanket purchase order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The blanket purchase order, or a `netsuite:Error`
    remote isolated function getBlanketPurchaseOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BlanketPurchaseOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("blanketPurchaseOrder", id, queries);
        netsuite:BlanketPurchaseOrder|error value = result.cloneWithType();
        return value is error ? conversionError("blanket purchase order", value) : value;
    }

    # Lists blanket purchase orders. Each item carries the `id` and `links` of a blanket purchase order.
    #
    # + queries - Filter and paging options
    # + return - A page of blanket purchase orders, or a `netsuite:Error`
    remote isolated function listBlanketPurchaseOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("blanketPurchaseOrder", queries);
    }

    # Creates a blanket purchase order.
    #
    # + payload - Fields of the blanket purchase order
    # + options - Options of the request
    # + return - The ID and URL of the new blanket purchase order, or a `netsuite:Error`
    remote isolated function createBlanketPurchaseOrder(netsuite:BlanketPurchaseOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("blanketPurchaseOrder", payload, options);
    }

    # Updates the given fields of a blanket purchase order.
    #
    # + id - Internal ID of the blanket purchase order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBlanketPurchaseOrder(string id, netsuite:BlanketPurchaseOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("blanketPurchaseOrder", id, payload, options);
    }

    # Creates the blanket purchase order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the blanket purchase order, with or without the `eid:` prefix
    # + payload - Fields of the blanket purchase order
    # + options - Options of the request
    # + return - The ID and URL of the blanket purchase order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBlanketPurchaseOrder(string externalId, netsuite:BlanketPurchaseOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("blanketPurchaseOrder", externalId, payload, options);
    }

    # Deletes a blanket purchase order.
    #
    # + id - Internal ID of the blanket purchase order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBlanketPurchaseOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("blanketPurchaseOrder", id);
    }

    # Gets a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The purchase order, or a `netsuite:Error`
    remote isolated function getPurchaseOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PurchaseOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("purchaseOrder", id, queries);
        netsuite:PurchaseOrder|error value = result.cloneWithType();
        return value is error ? conversionError("purchase order", value) : value;
    }

    # Lists purchase orders. Each item carries the `id` and `links` of a purchase order.
    #
    # + queries - Filter and paging options
    # + return - A page of purchase orders, or a `netsuite:Error`
    remote isolated function listPurchaseOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("purchaseOrder", queries);
    }

    # Creates a purchase order.
    #
    # + payload - Fields of the purchase order
    # + options - Options of the request
    # + return - The ID and URL of the new purchase order, or a `netsuite:Error`
    remote isolated function createPurchaseOrder(netsuite:PurchaseOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("purchaseOrder", payload, options);
    }

    # Updates the given fields of a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePurchaseOrder(string id, netsuite:PurchaseOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("purchaseOrder", id, payload, options);
    }

    # Creates the purchase order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the purchase order, with or without the `eid:` prefix
    # + payload - Fields of the purchase order
    # + options - Options of the request
    # + return - The ID and URL of the purchase order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPurchaseOrder(string externalId, netsuite:PurchaseOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("purchaseOrder", externalId, payload, options);
    }

    # Deletes a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePurchaseOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("purchaseOrder", id);
    }

    # Creates an item receipt from a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item receipt
    # + options - Options of the request
    # + return - The ID and URL of the new item receipt if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformPurchaseOrderToItemReceipt(string id, netsuite:ItemReceipt payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("purchaseOrder", id, "itemReceipt", payload, options);
    }

    # Creates a vendor bill from a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor bill
    # + options - Options of the request
    # + return - The ID and URL of the new vendor bill if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformPurchaseOrderToVendorBill(string id, netsuite:VendorBill payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("purchaseOrder", id, "vendorBill", payload, options);
    }

    # Creates a vendor return authorization from a purchase order.
    #
    # + id - Internal ID of the purchase order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new vendor return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformPurchaseOrderToVendorReturnAuthorization(string id, netsuite:VendorReturnAuthorization payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("purchaseOrder", id, "vendorReturnAuthorization", payload, options);
    }

    # Gets an inbound shipment.
    #
    # + id - Internal ID of the inbound shipment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inbound shipment, or a `netsuite:Error`
    remote isolated function getInboundShipment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InboundShipment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inboundShipment", id, queries);
        netsuite:InboundShipment|error value = result.cloneWithType();
        return value is error ? conversionError("inbound shipment", value) : value;
    }

    # Lists inbound shipments. Each item carries the `id` and `links` of an inbound shipment.
    #
    # + queries - Filter and paging options
    # + return - A page of inbound shipments, or a `netsuite:Error`
    remote isolated function listInboundShipments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inboundShipment", queries);
    }

    # Creates an inbound shipment.
    #
    # + payload - Fields of the inbound shipment
    # + options - Options of the request
    # + return - The ID and URL of the new inbound shipment, or a `netsuite:Error`
    remote isolated function createInboundShipment(netsuite:InboundShipment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inboundShipment", payload, options);
    }

    # Updates the given fields of an inbound shipment.
    #
    # + id - Internal ID of the inbound shipment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInboundShipment(string id, netsuite:InboundShipment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inboundShipment", id, payload, options);
    }

    # Creates the inbound shipment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inbound shipment, with or without the `eid:` prefix
    # + payload - Fields of the inbound shipment
    # + options - Options of the request
    # + return - The ID and URL of the inbound shipment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInboundShipment(string externalId, netsuite:InboundShipment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inboundShipment", externalId, payload, options);
    }

    # Deletes an inbound shipment.
    #
    # + id - Internal ID of the inbound shipment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInboundShipment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inboundShipment", id);
    }

    # Gets an item receipt.
    #
    # + id - Internal ID of the item receipt, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item receipt, or a `netsuite:Error`
    remote isolated function getItemReceipt(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemReceipt|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemReceipt", id, queries);
        netsuite:ItemReceipt|error value = result.cloneWithType();
        return value is error ? conversionError("item receipt", value) : value;
    }

    # Lists item receipts. Each item carries the `id` and `links` of an item receipt.
    #
    # + queries - Filter and paging options
    # + return - A page of item receipts, or a `netsuite:Error`
    remote isolated function listItemReceipts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemReceipt", queries);
    }

    # Creates an item receipt.
    #
    # + payload - Fields of the item receipt
    # + options - Options of the request
    # + return - The ID and URL of the new item receipt, or a `netsuite:Error`
    remote isolated function createItemReceipt(netsuite:ItemReceipt payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemReceipt", payload, options);
    }

    # Updates the given fields of an item receipt.
    #
    # + id - Internal ID of the item receipt, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemReceipt(string id, netsuite:ItemReceipt payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemReceipt", id, payload, options);
    }

    # Creates the item receipt with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item receipt, with or without the `eid:` prefix
    # + payload - Fields of the item receipt
    # + options - Options of the request
    # + return - The ID and URL of the item receipt if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemReceipt(string externalId, netsuite:ItemReceipt payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemReceipt", externalId, payload, options);
    }

    # Deletes an item receipt.
    #
    # + id - Internal ID of the item receipt, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemReceipt(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemReceipt", id);
    }

    # Gets a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor bill, or a `netsuite:Error`
    remote isolated function getVendorBill(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorBill|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorBill", id, queries);
        netsuite:VendorBill|error value = result.cloneWithType();
        return value is error ? conversionError("vendor bill", value) : value;
    }

    # Lists vendor bills. Each item carries the `id` and `links` of a vendor bill.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor bills, or a `netsuite:Error`
    remote isolated function listVendorBills(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorBill", queries);
    }

    # Creates a vendor bill.
    #
    # + payload - Fields of the vendor bill
    # + options - Options of the request
    # + return - The ID and URL of the new vendor bill, or a `netsuite:Error`
    remote isolated function createVendorBill(netsuite:VendorBill payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorBill", payload, options);
    }

    # Updates the given fields of a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorBill(string id, netsuite:VendorBill payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorBill", id, payload, options);
    }

    # Creates the vendor bill with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor bill, with or without the `eid:` prefix
    # + payload - Fields of the vendor bill
    # + options - Options of the request
    # + return - The ID and URL of the vendor bill if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorBill(string externalId, netsuite:VendorBill payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorBill", externalId, payload, options);
    }

    # Deletes a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorBill(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorBill", id);
    }

    # Creates a vendor credit from a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor credit
    # + options - Options of the request
    # + return - The ID and URL of the new vendor credit if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorBillToVendorCredit(string id, netsuite:VendorCredit payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorBill", id, "vendorCredit", payload, options);
    }

    # Creates a vendor payment from a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor payment
    # + options - Options of the request
    # + return - The ID and URL of the new vendor payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorBillToVendorPayment(string id, netsuite:VendorPayment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorBill", id, "vendorPayment", payload, options);
    }

    # Creates a vendor return authorization from a vendor bill.
    #
    # + id - Internal ID of the vendor bill, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new vendor return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorBillToVendorReturnAuthorization(string id, netsuite:VendorReturnAuthorization payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorBill", id, "vendorReturnAuthorization", payload, options);
    }

    # Gets a vendor payment.
    #
    # + id - Internal ID of the vendor payment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor payment, or a `netsuite:Error`
    remote isolated function getVendorPayment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorPayment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorPayment", id, queries);
        netsuite:VendorPayment|error value = result.cloneWithType();
        return value is error ? conversionError("vendor payment", value) : value;
    }

    # Lists vendor payments. Each item carries the `id` and `links` of a vendor payment.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor payments, or a `netsuite:Error`
    remote isolated function listVendorPayments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorPayment", queries);
    }

    # Creates a vendor payment.
    #
    # + payload - Fields of the vendor payment
    # + options - Options of the request
    # + return - The ID and URL of the new vendor payment, or a `netsuite:Error`
    remote isolated function createVendorPayment(netsuite:VendorPayment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorPayment", payload, options);
    }

    # Updates the given fields of a vendor payment.
    #
    # + id - Internal ID of the vendor payment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorPayment(string id, netsuite:VendorPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorPayment", id, payload, options);
    }

    # Creates the vendor payment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor payment, with or without the `eid:` prefix
    # + payload - Fields of the vendor payment
    # + options - Options of the request
    # + return - The ID and URL of the vendor payment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorPayment(string externalId, netsuite:VendorPayment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorPayment", externalId, payload, options);
    }

    # Deletes a vendor payment.
    #
    # + id - Internal ID of the vendor payment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorPayment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorPayment", id);
    }

    # Gets a vendor prepayment.
    #
    # + id - Internal ID of the vendor prepayment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor prepayment, or a `netsuite:Error`
    remote isolated function getVendorPrepayment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorPrepayment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorPrepayment", id, queries);
        netsuite:VendorPrepayment|error value = result.cloneWithType();
        return value is error ? conversionError("vendor prepayment", value) : value;
    }

    # Lists vendor prepayments. Each item carries the `id` and `links` of a vendor prepayment.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor prepayments, or a `netsuite:Error`
    remote isolated function listVendorPrepayments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorPrepayment", queries);
    }

    # Creates a vendor prepayment.
    #
    # + payload - Fields of the vendor prepayment
    # + options - Options of the request
    # + return - The ID and URL of the new vendor prepayment, or a `netsuite:Error`
    remote isolated function createVendorPrepayment(netsuite:VendorPrepayment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorPrepayment", payload, options);
    }

    # Updates the given fields of a vendor prepayment.
    #
    # + id - Internal ID of the vendor prepayment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorPrepayment(string id, netsuite:VendorPrepayment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorPrepayment", id, payload, options);
    }

    # Creates the vendor prepayment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor prepayment, with or without the `eid:` prefix
    # + payload - Fields of the vendor prepayment
    # + options - Options of the request
    # + return - The ID and URL of the vendor prepayment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorPrepayment(string externalId, netsuite:VendorPrepayment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorPrepayment", externalId, payload, options);
    }

    # Deletes a vendor prepayment.
    #
    # + id - Internal ID of the vendor prepayment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorPrepayment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorPrepayment", id);
    }

    # Creates a vendor prepayment application from a vendor prepayment.
    #
    # + id - Internal ID of the vendor prepayment, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor prepayment application
    # + options - Options of the request
    # + return - The ID and URL of the new vendor prepayment application if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorPrepaymentToVendorPrepaymentApplication(string id, netsuite:VendorPrepaymentApplication payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorPrepayment", id, "vendorPrepaymentApplication", payload, options);
    }

    # Gets a vendor prepayment application.
    #
    # + id - Internal ID of the vendor prepayment application, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor prepayment application, or a `netsuite:Error`
    remote isolated function getVendorPrepaymentApplication(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorPrepaymentApplication|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorPrepaymentApplication", id, queries);
        netsuite:VendorPrepaymentApplication|error value = result.cloneWithType();
        return value is error ? conversionError("vendor prepayment application", value) : value;
    }

    # Lists vendor prepayment applications. Each item carries the `id` and `links` of a vendor prepayment application.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor prepayment applications, or a `netsuite:Error`
    remote isolated function listVendorPrepaymentApplications(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorPrepaymentApplication", queries);
    }

    # Creates a vendor prepayment application.
    #
    # + payload - Fields of the vendor prepayment application
    # + options - Options of the request
    # + return - The ID and URL of the new vendor prepayment application, or a `netsuite:Error`
    remote isolated function createVendorPrepaymentApplication(netsuite:VendorPrepaymentApplication payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorPrepaymentApplication", payload, options);
    }

    # Updates the given fields of a vendor prepayment application.
    #
    # + id - Internal ID of the vendor prepayment application, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorPrepaymentApplication(string id, netsuite:VendorPrepaymentApplication payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorPrepaymentApplication", id, payload, options);
    }

    # Creates the vendor prepayment application with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor prepayment application, with or without the `eid:` prefix
    # + payload - Fields of the vendor prepayment application
    # + options - Options of the request
    # + return - The ID and URL of the vendor prepayment application if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorPrepaymentApplication(string externalId, netsuite:VendorPrepaymentApplication payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorPrepaymentApplication", externalId, payload, options);
    }

    # Deletes a vendor prepayment application.
    #
    # + id - Internal ID of the vendor prepayment application, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorPrepaymentApplication(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorPrepaymentApplication", id);
    }

    # Gets a vendor credit.
    #
    # + id - Internal ID of the vendor credit, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor credit, or a `netsuite:Error`
    remote isolated function getVendorCredit(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorCredit|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorCredit", id, queries);
        netsuite:VendorCredit|error value = result.cloneWithType();
        return value is error ? conversionError("vendor credit", value) : value;
    }

    # Lists vendor credits. Each item carries the `id` and `links` of a vendor credit.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor credits, or a `netsuite:Error`
    remote isolated function listVendorCredits(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorCredit", queries);
    }

    # Creates a vendor credit.
    #
    # + payload - Fields of the vendor credit
    # + options - Options of the request
    # + return - The ID and URL of the new vendor credit, or a `netsuite:Error`
    remote isolated function createVendorCredit(netsuite:VendorCredit payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorCredit", payload, options);
    }

    # Updates the given fields of a vendor credit.
    #
    # + id - Internal ID of the vendor credit, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorCredit(string id, netsuite:VendorCredit payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorCredit", id, payload, options);
    }

    # Creates the vendor credit with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor credit, with or without the `eid:` prefix
    # + payload - Fields of the vendor credit
    # + options - Options of the request
    # + return - The ID and URL of the vendor credit if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorCredit(string externalId, netsuite:VendorCredit payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorCredit", externalId, payload, options);
    }

    # Deletes a vendor credit.
    #
    # + id - Internal ID of the vendor credit, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorCredit(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorCredit", id);
    }

    # Gets a vendor return authorization.
    #
    # + id - Internal ID of the vendor return authorization, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The vendor return authorization, or a `netsuite:Error`
    remote isolated function getVendorReturnAuthorization(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:VendorReturnAuthorization|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("vendorReturnAuthorization", id, queries);
        netsuite:VendorReturnAuthorization|error value = result.cloneWithType();
        return value is error ? conversionError("vendor return authorization", value) : value;
    }

    # Lists vendor return authorizations. Each item carries the `id` and `links` of a vendor return authorization.
    #
    # + queries - Filter and paging options
    # + return - A page of vendor return authorizations, or a `netsuite:Error`
    remote isolated function listVendorReturnAuthorizations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("vendorReturnAuthorization", queries);
    }

    # Creates a vendor return authorization.
    #
    # + payload - Fields of the vendor return authorization
    # + options - Options of the request
    # + return - The ID and URL of the new vendor return authorization, or a `netsuite:Error`
    remote isolated function createVendorReturnAuthorization(netsuite:VendorReturnAuthorization payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("vendorReturnAuthorization", payload, options);
    }

    # Updates the given fields of a vendor return authorization.
    #
    # + id - Internal ID of the vendor return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateVendorReturnAuthorization(string id, netsuite:VendorReturnAuthorization payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("vendorReturnAuthorization", id, payload, options);
    }

    # Creates the vendor return authorization with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the vendor return authorization, with or without the `eid:` prefix
    # + payload - Fields of the vendor return authorization
    # + options - Options of the request
    # + return - The ID and URL of the vendor return authorization if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertVendorReturnAuthorization(string externalId, netsuite:VendorReturnAuthorization payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("vendorReturnAuthorization", externalId, payload, options);
    }

    # Deletes a vendor return authorization.
    #
    # + id - Internal ID of the vendor return authorization, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteVendorReturnAuthorization(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("vendorReturnAuthorization", id);
    }

    # Creates an item fulfillment from a vendor return authorization.
    #
    # + id - Internal ID of the vendor return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the new item fulfillment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorReturnAuthorizationToItemFulfillment(string id, netsuite:ItemFulfillment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorReturnAuthorization", id, "itemFulfillment", payload, options);
    }

    # Creates a vendor credit from a vendor return authorization.
    #
    # + id - Internal ID of the vendor return authorization, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new vendor credit
    # + options - Options of the request
    # + return - The ID and URL of the new vendor credit if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformVendorReturnAuthorizationToVendorCredit(string id, netsuite:VendorCredit payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("vendorReturnAuthorization", id, "vendorCredit", payload, options);
    }

    # Gets a payment run.
    #
    # + id - Internal ID of the payment run, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment run, or a `netsuite:Error`
    remote isolated function getPaymentRun(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentRun|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentRun", id, queries);
        netsuite:PaymentRun|error value = result.cloneWithType();
        return value is error ? conversionError("payment run", value) : value;
    }

    # Lists payment runs. Each item carries the `id` and `links` of a payment run.
    #
    # + queries - Filter and paging options
    # + return - A page of payment runs, or a `netsuite:Error`
    remote isolated function listPaymentRuns(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentRun", queries);
    }

    # Creates a payment run.
    #
    # + payload - Fields of the payment run
    # + options - Options of the request
    # + return - The ID and URL of the new payment run, or a `netsuite:Error`
    remote isolated function createPaymentRun(netsuite:PaymentRun payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentRun", payload, options);
    }

    # Updates the given fields of a payment run.
    #
    # + id - Internal ID of the payment run, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentRun(string id, netsuite:PaymentRun payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentRun", id, payload, options);
    }

    # Creates the payment run with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment run, with or without the `eid:` prefix
    # + payload - Fields of the payment run
    # + options - Options of the request
    # + return - The ID and URL of the payment run if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentRun(string externalId, netsuite:PaymentRun payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentRun", externalId, payload, options);
    }

    # Deletes a payment run.
    #
    # + id - Internal ID of the payment run, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentRun(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentRun", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
