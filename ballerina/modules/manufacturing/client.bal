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

# Client of the Manufacturing records of Oracle NetSuite, with typed operations: bills of materials, routings, work orders and assembly builds.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Manufacturing", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a bill of materials.
    #
    # + id - Internal ID of the bill of materials, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bill of materials, or a `netsuite:Error`
    remote isolated function getBom(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Bom|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bom", id, queries);
        netsuite:Bom|error value = result.cloneWithType();
        return value is error ? conversionError("bill of materials", value) : value;
    }

    # Lists bills of materials. Each item carries the `id` and `links` of a bill of materials.
    #
    # + queries - Filter and paging options
    # + return - A page of bills of materials, or a `netsuite:Error`
    remote isolated function listBoms(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bom", queries);
    }

    # Creates a bill of materials.
    #
    # + payload - Fields of the bill of materials
    # + options - Options of the request
    # + return - The ID and URL of the new bill of materials, or a `netsuite:Error`
    remote isolated function createBom(netsuite:Bom payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("bom", payload, options);
    }

    # Updates the given fields of a bill of materials.
    #
    # + id - Internal ID of the bill of materials, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBom(string id, netsuite:Bom payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("bom", id, payload, options);
    }

    # Creates the bill of materials with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the bill of materials, with or without the `eid:` prefix
    # + payload - Fields of the bill of materials
    # + options - Options of the request
    # + return - The ID and URL of the bill of materials if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBom(string externalId, netsuite:Bom payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("bom", externalId, payload, options);
    }

    # Deletes a bill of materials.
    #
    # + id - Internal ID of the bill of materials, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBom(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("bom", id);
    }

    # Gets a bill of materials revision.
    #
    # + id - Internal ID of the bill of materials revision, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The bill of materials revision, or a `netsuite:Error`
    remote isolated function getBomRevision(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:BomRevision|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("bomRevision", id, queries);
        netsuite:BomRevision|error value = result.cloneWithType();
        return value is error ? conversionError("bill of materials revision", value) : value;
    }

    # Lists bill of materials revisions. Each item carries the `id` and `links` of a bill of materials revision.
    #
    # + queries - Filter and paging options
    # + return - A page of bill of materials revisions, or a `netsuite:Error`
    remote isolated function listBomRevisions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("bomRevision", queries);
    }

    # Creates a bill of materials revision.
    #
    # + payload - Fields of the bill of materials revision
    # + options - Options of the request
    # + return - The ID and URL of the new bill of materials revision, or a `netsuite:Error`
    remote isolated function createBomRevision(netsuite:BomRevision payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("bomRevision", payload, options);
    }

    # Updates the given fields of a bill of materials revision.
    #
    # + id - Internal ID of the bill of materials revision, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateBomRevision(string id, netsuite:BomRevision payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("bomRevision", id, payload, options);
    }

    # Creates the bill of materials revision with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the bill of materials revision, with or without the `eid:` prefix
    # + payload - Fields of the bill of materials revision
    # + options - Options of the request
    # + return - The ID and URL of the bill of materials revision if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertBomRevision(string externalId, netsuite:BomRevision payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("bomRevision", externalId, payload, options);
    }

    # Deletes a bill of materials revision.
    #
    # + id - Internal ID of the bill of materials revision, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteBomRevision(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("bomRevision", id);
    }

    # Gets a manufacturing cost template.
    #
    # + id - Internal ID of the manufacturing cost template, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The manufacturing cost template, or a `netsuite:Error`
    remote isolated function getManufacturingCostTemplate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ManufacturingCostTemplate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("manufacturingCostTemplate", id, queries);
        netsuite:ManufacturingCostTemplate|error value = result.cloneWithType();
        return value is error ? conversionError("manufacturing cost template", value) : value;
    }

    # Lists manufacturing cost templates. Each item carries the `id` and `links` of a manufacturing cost template.
    #
    # + queries - Filter and paging options
    # + return - A page of manufacturing cost templates, or a `netsuite:Error`
    remote isolated function listManufacturingCostTemplates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("manufacturingCostTemplate", queries);
    }

    # Creates a manufacturing cost template.
    #
    # + payload - Fields of the manufacturing cost template
    # + options - Options of the request
    # + return - The ID and URL of the new manufacturing cost template, or a `netsuite:Error`
    remote isolated function createManufacturingCostTemplate(netsuite:ManufacturingCostTemplate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("manufacturingCostTemplate", payload, options);
    }

    # Updates the given fields of a manufacturing cost template.
    #
    # + id - Internal ID of the manufacturing cost template, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateManufacturingCostTemplate(string id, netsuite:ManufacturingCostTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("manufacturingCostTemplate", id, payload, options);
    }

    # Creates the manufacturing cost template with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the manufacturing cost template, with or without the `eid:` prefix
    # + payload - Fields of the manufacturing cost template
    # + options - Options of the request
    # + return - The ID and URL of the manufacturing cost template if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertManufacturingCostTemplate(string externalId, netsuite:ManufacturingCostTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("manufacturingCostTemplate", externalId, payload, options);
    }

    # Deletes a manufacturing cost template.
    #
    # + id - Internal ID of the manufacturing cost template, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteManufacturingCostTemplate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("manufacturingCostTemplate", id);
    }

    # Gets a manufacturing routing.
    #
    # + id - Internal ID of the manufacturing routing, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The manufacturing routing, or a `netsuite:Error`
    remote isolated function getManufacturingRouting(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ManufacturingRouting|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("manufacturingRouting", id, queries);
        netsuite:ManufacturingRouting|error value = result.cloneWithType();
        return value is error ? conversionError("manufacturing routing", value) : value;
    }

    # Lists manufacturing routings. Each item carries the `id` and `links` of a manufacturing routing.
    #
    # + queries - Filter and paging options
    # + return - A page of manufacturing routings, or a `netsuite:Error`
    remote isolated function listManufacturingRoutings(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("manufacturingRouting", queries);
    }

    # Creates a manufacturing routing.
    #
    # + payload - Fields of the manufacturing routing
    # + options - Options of the request
    # + return - The ID and URL of the new manufacturing routing, or a `netsuite:Error`
    remote isolated function createManufacturingRouting(netsuite:ManufacturingRouting payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("manufacturingRouting", payload, options);
    }

    # Updates the given fields of a manufacturing routing.
    #
    # + id - Internal ID of the manufacturing routing, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateManufacturingRouting(string id, netsuite:ManufacturingRouting payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("manufacturingRouting", id, payload, options);
    }

    # Creates the manufacturing routing with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the manufacturing routing, with or without the `eid:` prefix
    # + payload - Fields of the manufacturing routing
    # + options - Options of the request
    # + return - The ID and URL of the manufacturing routing if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertManufacturingRouting(string externalId, netsuite:ManufacturingRouting payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("manufacturingRouting", externalId, payload, options);
    }

    # Deletes a manufacturing routing.
    #
    # + id - Internal ID of the manufacturing routing, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteManufacturingRouting(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("manufacturingRouting", id);
    }

    # Gets a manufacturing operation task.
    #
    # + id - Internal ID of the manufacturing operation task, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The manufacturing operation task, or a `netsuite:Error`
    remote isolated function getManufacturingOperationTask(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ManufacturingOperationTask|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("manufacturingOperationTask", id, queries);
        netsuite:ManufacturingOperationTask|error value = result.cloneWithType();
        return value is error ? conversionError("manufacturing operation task", value) : value;
    }

    # Lists manufacturing operation tasks. Each item carries the `id` and `links` of a manufacturing operation task.
    #
    # + queries - Filter and paging options
    # + return - A page of manufacturing operation tasks, or a `netsuite:Error`
    remote isolated function listManufacturingOperationTasks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("manufacturingOperationTask", queries);
    }

    # Creates a manufacturing operation task.
    #
    # + payload - Fields of the manufacturing operation task
    # + options - Options of the request
    # + return - The ID and URL of the new manufacturing operation task, or a `netsuite:Error`
    remote isolated function createManufacturingOperationTask(netsuite:ManufacturingOperationTask payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("manufacturingOperationTask", payload, options);
    }

    # Updates the given fields of a manufacturing operation task.
    #
    # + id - Internal ID of the manufacturing operation task, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateManufacturingOperationTask(string id, netsuite:ManufacturingOperationTask payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("manufacturingOperationTask", id, payload, options);
    }

    # Creates the manufacturing operation task with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the manufacturing operation task, with or without the `eid:` prefix
    # + payload - Fields of the manufacturing operation task
    # + options - Options of the request
    # + return - The ID and URL of the manufacturing operation task if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertManufacturingOperationTask(string externalId, netsuite:ManufacturingOperationTask payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("manufacturingOperationTask", externalId, payload, options);
    }

    # Deletes a manufacturing operation task.
    #
    # + id - Internal ID of the manufacturing operation task, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteManufacturingOperationTask(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("manufacturingOperationTask", id);
    }

    # Gets a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The work order, or a `netsuite:Error`
    remote isolated function getWorkOrder(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WorkOrder|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("workOrder", id, queries);
        netsuite:WorkOrder|error value = result.cloneWithType();
        return value is error ? conversionError("work order", value) : value;
    }

    # Lists work orders. Each item carries the `id` and `links` of a work order.
    #
    # + queries - Filter and paging options
    # + return - A page of work orders, or a `netsuite:Error`
    remote isolated function listWorkOrders(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("workOrder", queries);
    }

    # Creates a work order.
    #
    # + payload - Fields of the work order
    # + options - Options of the request
    # + return - The ID and URL of the new work order, or a `netsuite:Error`
    remote isolated function createWorkOrder(netsuite:WorkOrder payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("workOrder", payload, options);
    }

    # Updates the given fields of a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWorkOrder(string id, netsuite:WorkOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("workOrder", id, payload, options);
    }

    # Creates the work order with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the work order, with or without the `eid:` prefix
    # + payload - Fields of the work order
    # + options - Options of the request
    # + return - The ID and URL of the work order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWorkOrder(string externalId, netsuite:WorkOrder payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("workOrder", externalId, payload, options);
    }

    # Deletes a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWorkOrder(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("workOrder", id);
    }

    # Creates an assembly build from a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new assembly build
    # + options - Options of the request
    # + return - The ID and URL of the new assembly build if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformWorkOrderToAssemblyBuild(string id, netsuite:AssemblyBuild payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("workOrder", id, "assemblyBuild", payload, options);
    }

    # Creates a work order close from a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new work order close
    # + options - Options of the request
    # + return - The ID and URL of the new work order close if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformWorkOrderToWorkOrderClose(string id, netsuite:WorkOrderClose payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("workOrder", id, "workOrderClose", payload, options);
    }

    # Creates a work order completion from a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new work order completion
    # + options - Options of the request
    # + return - The ID and URL of the new work order completion if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformWorkOrderToWorkOrderCompletion(string id, netsuite:WorkOrderCompletion payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("workOrder", id, "workOrderCompletion", payload, options);
    }

    # Creates a work order issue from a work order.
    #
    # + id - Internal ID of the work order, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new work order issue
    # + options - Options of the request
    # + return - The ID and URL of the new work order issue if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformWorkOrderToWorkOrderIssue(string id, netsuite:WorkOrderIssue payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("workOrder", id, "workOrderIssue", payload, options);
    }

    # Gets a work order issue.
    #
    # + id - Internal ID of the work order issue, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The work order issue, or a `netsuite:Error`
    remote isolated function getWorkOrderIssue(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WorkOrderIssue|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("workOrderIssue", id, queries);
        netsuite:WorkOrderIssue|error value = result.cloneWithType();
        return value is error ? conversionError("work order issue", value) : value;
    }

    # Lists work order issues. Each item carries the `id` and `links` of a work order issue.
    #
    # + queries - Filter and paging options
    # + return - A page of work order issues, or a `netsuite:Error`
    remote isolated function listWorkOrderIssues(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("workOrderIssue", queries);
    }

    # Creates a work order issue.
    #
    # + payload - Fields of the work order issue
    # + options - Options of the request
    # + return - The ID and URL of the new work order issue, or a `netsuite:Error`
    remote isolated function createWorkOrderIssue(netsuite:WorkOrderIssue payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("workOrderIssue", payload, options);
    }

    # Updates the given fields of a work order issue.
    #
    # + id - Internal ID of the work order issue, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWorkOrderIssue(string id, netsuite:WorkOrderIssue payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("workOrderIssue", id, payload, options);
    }

    # Creates the work order issue with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the work order issue, with or without the `eid:` prefix
    # + payload - Fields of the work order issue
    # + options - Options of the request
    # + return - The ID and URL of the work order issue if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWorkOrderIssue(string externalId, netsuite:WorkOrderIssue payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("workOrderIssue", externalId, payload, options);
    }

    # Deletes a work order issue.
    #
    # + id - Internal ID of the work order issue, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWorkOrderIssue(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("workOrderIssue", id);
    }

    # Gets a work order completion.
    #
    # + id - Internal ID of the work order completion, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The work order completion, or a `netsuite:Error`
    remote isolated function getWorkOrderCompletion(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WorkOrderCompletion|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("workOrderCompletion", id, queries);
        netsuite:WorkOrderCompletion|error value = result.cloneWithType();
        return value is error ? conversionError("work order completion", value) : value;
    }

    # Lists work order completions. Each item carries the `id` and `links` of a work order completion.
    #
    # + queries - Filter and paging options
    # + return - A page of work order completions, or a `netsuite:Error`
    remote isolated function listWorkOrderCompletions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("workOrderCompletion", queries);
    }

    # Creates a work order completion.
    #
    # + payload - Fields of the work order completion
    # + options - Options of the request
    # + return - The ID and URL of the new work order completion, or a `netsuite:Error`
    remote isolated function createWorkOrderCompletion(netsuite:WorkOrderCompletion payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("workOrderCompletion", payload, options);
    }

    # Updates the given fields of a work order completion.
    #
    # + id - Internal ID of the work order completion, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWorkOrderCompletion(string id, netsuite:WorkOrderCompletion payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("workOrderCompletion", id, payload, options);
    }

    # Creates the work order completion with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the work order completion, with or without the `eid:` prefix
    # + payload - Fields of the work order completion
    # + options - Options of the request
    # + return - The ID and URL of the work order completion if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWorkOrderCompletion(string externalId, netsuite:WorkOrderCompletion payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("workOrderCompletion", externalId, payload, options);
    }

    # Deletes a work order completion.
    #
    # + id - Internal ID of the work order completion, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWorkOrderCompletion(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("workOrderCompletion", id);
    }

    # Gets a work order close.
    #
    # + id - Internal ID of the work order close, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The work order close, or a `netsuite:Error`
    remote isolated function getWorkOrderClose(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WorkOrderClose|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("workOrderClose", id, queries);
        netsuite:WorkOrderClose|error value = result.cloneWithType();
        return value is error ? conversionError("work order close", value) : value;
    }

    # Lists work order closes. Each item carries the `id` and `links` of a work order close.
    #
    # + queries - Filter and paging options
    # + return - A page of work order closes, or a `netsuite:Error`
    remote isolated function listWorkOrderCloses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("workOrderClose", queries);
    }

    # Creates a work order close.
    #
    # + payload - Fields of the work order close
    # + options - Options of the request
    # + return - The ID and URL of the new work order close, or a `netsuite:Error`
    remote isolated function createWorkOrderClose(netsuite:WorkOrderClose payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("workOrderClose", payload, options);
    }

    # Updates the given fields of a work order close.
    #
    # + id - Internal ID of the work order close, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWorkOrderClose(string id, netsuite:WorkOrderClose payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("workOrderClose", id, payload, options);
    }

    # Creates the work order close with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the work order close, with or without the `eid:` prefix
    # + payload - Fields of the work order close
    # + options - Options of the request
    # + return - The ID and URL of the work order close if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWorkOrderClose(string externalId, netsuite:WorkOrderClose payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("workOrderClose", externalId, payload, options);
    }

    # Deletes a work order close.
    #
    # + id - Internal ID of the work order close, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWorkOrderClose(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("workOrderClose", id);
    }

    # Gets an assembly build.
    #
    # + id - Internal ID of the assembly build, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The assembly build, or a `netsuite:Error`
    remote isolated function getAssemblyBuild(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AssemblyBuild|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("assemblyBuild", id, queries);
        netsuite:AssemblyBuild|error value = result.cloneWithType();
        return value is error ? conversionError("assembly build", value) : value;
    }

    # Lists assembly builds. Each item carries the `id` and `links` of an assembly build.
    #
    # + queries - Filter and paging options
    # + return - A page of assembly builds, or a `netsuite:Error`
    remote isolated function listAssemblyBuilds(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("assemblyBuild", queries);
    }

    # Creates an assembly build.
    #
    # + payload - Fields of the assembly build
    # + options - Options of the request
    # + return - The ID and URL of the new assembly build, or a `netsuite:Error`
    remote isolated function createAssemblyBuild(netsuite:AssemblyBuild payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("assemblyBuild", payload, options);
    }

    # Updates the given fields of an assembly build.
    #
    # + id - Internal ID of the assembly build, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAssemblyBuild(string id, netsuite:AssemblyBuild payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("assemblyBuild", id, payload, options);
    }

    # Creates the assembly build with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the assembly build, with or without the `eid:` prefix
    # + payload - Fields of the assembly build
    # + options - Options of the request
    # + return - The ID and URL of the assembly build if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAssemblyBuild(string externalId, netsuite:AssemblyBuild payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("assemblyBuild", externalId, payload, options);
    }

    # Deletes an assembly build.
    #
    # + id - Internal ID of the assembly build, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAssemblyBuild(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("assemblyBuild", id);
    }

    # Creates an assembly unbuild from an assembly build.
    #
    # + id - Internal ID of the assembly build, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new assembly unbuild
    # + options - Options of the request
    # + return - The ID and URL of the new assembly unbuild if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformAssemblyBuildToAssemblyUnbuild(string id, netsuite:AssemblyUnbuild payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("assemblyBuild", id, "assemblyUnbuild", payload, options);
    }

    # Gets an assembly unbuild.
    #
    # + id - Internal ID of the assembly unbuild, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The assembly unbuild, or a `netsuite:Error`
    remote isolated function getAssemblyUnbuild(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:AssemblyUnbuild|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("assemblyUnbuild", id, queries);
        netsuite:AssemblyUnbuild|error value = result.cloneWithType();
        return value is error ? conversionError("assembly unbuild", value) : value;
    }

    # Lists assembly unbuilds. Each item carries the `id` and `links` of an assembly unbuild.
    #
    # + queries - Filter and paging options
    # + return - A page of assembly unbuilds, or a `netsuite:Error`
    remote isolated function listAssemblyUnbuilds(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("assemblyUnbuild", queries);
    }

    # Creates an assembly unbuild.
    #
    # + payload - Fields of the assembly unbuild
    # + options - Options of the request
    # + return - The ID and URL of the new assembly unbuild, or a `netsuite:Error`
    remote isolated function createAssemblyUnbuild(netsuite:AssemblyUnbuild payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("assemblyUnbuild", payload, options);
    }

    # Updates the given fields of an assembly unbuild.
    #
    # + id - Internal ID of the assembly unbuild, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateAssemblyUnbuild(string id, netsuite:AssemblyUnbuild payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("assemblyUnbuild", id, payload, options);
    }

    # Creates the assembly unbuild with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the assembly unbuild, with or without the `eid:` prefix
    # + payload - Fields of the assembly unbuild
    # + options - Options of the request
    # + return - The ID and URL of the assembly unbuild if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertAssemblyUnbuild(string externalId, netsuite:AssemblyUnbuild payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("assemblyUnbuild", externalId, payload, options);
    }

    # Deletes an assembly unbuild.
    #
    # + id - Internal ID of the assembly unbuild, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteAssemblyUnbuild(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("assemblyUnbuild", id);
    }

    # Gets an item supply plan.
    #
    # + id - Internal ID of the item supply plan, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The item supply plan, or a `netsuite:Error`
    remote isolated function getItemSupplyPlan(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ItemSupplyPlan|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("itemSupplyPlan", id, queries);
        netsuite:ItemSupplyPlan|error value = result.cloneWithType();
        return value is error ? conversionError("item supply plan", value) : value;
    }

    # Lists item supply plans. Each item carries the `id` and `links` of an item supply plan.
    #
    # + queries - Filter and paging options
    # + return - A page of item supply plans, or a `netsuite:Error`
    remote isolated function listItemSupplyPlans(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("itemSupplyPlan", queries);
    }

    # Creates an item supply plan.
    #
    # + payload - Fields of the item supply plan
    # + options - Options of the request
    # + return - The ID and URL of the new item supply plan, or a `netsuite:Error`
    remote isolated function createItemSupplyPlan(netsuite:ItemSupplyPlan payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("itemSupplyPlan", payload, options);
    }

    # Updates the given fields of an item supply plan.
    #
    # + id - Internal ID of the item supply plan, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateItemSupplyPlan(string id, netsuite:ItemSupplyPlan payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("itemSupplyPlan", id, payload, options);
    }

    # Creates the item supply plan with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the item supply plan, with or without the `eid:` prefix
    # + payload - Fields of the item supply plan
    # + options - Options of the request
    # + return - The ID and URL of the item supply plan if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertItemSupplyPlan(string externalId, netsuite:ItemSupplyPlan payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("itemSupplyPlan", externalId, payload, options);
    }

    # Deletes an item supply plan.
    #
    # + id - Internal ID of the item supply plan, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteItemSupplyPlan(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("itemSupplyPlan", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
