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

# Client of the Inventory records of Oracle NetSuite, with typed operations: items, bins, stock adjustments, counts and transfers.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Inventory", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets an inventory item.
    #
    # + id - Internal ID of the inventory item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory item, or a `netsuite:Error`
    remote isolated function getInventoryItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryItem", id, queries);
        netsuite:InventoryItem|error value = result.cloneWithType();
        return value is error ? conversionError("inventory item", value) : value;
    }

    # Lists inventory items. Each item carries the `id` and `links` of an inventory item.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory items, or a `netsuite:Error`
    remote isolated function listInventoryItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryItem", queries);
    }

    # Creates an inventory item.
    #
    # + payload - Fields of the inventory item
    # + options - Options of the request
    # + return - The ID and URL of the new inventory item, or a `netsuite:Error`
    remote isolated function createInventoryItem(netsuite:InventoryItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryItem", payload, options);
    }

    # Updates the given fields of an inventory item.
    #
    # + id - Internal ID of the inventory item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryItem(string id, netsuite:InventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryItem", id, payload, options);
    }

    # Creates the inventory item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory item, with or without the `eid:` prefix
    # + payload - Fields of the inventory item
    # + options - Options of the request
    # + return - The ID and URL of the inventory item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryItem(string externalId, netsuite:InventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryItem", externalId, payload, options);
    }

    # Deletes an inventory item.
    #
    # + id - Internal ID of the inventory item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryItem", id);
    }

    # Gets a lot numbered inventory item.
    #
    # + id - Internal ID of the lot numbered inventory item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The lot numbered inventory item, or a `netsuite:Error`
    remote isolated function getLotNumberedInventoryItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:LotNumberedInventoryItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("lotNumberedInventoryItem", id, queries);
        netsuite:LotNumberedInventoryItem|error value = result.cloneWithType();
        return value is error ? conversionError("lot numbered inventory item", value) : value;
    }

    # Lists lot numbered inventory items. Each item carries the `id` and `links` of a lot numbered inventory item.
    #
    # + queries - Filter and paging options
    # + return - A page of lot numbered inventory items, or a `netsuite:Error`
    remote isolated function listLotNumberedInventoryItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("lotNumberedInventoryItem", queries);
    }

    # Creates a lot numbered inventory item.
    #
    # + payload - Fields of the lot numbered inventory item
    # + options - Options of the request
    # + return - The ID and URL of the new lot numbered inventory item, or a `netsuite:Error`
    remote isolated function createLotNumberedInventoryItem(netsuite:LotNumberedInventoryItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("lotNumberedInventoryItem", payload, options);
    }

    # Updates the given fields of a lot numbered inventory item.
    #
    # + id - Internal ID of the lot numbered inventory item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateLotNumberedInventoryItem(string id, netsuite:LotNumberedInventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("lotNumberedInventoryItem", id, payload, options);
    }

    # Creates the lot numbered inventory item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the lot numbered inventory item, with or without the `eid:` prefix
    # + payload - Fields of the lot numbered inventory item
    # + options - Options of the request
    # + return - The ID and URL of the lot numbered inventory item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertLotNumberedInventoryItem(string externalId, netsuite:LotNumberedInventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("lotNumberedInventoryItem", externalId, payload, options);
    }

    # Deletes a lot numbered inventory item.
    #
    # + id - Internal ID of the lot numbered inventory item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteLotNumberedInventoryItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("lotNumberedInventoryItem", id);
    }

    # Gets a serialized inventory item.
    #
    # + id - Internal ID of the serialized inventory item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The serialized inventory item, or a `netsuite:Error`
    remote isolated function getSerializedInventoryItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SerializedInventoryItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("serializedInventoryItem", id, queries);
        netsuite:SerializedInventoryItem|error value = result.cloneWithType();
        return value is error ? conversionError("serialized inventory item", value) : value;
    }

    # Lists serialized inventory items. Each item carries the `id` and `links` of a serialized inventory item.
    #
    # + queries - Filter and paging options
    # + return - A page of serialized inventory items, or a `netsuite:Error`
    remote isolated function listSerializedInventoryItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("serializedInventoryItem", queries);
    }

    # Creates a serialized inventory item.
    #
    # + payload - Fields of the serialized inventory item
    # + options - Options of the request
    # + return - The ID and URL of the new serialized inventory item, or a `netsuite:Error`
    remote isolated function createSerializedInventoryItem(netsuite:SerializedInventoryItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("serializedInventoryItem", payload, options);
    }

    # Updates the given fields of a serialized inventory item.
    #
    # + id - Internal ID of the serialized inventory item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSerializedInventoryItem(string id, netsuite:SerializedInventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("serializedInventoryItem", id, payload, options);
    }

    # Creates the serialized inventory item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the serialized inventory item, with or without the `eid:` prefix
    # + payload - Fields of the serialized inventory item
    # + options - Options of the request
    # + return - The ID and URL of the serialized inventory item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSerializedInventoryItem(string externalId, netsuite:SerializedInventoryItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("serializedInventoryItem", externalId, payload, options);
    }

    # Deletes a serialized inventory item.
    #
    # + id - Internal ID of the serialized inventory item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSerializedInventoryItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("serializedInventoryItem", id);
    }

    # Gets an assembly item.
    #
    # + id - Internal ID of the assembly item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The assembly item, or a `netsuite:Error`
    remote isolated function getAssemblyItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AssemblyItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("assemblyItem", id, queries);
        netsuite:AssemblyItem|error value = result.cloneWithType();
        return value is error ? conversionError("assembly item", value) : value;
    }

    # Lists assembly items. Each item carries the `id` and `links` of an assembly item.
    #
    # + queries - Filter and paging options
    # + return - A page of assembly items, or a `netsuite:Error`
    remote isolated function listAssemblyItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("assemblyItem", queries);
    }

    # Creates an assembly item.
    #
    # + payload - Fields of the assembly item
    # + options - Options of the request
    # + return - The ID and URL of the new assembly item, or a `netsuite:Error`
    remote isolated function createAssemblyItem(netsuite:AssemblyItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("assemblyItem", payload, options);
    }

    # Updates the given fields of an assembly item.
    #
    # + id - Internal ID of the assembly item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAssemblyItem(string id, netsuite:AssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("assemblyItem", id, payload, options);
    }

    # Creates the assembly item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the assembly item, with or without the `eid:` prefix
    # + payload - Fields of the assembly item
    # + options - Options of the request
    # + return - The ID and URL of the assembly item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAssemblyItem(string externalId, netsuite:AssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("assemblyItem", externalId, payload, options);
    }

    # Deletes an assembly item.
    #
    # + id - Internal ID of the assembly item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAssemblyItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("assemblyItem", id);
    }

    # Creates an assembly build from an assembly item.
    #
    # + id - Internal ID of the assembly item, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new assembly build
    # + options - Options of the request
    # + return - The ID and URL of the new assembly build if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformAssemblyItemToAssemblyBuild(string id, netsuite:AssemblyBuild payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("assemblyItem", id, "assemblyBuild", payload, options);
    }

    # Creates a work order from an assembly item.
    #
    # + id - Internal ID of the assembly item, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new work order
    # + options - Options of the request
    # + return - The ID and URL of the new work order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformAssemblyItemToWorkOrder(string id, netsuite:WorkOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("assemblyItem", id, "workOrder", payload, options);
    }

    # Gets a lot numbered assembly item.
    #
    # + id - Internal ID of the lot numbered assembly item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The lot numbered assembly item, or a `netsuite:Error`
    remote isolated function getLotNumberedAssemblyItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:LotNumberedAssemblyItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("lotNumberedAssemblyItem", id, queries);
        netsuite:LotNumberedAssemblyItem|error value = result.cloneWithType();
        return value is error ? conversionError("lot numbered assembly item", value) : value;
    }

    # Lists lot numbered assembly items. Each item carries the `id` and `links` of a lot numbered assembly item.
    #
    # + queries - Filter and paging options
    # + return - A page of lot numbered assembly items, or a `netsuite:Error`
    remote isolated function listLotNumberedAssemblyItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("lotNumberedAssemblyItem", queries);
    }

    # Creates a lot numbered assembly item.
    #
    # + payload - Fields of the lot numbered assembly item
    # + options - Options of the request
    # + return - The ID and URL of the new lot numbered assembly item, or a `netsuite:Error`
    remote isolated function createLotNumberedAssemblyItem(netsuite:LotNumberedAssemblyItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("lotNumberedAssemblyItem", payload, options);
    }

    # Updates the given fields of a lot numbered assembly item.
    #
    # + id - Internal ID of the lot numbered assembly item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateLotNumberedAssemblyItem(string id, netsuite:LotNumberedAssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("lotNumberedAssemblyItem", id, payload, options);
    }

    # Creates the lot numbered assembly item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the lot numbered assembly item, with or without the `eid:` prefix
    # + payload - Fields of the lot numbered assembly item
    # + options - Options of the request
    # + return - The ID and URL of the lot numbered assembly item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertLotNumberedAssemblyItem(string externalId, netsuite:LotNumberedAssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("lotNumberedAssemblyItem", externalId, payload, options);
    }

    # Deletes a lot numbered assembly item.
    #
    # + id - Internal ID of the lot numbered assembly item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteLotNumberedAssemblyItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("lotNumberedAssemblyItem", id);
    }

    # Gets a serialized assembly item.
    #
    # + id - Internal ID of the serialized assembly item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The serialized assembly item, or a `netsuite:Error`
    remote isolated function getSerializedAssemblyItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SerializedAssemblyItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("serializedAssemblyItem", id, queries);
        netsuite:SerializedAssemblyItem|error value = result.cloneWithType();
        return value is error ? conversionError("serialized assembly item", value) : value;
    }

    # Lists serialized assembly items. Each item carries the `id` and `links` of a serialized assembly item.
    #
    # + queries - Filter and paging options
    # + return - A page of serialized assembly items, or a `netsuite:Error`
    remote isolated function listSerializedAssemblyItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("serializedAssemblyItem", queries);
    }

    # Creates a serialized assembly item.
    #
    # + payload - Fields of the serialized assembly item
    # + options - Options of the request
    # + return - The ID and URL of the new serialized assembly item, or a `netsuite:Error`
    remote isolated function createSerializedAssemblyItem(netsuite:SerializedAssemblyItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("serializedAssemblyItem", payload, options);
    }

    # Updates the given fields of a serialized assembly item.
    #
    # + id - Internal ID of the serialized assembly item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSerializedAssemblyItem(string id, netsuite:SerializedAssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("serializedAssemblyItem", id, payload, options);
    }

    # Creates the serialized assembly item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the serialized assembly item, with or without the `eid:` prefix
    # + payload - Fields of the serialized assembly item
    # + options - Options of the request
    # + return - The ID and URL of the serialized assembly item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSerializedAssemblyItem(string externalId, netsuite:SerializedAssemblyItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("serializedAssemblyItem", externalId, payload, options);
    }

    # Deletes a serialized assembly item.
    #
    # + id - Internal ID of the serialized assembly item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSerializedAssemblyItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("serializedAssemblyItem", id);
    }

    # Gets a kit item.
    #
    # + id - Internal ID of the kit item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The kit item, or a `netsuite:Error`
    remote isolated function getKitItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:KitItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("kitItem", id, queries);
        netsuite:KitItem|error value = result.cloneWithType();
        return value is error ? conversionError("kit item", value) : value;
    }

    # Lists kit items. Each item carries the `id` and `links` of a kit item.
    #
    # + queries - Filter and paging options
    # + return - A page of kit items, or a `netsuite:Error`
    remote isolated function listKitItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("kitItem", queries);
    }

    # Creates a kit item.
    #
    # + payload - Fields of the kit item
    # + options - Options of the request
    # + return - The ID and URL of the new kit item, or a `netsuite:Error`
    remote isolated function createKitItem(netsuite:KitItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("kitItem", payload, options);
    }

    # Updates the given fields of a kit item.
    #
    # + id - Internal ID of the kit item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateKitItem(string id, netsuite:KitItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("kitItem", id, payload, options);
    }

    # Creates the kit item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the kit item, with or without the `eid:` prefix
    # + payload - Fields of the kit item
    # + options - Options of the request
    # + return - The ID and URL of the kit item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertKitItem(string externalId, netsuite:KitItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("kitItem", externalId, payload, options);
    }

    # Deletes a kit item.
    #
    # + id - Internal ID of the kit item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteKitItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("kitItem", id);
    }

    # Gets an item group.
    #
    # + id - Internal ID of the item group, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item group, or a `netsuite:Error`
    remote isolated function getItemGroup(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemGroup|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemGroup", id, queries);
        netsuite:ItemGroup|error value = result.cloneWithType();
        return value is error ? conversionError("item group", value) : value;
    }

    # Lists item groups. Each item carries the `id` and `links` of an item group.
    #
    # + queries - Filter and paging options
    # + return - A page of item groups, or a `netsuite:Error`
    remote isolated function listItemGroups(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemGroup", queries);
    }

    # Creates an item group.
    #
    # + payload - Fields of the item group
    # + options - Options of the request
    # + return - The ID and URL of the new item group, or a `netsuite:Error`
    remote isolated function createItemGroup(netsuite:ItemGroup payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemGroup", payload, options);
    }

    # Updates the given fields of an item group.
    #
    # + id - Internal ID of the item group, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemGroup(string id, netsuite:ItemGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemGroup", id, payload, options);
    }

    # Creates the item group with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item group, with or without the `eid:` prefix
    # + payload - Fields of the item group
    # + options - Options of the request
    # + return - The ID and URL of the item group if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemGroup(string externalId, netsuite:ItemGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemGroup", externalId, payload, options);
    }

    # Deletes an item group.
    #
    # + id - Internal ID of the item group, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemGroup(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemGroup", id);
    }

    # Gets a non inventory purchase item.
    #
    # + id - Internal ID of the non inventory purchase item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The non inventory purchase item, or a `netsuite:Error`
    remote isolated function getNonInventoryPurchaseItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:NonInventoryPurchaseItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("nonInventoryPurchaseItem", id, queries);
        netsuite:NonInventoryPurchaseItem|error value = result.cloneWithType();
        return value is error ? conversionError("non inventory purchase item", value) : value;
    }

    # Lists non inventory purchase items. Each item carries the `id` and `links` of a non inventory purchase item.
    #
    # + queries - Filter and paging options
    # + return - A page of non inventory purchase items, or a `netsuite:Error`
    remote isolated function listNonInventoryPurchaseItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("nonInventoryPurchaseItem", queries);
    }

    # Creates a non inventory purchase item.
    #
    # + payload - Fields of the non inventory purchase item
    # + options - Options of the request
    # + return - The ID and URL of the new non inventory purchase item, or a `netsuite:Error`
    remote isolated function createNonInventoryPurchaseItem(netsuite:NonInventoryPurchaseItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("nonInventoryPurchaseItem", payload, options);
    }

    # Updates the given fields of a non inventory purchase item.
    #
    # + id - Internal ID of the non inventory purchase item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateNonInventoryPurchaseItem(string id, netsuite:NonInventoryPurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("nonInventoryPurchaseItem", id, payload, options);
    }

    # Creates the non inventory purchase item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the non inventory purchase item, with or without the `eid:` prefix
    # + payload - Fields of the non inventory purchase item
    # + options - Options of the request
    # + return - The ID and URL of the non inventory purchase item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertNonInventoryPurchaseItem(string externalId, netsuite:NonInventoryPurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("nonInventoryPurchaseItem", externalId, payload, options);
    }

    # Deletes a non inventory purchase item.
    #
    # + id - Internal ID of the non inventory purchase item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteNonInventoryPurchaseItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("nonInventoryPurchaseItem", id);
    }

    # Gets a non inventory resale item.
    #
    # + id - Internal ID of the non inventory resale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The non inventory resale item, or a `netsuite:Error`
    remote isolated function getNonInventoryResaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:NonInventoryResaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("nonInventoryResaleItem", id, queries);
        netsuite:NonInventoryResaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("non inventory resale item", value) : value;
    }

    # Lists non inventory resale items. Each item carries the `id` and `links` of a non inventory resale item.
    #
    # + queries - Filter and paging options
    # + return - A page of non inventory resale items, or a `netsuite:Error`
    remote isolated function listNonInventoryResaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("nonInventoryResaleItem", queries);
    }

    # Creates a non inventory resale item.
    #
    # + payload - Fields of the non inventory resale item
    # + options - Options of the request
    # + return - The ID and URL of the new non inventory resale item, or a `netsuite:Error`
    remote isolated function createNonInventoryResaleItem(netsuite:NonInventoryResaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("nonInventoryResaleItem", payload, options);
    }

    # Updates the given fields of a non inventory resale item.
    #
    # + id - Internal ID of the non inventory resale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateNonInventoryResaleItem(string id, netsuite:NonInventoryResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("nonInventoryResaleItem", id, payload, options);
    }

    # Creates the non inventory resale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the non inventory resale item, with or without the `eid:` prefix
    # + payload - Fields of the non inventory resale item
    # + options - Options of the request
    # + return - The ID and URL of the non inventory resale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertNonInventoryResaleItem(string externalId, netsuite:NonInventoryResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("nonInventoryResaleItem", externalId, payload, options);
    }

    # Deletes a non inventory resale item.
    #
    # + id - Internal ID of the non inventory resale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteNonInventoryResaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("nonInventoryResaleItem", id);
    }

    # Gets a non inventory sale item.
    #
    # + id - Internal ID of the non inventory sale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The non inventory sale item, or a `netsuite:Error`
    remote isolated function getNonInventorySaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:NonInventorySaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("nonInventorySaleItem", id, queries);
        netsuite:NonInventorySaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("non inventory sale item", value) : value;
    }

    # Lists non inventory sale items. Each item carries the `id` and `links` of a non inventory sale item.
    #
    # + queries - Filter and paging options
    # + return - A page of non inventory sale items, or a `netsuite:Error`
    remote isolated function listNonInventorySaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("nonInventorySaleItem", queries);
    }

    # Creates a non inventory sale item.
    #
    # + payload - Fields of the non inventory sale item
    # + options - Options of the request
    # + return - The ID and URL of the new non inventory sale item, or a `netsuite:Error`
    remote isolated function createNonInventorySaleItem(netsuite:NonInventorySaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("nonInventorySaleItem", payload, options);
    }

    # Updates the given fields of a non inventory sale item.
    #
    # + id - Internal ID of the non inventory sale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateNonInventorySaleItem(string id, netsuite:NonInventorySaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("nonInventorySaleItem", id, payload, options);
    }

    # Creates the non inventory sale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the non inventory sale item, with or without the `eid:` prefix
    # + payload - Fields of the non inventory sale item
    # + options - Options of the request
    # + return - The ID and URL of the non inventory sale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertNonInventorySaleItem(string externalId, netsuite:NonInventorySaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("nonInventorySaleItem", externalId, payload, options);
    }

    # Deletes a non inventory sale item.
    #
    # + id - Internal ID of the non inventory sale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteNonInventorySaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("nonInventorySaleItem", id);
    }

    # Gets a service purchase item.
    #
    # + id - Internal ID of the service purchase item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The service purchase item, or a `netsuite:Error`
    remote isolated function getServicePurchaseItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ServicePurchaseItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("servicePurchaseItem", id, queries);
        netsuite:ServicePurchaseItem|error value = result.cloneWithType();
        return value is error ? conversionError("service purchase item", value) : value;
    }

    # Lists service purchase items. Each item carries the `id` and `links` of a service purchase item.
    #
    # + queries - Filter and paging options
    # + return - A page of service purchase items, or a `netsuite:Error`
    remote isolated function listServicePurchaseItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("servicePurchaseItem", queries);
    }

    # Creates a service purchase item.
    #
    # + payload - Fields of the service purchase item
    # + options - Options of the request
    # + return - The ID and URL of the new service purchase item, or a `netsuite:Error`
    remote isolated function createServicePurchaseItem(netsuite:ServicePurchaseItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("servicePurchaseItem", payload, options);
    }

    # Updates the given fields of a service purchase item.
    #
    # + id - Internal ID of the service purchase item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateServicePurchaseItem(string id, netsuite:ServicePurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("servicePurchaseItem", id, payload, options);
    }

    # Creates the service purchase item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the service purchase item, with or without the `eid:` prefix
    # + payload - Fields of the service purchase item
    # + options - Options of the request
    # + return - The ID and URL of the service purchase item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertServicePurchaseItem(string externalId, netsuite:ServicePurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("servicePurchaseItem", externalId, payload, options);
    }

    # Deletes a service purchase item.
    #
    # + id - Internal ID of the service purchase item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteServicePurchaseItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("servicePurchaseItem", id);
    }

    # Gets a service resale item.
    #
    # + id - Internal ID of the service resale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The service resale item, or a `netsuite:Error`
    remote isolated function getServiceResaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ServiceResaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("serviceResaleItem", id, queries);
        netsuite:ServiceResaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("service resale item", value) : value;
    }

    # Lists service resale items. Each item carries the `id` and `links` of a service resale item.
    #
    # + queries - Filter and paging options
    # + return - A page of service resale items, or a `netsuite:Error`
    remote isolated function listServiceResaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("serviceResaleItem", queries);
    }

    # Creates a service resale item.
    #
    # + payload - Fields of the service resale item
    # + options - Options of the request
    # + return - The ID and URL of the new service resale item, or a `netsuite:Error`
    remote isolated function createServiceResaleItem(netsuite:ServiceResaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("serviceResaleItem", payload, options);
    }

    # Updates the given fields of a service resale item.
    #
    # + id - Internal ID of the service resale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateServiceResaleItem(string id, netsuite:ServiceResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("serviceResaleItem", id, payload, options);
    }

    # Creates the service resale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the service resale item, with or without the `eid:` prefix
    # + payload - Fields of the service resale item
    # + options - Options of the request
    # + return - The ID and URL of the service resale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertServiceResaleItem(string externalId, netsuite:ServiceResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("serviceResaleItem", externalId, payload, options);
    }

    # Deletes a service resale item.
    #
    # + id - Internal ID of the service resale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteServiceResaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("serviceResaleItem", id);
    }

    # Gets a service sale item.
    #
    # + id - Internal ID of the service sale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The service sale item, or a `netsuite:Error`
    remote isolated function getServiceSaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ServiceSaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("serviceSaleItem", id, queries);
        netsuite:ServiceSaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("service sale item", value) : value;
    }

    # Lists service sale items. Each item carries the `id` and `links` of a service sale item.
    #
    # + queries - Filter and paging options
    # + return - A page of service sale items, or a `netsuite:Error`
    remote isolated function listServiceSaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("serviceSaleItem", queries);
    }

    # Creates a service sale item.
    #
    # + payload - Fields of the service sale item
    # + options - Options of the request
    # + return - The ID and URL of the new service sale item, or a `netsuite:Error`
    remote isolated function createServiceSaleItem(netsuite:ServiceSaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("serviceSaleItem", payload, options);
    }

    # Updates the given fields of a service sale item.
    #
    # + id - Internal ID of the service sale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateServiceSaleItem(string id, netsuite:ServiceSaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("serviceSaleItem", id, payload, options);
    }

    # Creates the service sale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the service sale item, with or without the `eid:` prefix
    # + payload - Fields of the service sale item
    # + options - Options of the request
    # + return - The ID and URL of the service sale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertServiceSaleItem(string externalId, netsuite:ServiceSaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("serviceSaleItem", externalId, payload, options);
    }

    # Deletes a service sale item.
    #
    # + id - Internal ID of the service sale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteServiceSaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("serviceSaleItem", id);
    }

    # Gets an other charge purchase item.
    #
    # + id - Internal ID of the other charge purchase item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The other charge purchase item, or a `netsuite:Error`
    remote isolated function getOtherChargePurchaseItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:OtherChargePurchaseItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("otherChargePurchaseItem", id, queries);
        netsuite:OtherChargePurchaseItem|error value = result.cloneWithType();
        return value is error ? conversionError("other charge purchase item", value) : value;
    }

    # Lists other charge purchase items. Each item carries the `id` and `links` of an other charge purchase item.
    #
    # + queries - Filter and paging options
    # + return - A page of other charge purchase items, or a `netsuite:Error`
    remote isolated function listOtherChargePurchaseItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("otherChargePurchaseItem", queries);
    }

    # Creates an other charge purchase item.
    #
    # + payload - Fields of the other charge purchase item
    # + options - Options of the request
    # + return - The ID and URL of the new other charge purchase item, or a `netsuite:Error`
    remote isolated function createOtherChargePurchaseItem(netsuite:OtherChargePurchaseItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("otherChargePurchaseItem", payload, options);
    }

    # Updates the given fields of an other charge purchase item.
    #
    # + id - Internal ID of the other charge purchase item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOtherChargePurchaseItem(string id, netsuite:OtherChargePurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("otherChargePurchaseItem", id, payload, options);
    }

    # Creates the other charge purchase item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the other charge purchase item, with or without the `eid:` prefix
    # + payload - Fields of the other charge purchase item
    # + options - Options of the request
    # + return - The ID and URL of the other charge purchase item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOtherChargePurchaseItem(string externalId, netsuite:OtherChargePurchaseItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("otherChargePurchaseItem", externalId, payload, options);
    }

    # Deletes an other charge purchase item.
    #
    # + id - Internal ID of the other charge purchase item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOtherChargePurchaseItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("otherChargePurchaseItem", id);
    }

    # Gets an other charge resale item.
    #
    # + id - Internal ID of the other charge resale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The other charge resale item, or a `netsuite:Error`
    remote isolated function getOtherChargeResaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:OtherChargeResaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("otherChargeResaleItem", id, queries);
        netsuite:OtherChargeResaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("other charge resale item", value) : value;
    }

    # Lists other charge resale items. Each item carries the `id` and `links` of an other charge resale item.
    #
    # + queries - Filter and paging options
    # + return - A page of other charge resale items, or a `netsuite:Error`
    remote isolated function listOtherChargeResaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("otherChargeResaleItem", queries);
    }

    # Creates an other charge resale item.
    #
    # + payload - Fields of the other charge resale item
    # + options - Options of the request
    # + return - The ID and URL of the new other charge resale item, or a `netsuite:Error`
    remote isolated function createOtherChargeResaleItem(netsuite:OtherChargeResaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("otherChargeResaleItem", payload, options);
    }

    # Updates the given fields of an other charge resale item.
    #
    # + id - Internal ID of the other charge resale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOtherChargeResaleItem(string id, netsuite:OtherChargeResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("otherChargeResaleItem", id, payload, options);
    }

    # Creates the other charge resale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the other charge resale item, with or without the `eid:` prefix
    # + payload - Fields of the other charge resale item
    # + options - Options of the request
    # + return - The ID and URL of the other charge resale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOtherChargeResaleItem(string externalId, netsuite:OtherChargeResaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("otherChargeResaleItem", externalId, payload, options);
    }

    # Deletes an other charge resale item.
    #
    # + id - Internal ID of the other charge resale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOtherChargeResaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("otherChargeResaleItem", id);
    }

    # Gets an other charge sale item.
    #
    # + id - Internal ID of the other charge sale item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The other charge sale item, or a `netsuite:Error`
    remote isolated function getOtherChargeSaleItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:OtherChargeSaleItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("otherChargeSaleItem", id, queries);
        netsuite:OtherChargeSaleItem|error value = result.cloneWithType();
        return value is error ? conversionError("other charge sale item", value) : value;
    }

    # Lists other charge sale items. Each item carries the `id` and `links` of an other charge sale item.
    #
    # + queries - Filter and paging options
    # + return - A page of other charge sale items, or a `netsuite:Error`
    remote isolated function listOtherChargeSaleItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("otherChargeSaleItem", queries);
    }

    # Creates an other charge sale item.
    #
    # + payload - Fields of the other charge sale item
    # + options - Options of the request
    # + return - The ID and URL of the new other charge sale item, or a `netsuite:Error`
    remote isolated function createOtherChargeSaleItem(netsuite:OtherChargeSaleItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("otherChargeSaleItem", payload, options);
    }

    # Updates the given fields of an other charge sale item.
    #
    # + id - Internal ID of the other charge sale item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateOtherChargeSaleItem(string id, netsuite:OtherChargeSaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("otherChargeSaleItem", id, payload, options);
    }

    # Creates the other charge sale item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the other charge sale item, with or without the `eid:` prefix
    # + payload - Fields of the other charge sale item
    # + options - Options of the request
    # + return - The ID and URL of the other charge sale item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertOtherChargeSaleItem(string externalId, netsuite:OtherChargeSaleItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("otherChargeSaleItem", externalId, payload, options);
    }

    # Deletes an other charge sale item.
    #
    # + id - Internal ID of the other charge sale item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteOtherChargeSaleItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("otherChargeSaleItem", id);
    }

    # Gets a description item.
    #
    # + id - Internal ID of the description item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The description item, or a `netsuite:Error`
    remote isolated function getDescriptionItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:DescriptionItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("descriptionItem", id, queries);
        netsuite:DescriptionItem|error value = result.cloneWithType();
        return value is error ? conversionError("description item", value) : value;
    }

    # Lists description items. Each item carries the `id` and `links` of a description item.
    #
    # + queries - Filter and paging options
    # + return - A page of description items, or a `netsuite:Error`
    remote isolated function listDescriptionItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("descriptionItem", queries);
    }

    # Creates a description item.
    #
    # + payload - Fields of the description item
    # + options - Options of the request
    # + return - The ID and URL of the new description item, or a `netsuite:Error`
    remote isolated function createDescriptionItem(netsuite:DescriptionItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("descriptionItem", payload, options);
    }

    # Updates the given fields of a description item.
    #
    # + id - Internal ID of the description item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDescriptionItem(string id, netsuite:DescriptionItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("descriptionItem", id, payload, options);
    }

    # Creates the description item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the description item, with or without the `eid:` prefix
    # + payload - Fields of the description item
    # + options - Options of the request
    # + return - The ID and URL of the description item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDescriptionItem(string externalId, netsuite:DescriptionItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("descriptionItem", externalId, payload, options);
    }

    # Deletes a description item.
    #
    # + id - Internal ID of the description item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDescriptionItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("descriptionItem", id);
    }

    # Gets a discount item.
    #
    # + id - Internal ID of the discount item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The discount item, or a `netsuite:Error`
    remote isolated function getDiscountItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:DiscountItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("discountItem", id, queries);
        netsuite:DiscountItem|error value = result.cloneWithType();
        return value is error ? conversionError("discount item", value) : value;
    }

    # Lists discount items. Each item carries the `id` and `links` of a discount item.
    #
    # + queries - Filter and paging options
    # + return - A page of discount items, or a `netsuite:Error`
    remote isolated function listDiscountItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("discountItem", queries);
    }

    # Creates a discount item.
    #
    # + payload - Fields of the discount item
    # + options - Options of the request
    # + return - The ID and URL of the new discount item, or a `netsuite:Error`
    remote isolated function createDiscountItem(netsuite:DiscountItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("discountItem", payload, options);
    }

    # Updates the given fields of a discount item.
    #
    # + id - Internal ID of the discount item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDiscountItem(string id, netsuite:DiscountItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("discountItem", id, payload, options);
    }

    # Creates the discount item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the discount item, with or without the `eid:` prefix
    # + payload - Fields of the discount item
    # + options - Options of the request
    # + return - The ID and URL of the discount item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDiscountItem(string externalId, netsuite:DiscountItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("discountItem", externalId, payload, options);
    }

    # Deletes a discount item.
    #
    # + id - Internal ID of the discount item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDiscountItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("discountItem", id);
    }

    # Gets a markup item.
    #
    # + id - Internal ID of the markup item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The markup item, or a `netsuite:Error`
    remote isolated function getMarkupItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:MarkupItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("markupItem", id, queries);
        netsuite:MarkupItem|error value = result.cloneWithType();
        return value is error ? conversionError("markup item", value) : value;
    }

    # Lists markup items. Each item carries the `id` and `links` of a markup item.
    #
    # + queries - Filter and paging options
    # + return - A page of markup items, or a `netsuite:Error`
    remote isolated function listMarkupItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("markupItem", queries);
    }

    # Creates a markup item.
    #
    # + payload - Fields of the markup item
    # + options - Options of the request
    # + return - The ID and URL of the new markup item, or a `netsuite:Error`
    remote isolated function createMarkupItem(netsuite:MarkupItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("markupItem", payload, options);
    }

    # Updates the given fields of a markup item.
    #
    # + id - Internal ID of the markup item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateMarkupItem(string id, netsuite:MarkupItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("markupItem", id, payload, options);
    }

    # Creates the markup item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the markup item, with or without the `eid:` prefix
    # + payload - Fields of the markup item
    # + options - Options of the request
    # + return - The ID and URL of the markup item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertMarkupItem(string externalId, netsuite:MarkupItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("markupItem", externalId, payload, options);
    }

    # Deletes a markup item.
    #
    # + id - Internal ID of the markup item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteMarkupItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("markupItem", id);
    }

    # Gets a payment item.
    #
    # + id - Internal ID of the payment item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The payment item, or a `netsuite:Error`
    remote isolated function getPaymentItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PaymentItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("paymentItem", id, queries);
        netsuite:PaymentItem|error value = result.cloneWithType();
        return value is error ? conversionError("payment item", value) : value;
    }

    # Lists payment items. Each item carries the `id` and `links` of a payment item.
    #
    # + queries - Filter and paging options
    # + return - A page of payment items, or a `netsuite:Error`
    remote isolated function listPaymentItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("paymentItem", queries);
    }

    # Creates a payment item.
    #
    # + payload - Fields of the payment item
    # + options - Options of the request
    # + return - The ID and URL of the new payment item, or a `netsuite:Error`
    remote isolated function createPaymentItem(netsuite:PaymentItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("paymentItem", payload, options);
    }

    # Updates the given fields of a payment item.
    #
    # + id - Internal ID of the payment item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePaymentItem(string id, netsuite:PaymentItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("paymentItem", id, payload, options);
    }

    # Creates the payment item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the payment item, with or without the `eid:` prefix
    # + payload - Fields of the payment item
    # + options - Options of the request
    # + return - The ID and URL of the payment item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPaymentItem(string externalId, netsuite:PaymentItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("paymentItem", externalId, payload, options);
    }

    # Deletes a payment item.
    #
    # + id - Internal ID of the payment item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePaymentItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("paymentItem", id);
    }

    # Gets a subtotal item.
    #
    # + id - Internal ID of the subtotal item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subtotal item, or a `netsuite:Error`
    remote isolated function getSubtotalItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SubtotalItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subtotalItem", id, queries);
        netsuite:SubtotalItem|error value = result.cloneWithType();
        return value is error ? conversionError("subtotal item", value) : value;
    }

    # Lists subtotal items. Each item carries the `id` and `links` of a subtotal item.
    #
    # + queries - Filter and paging options
    # + return - A page of subtotal items, or a `netsuite:Error`
    remote isolated function listSubtotalItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subtotalItem", queries);
    }

    # Creates a subtotal item.
    #
    # + payload - Fields of the subtotal item
    # + options - Options of the request
    # + return - The ID and URL of the new subtotal item, or a `netsuite:Error`
    remote isolated function createSubtotalItem(netsuite:SubtotalItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subtotalItem", payload, options);
    }

    # Updates the given fields of a subtotal item.
    #
    # + id - Internal ID of the subtotal item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubtotalItem(string id, netsuite:SubtotalItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subtotalItem", id, payload, options);
    }

    # Creates the subtotal item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subtotal item, with or without the `eid:` prefix
    # + payload - Fields of the subtotal item
    # + options - Options of the request
    # + return - The ID and URL of the subtotal item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubtotalItem(string externalId, netsuite:SubtotalItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subtotalItem", externalId, payload, options);
    }

    # Deletes a subtotal item.
    #
    # + id - Internal ID of the subtotal item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubtotalItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subtotalItem", id);
    }

    # Gets a download item.
    #
    # + id - Internal ID of the download item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The download item, or a `netsuite:Error`
    remote isolated function getDownloadItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:DownloadItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("downloadItem", id, queries);
        netsuite:DownloadItem|error value = result.cloneWithType();
        return value is error ? conversionError("download item", value) : value;
    }

    # Lists download items. Each item carries the `id` and `links` of a download item.
    #
    # + queries - Filter and paging options
    # + return - A page of download items, or a `netsuite:Error`
    remote isolated function listDownloadItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("downloadItem", queries);
    }

    # Creates a download item.
    #
    # + payload - Fields of the download item
    # + options - Options of the request
    # + return - The ID and URL of the new download item, or a `netsuite:Error`
    remote isolated function createDownloadItem(netsuite:DownloadItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("downloadItem", payload, options);
    }

    # Updates the given fields of a download item.
    #
    # + id - Internal ID of the download item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDownloadItem(string id, netsuite:DownloadItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("downloadItem", id, payload, options);
    }

    # Creates the download item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the download item, with or without the `eid:` prefix
    # + payload - Fields of the download item
    # + options - Options of the request
    # + return - The ID and URL of the download item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDownloadItem(string externalId, netsuite:DownloadItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("downloadItem", externalId, payload, options);
    }

    # Deletes a download item.
    #
    # + id - Internal ID of the download item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDownloadItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("downloadItem", id);
    }

    # Gets a gift certificate item.
    #
    # + id - Internal ID of the gift certificate item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The gift certificate item, or a `netsuite:Error`
    remote isolated function getGiftCertificateItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:GiftCertificateItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("giftCertificateItem", id, queries);
        netsuite:GiftCertificateItem|error value = result.cloneWithType();
        return value is error ? conversionError("gift certificate item", value) : value;
    }

    # Lists gift certificate items. Each item carries the `id` and `links` of a gift certificate item.
    #
    # + queries - Filter and paging options
    # + return - A page of gift certificate items, or a `netsuite:Error`
    remote isolated function listGiftCertificateItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("giftCertificateItem", queries);
    }

    # Creates a gift certificate item.
    #
    # + payload - Fields of the gift certificate item
    # + options - Options of the request
    # + return - The ID and URL of the new gift certificate item, or a `netsuite:Error`
    remote isolated function createGiftCertificateItem(netsuite:GiftCertificateItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("giftCertificateItem", payload, options);
    }

    # Updates the given fields of a gift certificate item.
    #
    # + id - Internal ID of the gift certificate item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGiftCertificateItem(string id, netsuite:GiftCertificateItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("giftCertificateItem", id, payload, options);
    }

    # Creates the gift certificate item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the gift certificate item, with or without the `eid:` prefix
    # + payload - Fields of the gift certificate item
    # + options - Options of the request
    # + return - The ID and URL of the gift certificate item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGiftCertificateItem(string externalId, netsuite:GiftCertificateItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("giftCertificateItem", externalId, payload, options);
    }

    # Deletes a gift certificate item.
    #
    # + id - Internal ID of the gift certificate item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteGiftCertificateItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("giftCertificateItem", id);
    }

    # Gets a gift certificate.
    #
    # + id - Internal ID of the gift certificate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The gift certificate, or a `netsuite:Error`
    remote isolated function getGiftCertificate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:GiftCertificate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("giftCertificate", id, queries);
        netsuite:GiftCertificate|error value = result.cloneWithType();
        return value is error ? conversionError("gift certificate", value) : value;
    }

    # Lists gift certificates. Each item carries the `id` and `links` of a gift certificate.
    #
    # + queries - Filter and paging options
    # + return - A page of gift certificates, or a `netsuite:Error`
    remote isolated function listGiftCertificates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("giftCertificate", queries);
    }

    # Updates the given fields of a gift certificate.
    #
    # + id - Internal ID of the gift certificate, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGiftCertificate(string id, netsuite:GiftCertificate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("giftCertificate", id, payload, options);
    }

    # Creates the gift certificate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the gift certificate, with or without the `eid:` prefix
    # + payload - Fields of the gift certificate
    # + options - Options of the request
    # + return - The ID and URL of the gift certificate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGiftCertificate(string externalId, netsuite:GiftCertificate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("giftCertificate", externalId, payload, options);
    }

    # Gets an item collection.
    #
    # + id - Internal ID of the item collection, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item collection, or a `netsuite:Error`
    remote isolated function getItemCollection(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemCollection|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemCollection", id, queries);
        netsuite:ItemCollection|error value = result.cloneWithType();
        return value is error ? conversionError("item collection", value) : value;
    }

    # Lists item collections. Each item carries the `id` and `links` of an item collection.
    #
    # + queries - Filter and paging options
    # + return - A page of item collections, or a `netsuite:Error`
    remote isolated function listItemCollections(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemCollection", queries);
    }

    # Creates an item collection.
    #
    # + payload - Fields of the item collection
    # + options - Options of the request
    # + return - The ID and URL of the new item collection, or a `netsuite:Error`
    remote isolated function createItemCollection(netsuite:ItemCollection payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemCollection", payload, options);
    }

    # Updates the given fields of an item collection.
    #
    # + id - Internal ID of the item collection, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemCollection(string id, netsuite:ItemCollection payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemCollection", id, payload, options);
    }

    # Creates the item collection with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item collection, with or without the `eid:` prefix
    # + payload - Fields of the item collection
    # + options - Options of the request
    # + return - The ID and URL of the item collection if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemCollection(string externalId, netsuite:ItemCollection payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemCollection", externalId, payload, options);
    }

    # Deletes an item collection.
    #
    # + id - Internal ID of the item collection, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemCollection(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemCollection", id);
    }

    # Gets an item revision.
    #
    # + id - Internal ID of the item revision, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item revision, or a `netsuite:Error`
    remote isolated function getItemRevision(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemRevision|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemRevision", id, queries);
        netsuite:ItemRevision|error value = result.cloneWithType();
        return value is error ? conversionError("item revision", value) : value;
    }

    # Lists item revisions. Each item carries the `id` and `links` of an item revision.
    #
    # + queries - Filter and paging options
    # + return - A page of item revisions, or a `netsuite:Error`
    remote isolated function listItemRevisions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemRevision", queries);
    }

    # Creates an item revision.
    #
    # + payload - Fields of the item revision
    # + options - Options of the request
    # + return - The ID and URL of the new item revision, or a `netsuite:Error`
    remote isolated function createItemRevision(netsuite:ItemRevision payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemRevision", payload, options);
    }

    # Updates the given fields of an item revision.
    #
    # + id - Internal ID of the item revision, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemRevision(string id, netsuite:ItemRevision payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemRevision", id, payload, options);
    }

    # Creates the item revision with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item revision, with or without the `eid:` prefix
    # + payload - Fields of the item revision
    # + options - Options of the request
    # + return - The ID and URL of the item revision if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemRevision(string externalId, netsuite:ItemRevision payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemRevision", externalId, payload, options);
    }

    # Deletes an item revision.
    #
    # + id - Internal ID of the item revision, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemRevision(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemRevision", id);
    }

    # Gets an units type.
    #
    # + id - Internal ID of the units type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The units type, or a `netsuite:Error`
    remote isolated function getUnitsType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:UnitsType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("unitsType", id, queries);
        netsuite:UnitsType|error value = result.cloneWithType();
        return value is error ? conversionError("units type", value) : value;
    }

    # Lists units types. Each item carries the `id` and `links` of an units type.
    #
    # + queries - Filter and paging options
    # + return - A page of units types, or a `netsuite:Error`
    remote isolated function listUnitsTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("unitsType", queries);
    }

    # Creates an units type.
    #
    # + payload - Fields of the units type
    # + options - Options of the request
    # + return - The ID and URL of the new units type, or a `netsuite:Error`
    remote isolated function createUnitsType(netsuite:UnitsType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("unitsType", payload, options);
    }

    # Updates the given fields of an units type.
    #
    # + id - Internal ID of the units type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateUnitsType(string id, netsuite:UnitsType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("unitsType", id, payload, options);
    }

    # Creates the units type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the units type, with or without the `eid:` prefix
    # + payload - Fields of the units type
    # + options - Options of the request
    # + return - The ID and URL of the units type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertUnitsType(string externalId, netsuite:UnitsType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("unitsType", externalId, payload, options);
    }

    # Deletes an units type.
    #
    # + id - Internal ID of the units type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteUnitsType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("unitsType", id);
    }

    # Gets a price level.
    #
    # + id - Internal ID of the price level, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The price level, or a `netsuite:Error`
    remote isolated function getPriceLevel(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PriceLevel|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("priceLevel", id, queries);
        netsuite:PriceLevel|error value = result.cloneWithType();
        return value is error ? conversionError("price level", value) : value;
    }

    # Lists price levels. Each item carries the `id` and `links` of a price level.
    #
    # + queries - Filter and paging options
    # + return - A page of price levels, or a `netsuite:Error`
    remote isolated function listPriceLevels(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("priceLevel", queries);
    }

    # Creates a price level.
    #
    # + payload - Fields of the price level
    # + options - Options of the request
    # + return - The ID and URL of the new price level, or a `netsuite:Error`
    remote isolated function createPriceLevel(netsuite:PriceLevel payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("priceLevel", payload, options);
    }

    # Updates the given fields of a price level.
    #
    # + id - Internal ID of the price level, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePriceLevel(string id, netsuite:PriceLevel payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("priceLevel", id, payload, options);
    }

    # Creates the price level with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the price level, with or without the `eid:` prefix
    # + payload - Fields of the price level
    # + options - Options of the request
    # + return - The ID and URL of the price level if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPriceLevel(string externalId, netsuite:PriceLevel payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("priceLevel", externalId, payload, options);
    }

    # Deletes a price level.
    #
    # + id - Internal ID of the price level, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePriceLevel(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("priceLevel", id);
    }

    # Gets a pricing group.
    #
    # + id - Internal ID of the pricing group, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The pricing group, or a `netsuite:Error`
    remote isolated function getPricingGroup(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PricingGroup|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("pricingGroup", id, queries);
        netsuite:PricingGroup|error value = result.cloneWithType();
        return value is error ? conversionError("pricing group", value) : value;
    }

    # Lists pricing groups. Each item carries the `id` and `links` of a pricing group.
    #
    # + queries - Filter and paging options
    # + return - A page of pricing groups, or a `netsuite:Error`
    remote isolated function listPricingGroups(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("pricingGroup", queries);
    }

    # Creates a pricing group.
    #
    # + payload - Fields of the pricing group
    # + options - Options of the request
    # + return - The ID and URL of the new pricing group, or a `netsuite:Error`
    remote isolated function createPricingGroup(netsuite:PricingGroup payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("pricingGroup", payload, options);
    }

    # Updates the given fields of a pricing group.
    #
    # + id - Internal ID of the pricing group, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePricingGroup(string id, netsuite:PricingGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("pricingGroup", id, payload, options);
    }

    # Creates the pricing group with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the pricing group, with or without the `eid:` prefix
    # + payload - Fields of the pricing group
    # + options - Options of the request
    # + return - The ID and URL of the pricing group if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPricingGroup(string externalId, netsuite:PricingGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("pricingGroup", externalId, payload, options);
    }

    # Deletes a pricing group.
    #
    # + id - Internal ID of the pricing group, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePricingGroup(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("pricingGroup", id);
    }

    # Gets a cost category.
    #
    # + id - Internal ID of the cost category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The cost category, or a `netsuite:Error`
    remote isolated function getCostCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CostCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("costCategory", id, queries);
        netsuite:CostCategory|error value = result.cloneWithType();
        return value is error ? conversionError("cost category", value) : value;
    }

    # Lists cost categories. Each item carries the `id` and `links` of a cost category.
    #
    # + queries - Filter and paging options
    # + return - A page of cost categories, or a `netsuite:Error`
    remote isolated function listCostCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("costCategory", queries);
    }

    # Creates a cost category.
    #
    # + payload - Fields of the cost category
    # + options - Options of the request
    # + return - The ID and URL of the new cost category, or a `netsuite:Error`
    remote isolated function createCostCategory(netsuite:CostCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("costCategory", payload, options);
    }

    # Updates the given fields of a cost category.
    #
    # + id - Internal ID of the cost category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCostCategory(string id, netsuite:CostCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("costCategory", id, payload, options);
    }

    # Creates the cost category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the cost category, with or without the `eid:` prefix
    # + payload - Fields of the cost category
    # + options - Options of the request
    # + return - The ID and URL of the cost category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCostCategory(string externalId, netsuite:CostCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("costCategory", externalId, payload, options);
    }

    # Deletes a cost category.
    #
    # + id - Internal ID of the cost category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCostCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("costCategory", id);
    }

    # Gets a merchandise hierarchy level.
    #
    # + id - Internal ID of the merchandise hierarchy level, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The merchandise hierarchy level, or a `netsuite:Error`
    remote isolated function getMerchandiseHierarchyLevel(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:MerchandiseHierarchyLevel|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("merchandiseHierarchyLevel", id, queries);
        netsuite:MerchandiseHierarchyLevel|error value = result.cloneWithType();
        return value is error ? conversionError("merchandise hierarchy level", value) : value;
    }

    # Lists merchandise hierarchy levels. Each item carries the `id` and `links` of a merchandise hierarchy level.
    #
    # + queries - Filter and paging options
    # + return - A page of merchandise hierarchy levels, or a `netsuite:Error`
    remote isolated function listMerchandiseHierarchyLevels(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("merchandiseHierarchyLevel", queries);
    }

    # Creates a merchandise hierarchy level.
    #
    # + payload - Fields of the merchandise hierarchy level
    # + options - Options of the request
    # + return - The ID and URL of the new merchandise hierarchy level, or a `netsuite:Error`
    remote isolated function createMerchandiseHierarchyLevel(netsuite:MerchandiseHierarchyLevel payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("merchandiseHierarchyLevel", payload, options);
    }

    # Updates the given fields of a merchandise hierarchy level.
    #
    # + id - Internal ID of the merchandise hierarchy level, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateMerchandiseHierarchyLevel(string id, netsuite:MerchandiseHierarchyLevel payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("merchandiseHierarchyLevel", id, payload, options);
    }

    # Creates the merchandise hierarchy level with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the merchandise hierarchy level, with or without the `eid:` prefix
    # + payload - Fields of the merchandise hierarchy level
    # + options - Options of the request
    # + return - The ID and URL of the merchandise hierarchy level if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertMerchandiseHierarchyLevel(string externalId, netsuite:MerchandiseHierarchyLevel payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("merchandiseHierarchyLevel", externalId, payload, options);
    }

    # Deletes a merchandise hierarchy level.
    #
    # + id - Internal ID of the merchandise hierarchy level, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteMerchandiseHierarchyLevel(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("merchandiseHierarchyLevel", id);
    }

    # Gets a merchandise hierarchy node.
    #
    # + id - Internal ID of the merchandise hierarchy node, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The merchandise hierarchy node, or a `netsuite:Error`
    remote isolated function getMerchandiseHierarchyNode(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:MerchandiseHierarchyNode|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("merchandiseHierarchyNode", id, queries);
        netsuite:MerchandiseHierarchyNode|error value = result.cloneWithType();
        return value is error ? conversionError("merchandise hierarchy node", value) : value;
    }

    # Lists merchandise hierarchy nodes. Each item carries the `id` and `links` of a merchandise hierarchy node.
    #
    # + queries - Filter and paging options
    # + return - A page of merchandise hierarchy nodes, or a `netsuite:Error`
    remote isolated function listMerchandiseHierarchyNodes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("merchandiseHierarchyNode", queries);
    }

    # Creates a merchandise hierarchy node.
    #
    # + payload - Fields of the merchandise hierarchy node
    # + options - Options of the request
    # + return - The ID and URL of the new merchandise hierarchy node, or a `netsuite:Error`
    remote isolated function createMerchandiseHierarchyNode(netsuite:MerchandiseHierarchyNode payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("merchandiseHierarchyNode", payload, options);
    }

    # Updates the given fields of a merchandise hierarchy node.
    #
    # + id - Internal ID of the merchandise hierarchy node, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateMerchandiseHierarchyNode(string id, netsuite:MerchandiseHierarchyNode payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("merchandiseHierarchyNode", id, payload, options);
    }

    # Creates the merchandise hierarchy node with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the merchandise hierarchy node, with or without the `eid:` prefix
    # + payload - Fields of the merchandise hierarchy node
    # + options - Options of the request
    # + return - The ID and URL of the merchandise hierarchy node if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertMerchandiseHierarchyNode(string externalId, netsuite:MerchandiseHierarchyNode payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("merchandiseHierarchyNode", externalId, payload, options);
    }

    # Deletes a merchandise hierarchy node.
    #
    # + id - Internal ID of the merchandise hierarchy node, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteMerchandiseHierarchyNode(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("merchandiseHierarchyNode", id);
    }

    # Gets a merchandise hierarchy version.
    #
    # + id - Internal ID of the merchandise hierarchy version, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The merchandise hierarchy version, or a `netsuite:Error`
    remote isolated function getMerchandiseHierarchyVersion(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:MerchandiseHierarchyVersion|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("merchandiseHierarchyVersion", id, queries);
        netsuite:MerchandiseHierarchyVersion|error value = result.cloneWithType();
        return value is error ? conversionError("merchandise hierarchy version", value) : value;
    }

    # Lists merchandise hierarchy versions. Each item carries the `id` and `links` of a merchandise hierarchy version.
    #
    # + queries - Filter and paging options
    # + return - A page of merchandise hierarchy versions, or a `netsuite:Error`
    remote isolated function listMerchandiseHierarchyVersions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("merchandiseHierarchyVersion", queries);
    }

    # Creates a merchandise hierarchy version.
    #
    # + payload - Fields of the merchandise hierarchy version
    # + options - Options of the request
    # + return - The ID and URL of the new merchandise hierarchy version, or a `netsuite:Error`
    remote isolated function createMerchandiseHierarchyVersion(netsuite:MerchandiseHierarchyVersion payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("merchandiseHierarchyVersion", payload, options);
    }

    # Updates the given fields of a merchandise hierarchy version.
    #
    # + id - Internal ID of the merchandise hierarchy version, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateMerchandiseHierarchyVersion(string id, netsuite:MerchandiseHierarchyVersion payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("merchandiseHierarchyVersion", id, payload, options);
    }

    # Creates the merchandise hierarchy version with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the merchandise hierarchy version, with or without the `eid:` prefix
    # + payload - Fields of the merchandise hierarchy version
    # + options - Options of the request
    # + return - The ID and URL of the merchandise hierarchy version if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertMerchandiseHierarchyVersion(string externalId, netsuite:MerchandiseHierarchyVersion payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("merchandiseHierarchyVersion", externalId, payload, options);
    }

    # Deletes a merchandise hierarchy version.
    #
    # + id - Internal ID of the merchandise hierarchy version, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteMerchandiseHierarchyVersion(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("merchandiseHierarchyVersion", id);
    }

    # Gets a commerce category.
    #
    # + id - Internal ID of the commerce category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The commerce category, or a `netsuite:Error`
    remote isolated function getCommerceCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CommerceCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("commerceCategory", id, queries);
        netsuite:CommerceCategory|error value = result.cloneWithType();
        return value is error ? conversionError("commerce category", value) : value;
    }

    # Lists commerce categories. Each item carries the `id` and `links` of a commerce category.
    #
    # + queries - Filter and paging options
    # + return - A page of commerce categories, or a `netsuite:Error`
    remote isolated function listCommerceCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("commerceCategory", queries);
    }

    # Creates a commerce category.
    #
    # + payload - Fields of the commerce category
    # + options - Options of the request
    # + return - The ID and URL of the new commerce category, or a `netsuite:Error`
    remote isolated function createCommerceCategory(netsuite:CommerceCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("commerceCategory", payload, options);
    }

    # Updates the given fields of a commerce category.
    #
    # + id - Internal ID of the commerce category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCommerceCategory(string id, netsuite:CommerceCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("commerceCategory", id, payload, options);
    }

    # Creates the commerce category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the commerce category, with or without the `eid:` prefix
    # + payload - Fields of the commerce category
    # + options - Options of the request
    # + return - The ID and URL of the commerce category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCommerceCategory(string externalId, netsuite:CommerceCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("commerceCategory", externalId, payload, options);
    }

    # Deletes a commerce category.
    #
    # + id - Internal ID of the commerce category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCommerceCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("commerceCategory", id);
    }

    # Gets a site category.
    #
    # + id - Internal ID of the site category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The site category, or a `netsuite:Error`
    remote isolated function getSiteCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SiteCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("siteCategory", id, queries);
        netsuite:SiteCategory|error value = result.cloneWithType();
        return value is error ? conversionError("site category", value) : value;
    }

    # Lists site categories. Each item carries the `id` and `links` of a site category.
    #
    # + queries - Filter and paging options
    # + return - A page of site categories, or a `netsuite:Error`
    remote isolated function listSiteCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("siteCategory", queries);
    }

    # Creates a site category.
    #
    # + payload - Fields of the site category
    # + options - Options of the request
    # + return - The ID and URL of the new site category, or a `netsuite:Error`
    remote isolated function createSiteCategory(netsuite:SiteCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("siteCategory", payload, options);
    }

    # Updates the given fields of a site category.
    #
    # + id - Internal ID of the site category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSiteCategory(string id, netsuite:SiteCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("siteCategory", id, payload, options);
    }

    # Creates the site category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the site category, with or without the `eid:` prefix
    # + payload - Fields of the site category
    # + options - Options of the request
    # + return - The ID and URL of the site category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSiteCategory(string externalId, netsuite:SiteCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("siteCategory", externalId, payload, options);
    }

    # Deletes a site category.
    #
    # + id - Internal ID of the site category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSiteCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("siteCategory", id);
    }

    # Gets a ship item.
    #
    # + id - Internal ID of the ship item, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The ship item, or a `netsuite:Error`
    remote isolated function getShipItem(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ShipItem|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("shipItem", id, queries);
        netsuite:ShipItem|error value = result.cloneWithType();
        return value is error ? conversionError("ship item", value) : value;
    }

    # Lists ship items. Each item carries the `id` and `links` of a ship item.
    #
    # + queries - Filter and paging options
    # + return - A page of ship items, or a `netsuite:Error`
    remote isolated function listShipItems(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("shipItem", queries);
    }

    # Creates a ship item.
    #
    # + payload - Fields of the ship item
    # + options - Options of the request
    # + return - The ID and URL of the new ship item, or a `netsuite:Error`
    remote isolated function createShipItem(netsuite:ShipItem payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("shipItem", payload, options);
    }

    # Updates the given fields of a ship item.
    #
    # + id - Internal ID of the ship item, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateShipItem(string id, netsuite:ShipItem payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("shipItem", id, payload, options);
    }

    # Creates the ship item with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the ship item, with or without the `eid:` prefix
    # + payload - Fields of the ship item
    # + options - Options of the request
    # + return - The ID and URL of the ship item if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertShipItem(string externalId, netsuite:ShipItem payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("shipItem", externalId, payload, options);
    }

    # Deletes a ship item.
    #
    # + id - Internal ID of the ship item, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteShipItem(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("shipItem", id);
    }

    # Gets a bin.
    #
    # + id - Internal ID of the bin, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bin, or a `netsuite:Error`
    remote isolated function getBin(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Bin|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bin", id, queries);
        netsuite:Bin|error value = result.cloneWithType();
        return value is error ? conversionError("bin", value) : value;
    }

    # Lists bins. Each item carries the `id` and `links` of a bin.
    #
    # + queries - Filter and paging options
    # + return - A page of bins, or a `netsuite:Error`
    remote isolated function listBins(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bin", queries);
    }

    # Creates a bin.
    #
    # + payload - Fields of the bin
    # + options - Options of the request
    # + return - The ID and URL of the new bin, or a `netsuite:Error`
    remote isolated function createBin(netsuite:Bin payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("bin", payload, options);
    }

    # Updates the given fields of a bin.
    #
    # + id - Internal ID of the bin, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBin(string id, netsuite:Bin payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("bin", id, payload, options);
    }

    # Creates the bin with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the bin, with or without the `eid:` prefix
    # + payload - Fields of the bin
    # + options - Options of the request
    # + return - The ID and URL of the bin if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBin(string externalId, netsuite:Bin payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("bin", externalId, payload, options);
    }

    # Deletes a bin.
    #
    # + id - Internal ID of the bin, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBin(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("bin", id);
    }

    # Gets a bin transfer.
    #
    # + id - Internal ID of the bin transfer, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bin transfer, or a `netsuite:Error`
    remote isolated function getBinTransfer(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BinTransfer|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("binTransfer", id, queries);
        netsuite:BinTransfer|error value = result.cloneWithType();
        return value is error ? conversionError("bin transfer", value) : value;
    }

    # Lists bin transfers. Each item carries the `id` and `links` of a bin transfer.
    #
    # + queries - Filter and paging options
    # + return - A page of bin transfers, or a `netsuite:Error`
    remote isolated function listBinTransfers(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("binTransfer", queries);
    }

    # Creates a bin transfer.
    #
    # + payload - Fields of the bin transfer
    # + options - Options of the request
    # + return - The ID and URL of the new bin transfer, or a `netsuite:Error`
    remote isolated function createBinTransfer(netsuite:BinTransfer payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("binTransfer", payload, options);
    }

    # Updates the given fields of a bin transfer.
    #
    # + id - Internal ID of the bin transfer, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBinTransfer(string id, netsuite:BinTransfer payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("binTransfer", id, payload, options);
    }

    # Creates the bin transfer with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the bin transfer, with or without the `eid:` prefix
    # + payload - Fields of the bin transfer
    # + options - Options of the request
    # + return - The ID and URL of the bin transfer if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBinTransfer(string externalId, netsuite:BinTransfer payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("binTransfer", externalId, payload, options);
    }

    # Deletes a bin transfer.
    #
    # + id - Internal ID of the bin transfer, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBinTransfer(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("binTransfer", id);
    }

    # Gets a bin worksheet.
    #
    # + id - Internal ID of the bin worksheet, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bin worksheet, or a `netsuite:Error`
    remote isolated function getBinWorksheet(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BinWorksheet|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("binWorksheet", id, queries);
        netsuite:BinWorksheet|error value = result.cloneWithType();
        return value is error ? conversionError("bin worksheet", value) : value;
    }

    # Lists bin worksheets. Each item carries the `id` and `links` of a bin worksheet.
    #
    # + queries - Filter and paging options
    # + return - A page of bin worksheets, or a `netsuite:Error`
    remote isolated function listBinWorksheets(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("binWorksheet", queries);
    }

    # Creates a bin worksheet.
    #
    # + payload - Fields of the bin worksheet
    # + options - Options of the request
    # + return - The ID and URL of the new bin worksheet, or a `netsuite:Error`
    remote isolated function createBinWorksheet(netsuite:BinWorksheet payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("binWorksheet", payload, options);
    }

    # Updates the given fields of a bin worksheet.
    #
    # + id - Internal ID of the bin worksheet, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBinWorksheet(string id, netsuite:BinWorksheet payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("binWorksheet", id, payload, options);
    }

    # Creates the bin worksheet with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the bin worksheet, with or without the `eid:` prefix
    # + payload - Fields of the bin worksheet
    # + options - Options of the request
    # + return - The ID and URL of the bin worksheet if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBinWorksheet(string externalId, netsuite:BinWorksheet payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("binWorksheet", externalId, payload, options);
    }

    # Deletes a bin worksheet.
    #
    # + id - Internal ID of the bin worksheet, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBinWorksheet(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("binWorksheet", id);
    }

    # Gets an inventory adjustment.
    #
    # + id - Internal ID of the inventory adjustment, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory adjustment, or a `netsuite:Error`
    remote isolated function getInventoryAdjustment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryAdjustment|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryAdjustment", id, queries);
        netsuite:InventoryAdjustment|error value = result.cloneWithType();
        return value is error ? conversionError("inventory adjustment", value) : value;
    }

    # Lists inventory adjustments. Each item carries the `id` and `links` of an inventory adjustment.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory adjustments, or a `netsuite:Error`
    remote isolated function listInventoryAdjustments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryAdjustment", queries);
    }

    # Creates an inventory adjustment.
    #
    # + payload - Fields of the inventory adjustment
    # + options - Options of the request
    # + return - The ID and URL of the new inventory adjustment, or a `netsuite:Error`
    remote isolated function createInventoryAdjustment(netsuite:InventoryAdjustment payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryAdjustment", payload, options);
    }

    # Updates the given fields of an inventory adjustment.
    #
    # + id - Internal ID of the inventory adjustment, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryAdjustment(string id, netsuite:InventoryAdjustment payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryAdjustment", id, payload, options);
    }

    # Creates the inventory adjustment with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory adjustment, with or without the `eid:` prefix
    # + payload - Fields of the inventory adjustment
    # + options - Options of the request
    # + return - The ID and URL of the inventory adjustment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryAdjustment(string externalId, netsuite:InventoryAdjustment payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryAdjustment", externalId, payload, options);
    }

    # Deletes an inventory adjustment.
    #
    # + id - Internal ID of the inventory adjustment, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryAdjustment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryAdjustment", id);
    }

    # Gets an inventory cost revaluation.
    #
    # + id - Internal ID of the inventory cost revaluation, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory cost revaluation, or a `netsuite:Error`
    remote isolated function getInventoryCostRevaluation(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryCostRevaluation|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryCostRevaluation", id, queries);
        netsuite:InventoryCostRevaluation|error value = result.cloneWithType();
        return value is error ? conversionError("inventory cost revaluation", value) : value;
    }

    # Lists inventory cost revaluations. Each item carries the `id` and `links` of an inventory cost revaluation.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory cost revaluations, or a `netsuite:Error`
    remote isolated function listInventoryCostRevaluations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryCostRevaluation", queries);
    }

    # Creates an inventory cost revaluation.
    #
    # + payload - Fields of the inventory cost revaluation
    # + options - Options of the request
    # + return - The ID and URL of the new inventory cost revaluation, or a `netsuite:Error`
    remote isolated function createInventoryCostRevaluation(netsuite:InventoryCostRevaluation payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryCostRevaluation", payload, options);
    }

    # Updates the given fields of an inventory cost revaluation.
    #
    # + id - Internal ID of the inventory cost revaluation, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryCostRevaluation(string id, netsuite:InventoryCostRevaluation payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryCostRevaluation", id, payload, options);
    }

    # Creates the inventory cost revaluation with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory cost revaluation, with or without the `eid:` prefix
    # + payload - Fields of the inventory cost revaluation
    # + options - Options of the request
    # + return - The ID and URL of the inventory cost revaluation if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryCostRevaluation(string externalId, netsuite:InventoryCostRevaluation payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryCostRevaluation", externalId, payload, options);
    }

    # Deletes an inventory cost revaluation.
    #
    # + id - Internal ID of the inventory cost revaluation, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryCostRevaluation(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryCostRevaluation", id);
    }

    # Gets an inventory count.
    #
    # + id - Internal ID of the inventory count, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory count, or a `netsuite:Error`
    remote isolated function getInventoryCount(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryCount|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryCount", id, queries);
        netsuite:InventoryCount|error value = result.cloneWithType();
        return value is error ? conversionError("inventory count", value) : value;
    }

    # Lists inventory counts. Each item carries the `id` and `links` of an inventory count.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory counts, or a `netsuite:Error`
    remote isolated function listInventoryCounts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryCount", queries);
    }

    # Creates an inventory count.
    #
    # + payload - Fields of the inventory count
    # + options - Options of the request
    # + return - The ID and URL of the new inventory count, or a `netsuite:Error`
    remote isolated function createInventoryCount(netsuite:InventoryCount payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryCount", payload, options);
    }

    # Updates the given fields of an inventory count.
    #
    # + id - Internal ID of the inventory count, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryCount(string id, netsuite:InventoryCount payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryCount", id, payload, options);
    }

    # Creates the inventory count with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory count, with or without the `eid:` prefix
    # + payload - Fields of the inventory count
    # + options - Options of the request
    # + return - The ID and URL of the inventory count if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryCount(string externalId, netsuite:InventoryCount payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryCount", externalId, payload, options);
    }

    # Deletes an inventory count.
    #
    # + id - Internal ID of the inventory count, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryCount(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryCount", id);
    }

    # Gets an inventory number.
    #
    # + id - Internal ID of the inventory number, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory number, or a `netsuite:Error`
    remote isolated function getInventoryNumber(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryNumber|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryNumber", id, queries);
        netsuite:InventoryNumber|error value = result.cloneWithType();
        return value is error ? conversionError("inventory number", value) : value;
    }

    # Lists inventory numbers. Each item carries the `id` and `links` of an inventory number.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory numbers, or a `netsuite:Error`
    remote isolated function listInventoryNumbers(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryNumber", queries);
    }

    # Creates an inventory number.
    #
    # + payload - Fields of the inventory number
    # + options - Options of the request
    # + return - The ID and URL of the new inventory number, or a `netsuite:Error`
    remote isolated function createInventoryNumber(netsuite:InventoryNumber payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryNumber", payload, options);
    }

    # Updates the given fields of an inventory number.
    #
    # + id - Internal ID of the inventory number, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryNumber(string id, netsuite:InventoryNumber payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryNumber", id, payload, options);
    }

    # Creates the inventory number with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory number, with or without the `eid:` prefix
    # + payload - Fields of the inventory number
    # + options - Options of the request
    # + return - The ID and URL of the inventory number if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryNumber(string externalId, netsuite:InventoryNumber payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryNumber", externalId, payload, options);
    }

    # Deletes an inventory number.
    #
    # + id - Internal ID of the inventory number, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryNumber(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryNumber", id);
    }

    # Gets an inventory status.
    #
    # + id - Internal ID of the inventory status, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory status, or a `netsuite:Error`
    remote isolated function getInventoryStatus(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryStatus|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryStatus", id, queries);
        netsuite:InventoryStatus|error value = result.cloneWithType();
        return value is error ? conversionError("inventory status", value) : value;
    }

    # Lists inventory statuses. Each item carries the `id` and `links` of an inventory status.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory statuses, or a `netsuite:Error`
    remote isolated function listInventoryStatuses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryStatus", queries);
    }

    # Creates an inventory status.
    #
    # + payload - Fields of the inventory status
    # + options - Options of the request
    # + return - The ID and URL of the new inventory status, or a `netsuite:Error`
    remote isolated function createInventoryStatus(netsuite:InventoryStatus payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryStatus", payload, options);
    }

    # Updates the given fields of an inventory status.
    #
    # + id - Internal ID of the inventory status, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryStatus(string id, netsuite:InventoryStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryStatus", id, payload, options);
    }

    # Creates the inventory status with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory status, with or without the `eid:` prefix
    # + payload - Fields of the inventory status
    # + options - Options of the request
    # + return - The ID and URL of the inventory status if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryStatus(string externalId, netsuite:InventoryStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryStatus", externalId, payload, options);
    }

    # Deletes an inventory status.
    #
    # + id - Internal ID of the inventory status, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryStatus(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryStatus", id);
    }

    # Gets an inventory transfer.
    #
    # + id - Internal ID of the inventory transfer, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The inventory transfer, or a `netsuite:Error`
    remote isolated function getInventoryTransfer(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:InventoryTransfer|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("inventoryTransfer", id, queries);
        netsuite:InventoryTransfer|error value = result.cloneWithType();
        return value is error ? conversionError("inventory transfer", value) : value;
    }

    # Lists inventory transfers. Each item carries the `id` and `links` of an inventory transfer.
    #
    # + queries - Filter and paging options
    # + return - A page of inventory transfers, or a `netsuite:Error`
    remote isolated function listInventoryTransfers(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("inventoryTransfer", queries);
    }

    # Creates an inventory transfer.
    #
    # + payload - Fields of the inventory transfer
    # + options - Options of the request
    # + return - The ID and URL of the new inventory transfer, or a `netsuite:Error`
    remote isolated function createInventoryTransfer(netsuite:InventoryTransfer payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("inventoryTransfer", payload, options);
    }

    # Updates the given fields of an inventory transfer.
    #
    # + id - Internal ID of the inventory transfer, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateInventoryTransfer(string id, netsuite:InventoryTransfer payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("inventoryTransfer", id, payload, options);
    }

    # Creates the inventory transfer with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the inventory transfer, with or without the `eid:` prefix
    # + payload - Fields of the inventory transfer
    # + options - Options of the request
    # + return - The ID and URL of the inventory transfer if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertInventoryTransfer(string externalId, netsuite:InventoryTransfer payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("inventoryTransfer", externalId, payload, options);
    }

    # Deletes an inventory transfer.
    #
    # + id - Internal ID of the inventory transfer, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteInventoryTransfer(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("inventoryTransfer", id);
    }

    # Gets a transfer order.
    #
    # + id - Internal ID of the transfer order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The transfer order, or a `netsuite:Error`
    remote isolated function getTransferOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:TransferOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("transferOrder", id, queries);
        netsuite:TransferOrder|error value = result.cloneWithType();
        return value is error ? conversionError("transfer order", value) : value;
    }

    # Lists transfer orders. Each item carries the `id` and `links` of a transfer order.
    #
    # + queries - Filter and paging options
    # + return - A page of transfer orders, or a `netsuite:Error`
    remote isolated function listTransferOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("transferOrder", queries);
    }

    # Creates a transfer order.
    #
    # + payload - Fields of the transfer order
    # + options - Options of the request
    # + return - The ID and URL of the new transfer order, or a `netsuite:Error`
    remote isolated function createTransferOrder(netsuite:TransferOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("transferOrder", payload, options);
    }

    # Updates the given fields of a transfer order.
    #
    # + id - Internal ID of the transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTransferOrder(string id, netsuite:TransferOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("transferOrder", id, payload, options);
    }

    # Creates the transfer order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the transfer order, with or without the `eid:` prefix
    # + payload - Fields of the transfer order
    # + options - Options of the request
    # + return - The ID and URL of the transfer order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTransferOrder(string externalId, netsuite:TransferOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("transferOrder", externalId, payload, options);
    }

    # Deletes a transfer order.
    #
    # + id - Internal ID of the transfer order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTransferOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("transferOrder", id);
    }

    # Creates an item fulfillment from a transfer order.
    #
    # + id - Internal ID of the transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the new item fulfillment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformTransferOrderToItemFulfillment(string id, netsuite:ItemFulfillment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("transferOrder", id, "itemFulfillment", payload, options);
    }

    # Creates an item receipt from a transfer order.
    #
    # + id - Internal ID of the transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item receipt
    # + options - Options of the request
    # + return - The ID and URL of the new item receipt if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformTransferOrderToItemReceipt(string id, netsuite:ItemReceipt payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("transferOrder", id, "itemReceipt", payload, options);
    }

    # Gets an intercompany transfer order.
    #
    # + id - Internal ID of the intercompany transfer order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The intercompany transfer order, or a `netsuite:Error`
    remote isolated function getIntercompanyTransferOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:IntercompanyTransferOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("intercompanyTransferOrder", id, queries);
        netsuite:IntercompanyTransferOrder|error value = result.cloneWithType();
        return value is error ? conversionError("intercompany transfer order", value) : value;
    }

    # Lists intercompany transfer orders. Each item carries the `id` and `links` of an intercompany transfer order.
    #
    # + queries - Filter and paging options
    # + return - A page of intercompany transfer orders, or a `netsuite:Error`
    remote isolated function listIntercompanyTransferOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("intercompanyTransferOrder", queries);
    }

    # Creates an intercompany transfer order.
    #
    # + payload - Fields of the intercompany transfer order
    # + options - Options of the request
    # + return - The ID and URL of the new intercompany transfer order, or a `netsuite:Error`
    remote isolated function createIntercompanyTransferOrder(netsuite:IntercompanyTransferOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("intercompanyTransferOrder", payload, options);
    }

    # Updates the given fields of an intercompany transfer order.
    #
    # + id - Internal ID of the intercompany transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateIntercompanyTransferOrder(string id, netsuite:IntercompanyTransferOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("intercompanyTransferOrder", id, payload, options);
    }

    # Creates the intercompany transfer order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the intercompany transfer order, with or without the `eid:` prefix
    # + payload - Fields of the intercompany transfer order
    # + options - Options of the request
    # + return - The ID and URL of the intercompany transfer order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertIntercompanyTransferOrder(string externalId, netsuite:IntercompanyTransferOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("intercompanyTransferOrder", externalId, payload, options);
    }

    # Deletes an intercompany transfer order.
    #
    # + id - Internal ID of the intercompany transfer order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteIntercompanyTransferOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("intercompanyTransferOrder", id);
    }

    # Creates an item fulfillment from an intercompany transfer order.
    #
    # + id - Internal ID of the intercompany transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item fulfillment
    # + options - Options of the request
    # + return - The ID and URL of the new item fulfillment if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformIntercompanyTransferOrderToItemFulfillment(string id, netsuite:ItemFulfillment payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("intercompanyTransferOrder", id, "itemFulfillment", payload, options);
    }

    # Creates an item receipt from an intercompany transfer order.
    #
    # + id - Internal ID of the intercompany transfer order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new item receipt
    # + options - Options of the request
    # + return - The ID and URL of the new item receipt if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformIntercompanyTransferOrderToItemReceipt(string id, netsuite:ItemReceipt payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("intercompanyTransferOrder", id, "itemReceipt", payload, options);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
