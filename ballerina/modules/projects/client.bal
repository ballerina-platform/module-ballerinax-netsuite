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

# Client of the Projects records of Oracle NetSuite, with typed operations: projects, project tasks, resource allocations and construction contracts.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Projects", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The project, or a `netsuite:Error`
    remote isolated function getJob(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Job|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("job", id, queries);
        netsuite:Job|error value = result.cloneWithType();
        return value is error ? conversionError("project", value) : value;
    }

    # Lists projects. Each item carries the `id` and `links` of a project.
    #
    # + queries - Filter and paging options
    # + return - A page of projects, or a `netsuite:Error`
    remote isolated function listJobs(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("job", queries);
    }

    # Creates a project.
    #
    # + payload - Fields of the project
    # + options - Options of the request
    # + return - The ID and URL of the new project, or a `netsuite:Error`
    remote isolated function createJob(netsuite:Job payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("job", payload, options);
    }

    # Updates the given fields of a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateJob(string id, netsuite:Job payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("job", id, payload, options);
    }

    # Creates the project with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the project, with or without the `eid:` prefix
    # + payload - Fields of the project
    # + options - Options of the request
    # + return - The ID and URL of the project if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertJob(string externalId, netsuite:Job payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("job", externalId, payload, options);
    }

    # Deletes a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteJob(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("job", id);
    }

    # Creates a cash sale from a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new cash sale
    # + options - Options of the request
    # + return - The ID and URL of the new cash sale if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformJobToCashSale(string id, netsuite:CashSale payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("job", id, "cashSale", payload, options);
    }

    # Creates an estimate from a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new estimate
    # + options - Options of the request
    # + return - The ID and URL of the new estimate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformJobToEstimate(string id, netsuite:Estimate payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("job", id, "estimate", payload, options);
    }

    # Creates an invoice from a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new invoice
    # + options - Options of the request
    # + return - The ID and URL of the new invoice if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformJobToInvoice(string id, netsuite:Invoice payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("job", id, "invoice", payload, options);
    }

    # Creates a sales order from a project.
    #
    # + id - Internal ID of the project, or its external ID prefixed with `eid:`
    # + payload - Fields to set on the new sales order
    # + options - Options of the request
    # + return - The ID and URL of the new sales order if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformJobToSalesOrder(string id, netsuite:SalesOrder payload = {},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->transformRecord("job", id, "salesOrder", payload, options);
    }

    # Gets a project status.
    #
    # + id - Internal ID of the project status, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The project status, or a `netsuite:Error`
    remote isolated function getJobStatus(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:JobStatus|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("jobStatus", id, queries);
        netsuite:JobStatus|error value = result.cloneWithType();
        return value is error ? conversionError("project status", value) : value;
    }

    # Lists project statuses. Each item carries the `id` and `links` of a project status.
    #
    # + queries - Filter and paging options
    # + return - A page of project statuses, or a `netsuite:Error`
    remote isolated function listJobStatuses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("jobStatus", queries);
    }

    # Creates a project status.
    #
    # + payload - Fields of the project status
    # + options - Options of the request
    # + return - The ID and URL of the new project status, or a `netsuite:Error`
    remote isolated function createJobStatus(netsuite:JobStatus payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("jobStatus", payload, options);
    }

    # Updates the given fields of a project status.
    #
    # + id - Internal ID of the project status, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateJobStatus(string id, netsuite:JobStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("jobStatus", id, payload, options);
    }

    # Creates the project status with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the project status, with or without the `eid:` prefix
    # + payload - Fields of the project status
    # + options - Options of the request
    # + return - The ID and URL of the project status if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertJobStatus(string externalId, netsuite:JobStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("jobStatus", externalId, payload, options);
    }

    # Deletes a project status.
    #
    # + id - Internal ID of the project status, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteJobStatus(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("jobStatus", id);
    }

    # Gets a project type.
    #
    # + id - Internal ID of the project type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The project type, or a `netsuite:Error`
    remote isolated function getJobType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:JobType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("jobType", id, queries);
        netsuite:JobType|error value = result.cloneWithType();
        return value is error ? conversionError("project type", value) : value;
    }

    # Lists project types. Each item carries the `id` and `links` of a project type.
    #
    # + queries - Filter and paging options
    # + return - A page of project types, or a `netsuite:Error`
    remote isolated function listJobTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("jobType", queries);
    }

    # Creates a project type.
    #
    # + payload - Fields of the project type
    # + options - Options of the request
    # + return - The ID and URL of the new project type, or a `netsuite:Error`
    remote isolated function createJobType(netsuite:JobType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("jobType", payload, options);
    }

    # Updates the given fields of a project type.
    #
    # + id - Internal ID of the project type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateJobType(string id, netsuite:JobType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("jobType", id, payload, options);
    }

    # Creates the project type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the project type, with or without the `eid:` prefix
    # + payload - Fields of the project type
    # + options - Options of the request
    # + return - The ID and URL of the project type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertJobType(string externalId, netsuite:JobType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("jobType", externalId, payload, options);
    }

    # Deletes a project type.
    #
    # + id - Internal ID of the project type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteJobType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("jobType", id);
    }

    # Gets a project task.
    #
    # + id - Internal ID of the project task, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The project task, or a `netsuite:Error`
    remote isolated function getProjectTask(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ProjectTask|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("projectTask", id, queries);
        netsuite:ProjectTask|error value = result.cloneWithType();
        return value is error ? conversionError("project task", value) : value;
    }

    # Lists project tasks. Each item carries the `id` and `links` of a project task.
    #
    # + queries - Filter and paging options
    # + return - A page of project tasks, or a `netsuite:Error`
    remote isolated function listProjectTasks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("projectTask", queries);
    }

    # Creates a project task.
    #
    # + payload - Fields of the project task
    # + options - Options of the request
    # + return - The ID and URL of the new project task, or a `netsuite:Error`
    remote isolated function createProjectTask(netsuite:ProjectTask payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("projectTask", payload, options);
    }

    # Updates the given fields of a project task.
    #
    # + id - Internal ID of the project task, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateProjectTask(string id, netsuite:ProjectTask payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("projectTask", id, payload, options);
    }

    # Creates the project task with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the project task, with or without the `eid:` prefix
    # + payload - Fields of the project task
    # + options - Options of the request
    # + return - The ID and URL of the project task if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertProjectTask(string externalId, netsuite:ProjectTask payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("projectTask", externalId, payload, options);
    }

    # Deletes a project task.
    #
    # + id - Internal ID of the project task, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteProjectTask(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("projectTask", id);
    }

    # Gets a resource allocation.
    #
    # + id - Internal ID of the resource allocation, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The resource allocation, or a `netsuite:Error`
    remote isolated function getResourceAllocation(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ResourceAllocation|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("resourceAllocation", id, queries);
        netsuite:ResourceAllocation|error value = result.cloneWithType();
        return value is error ? conversionError("resource allocation", value) : value;
    }

    # Lists resource allocations. Each item carries the `id` and `links` of a resource allocation.
    #
    # + queries - Filter and paging options
    # + return - A page of resource allocations, or a `netsuite:Error`
    remote isolated function listResourceAllocations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("resourceAllocation", queries);
    }

    # Creates a resource allocation.
    #
    # + payload - Fields of the resource allocation
    # + options - Options of the request
    # + return - The ID and URL of the new resource allocation, or a `netsuite:Error`
    remote isolated function createResourceAllocation(netsuite:ResourceAllocation payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("resourceAllocation", payload, options);
    }

    # Updates the given fields of a resource allocation.
    #
    # + id - Internal ID of the resource allocation, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateResourceAllocation(string id, netsuite:ResourceAllocation payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("resourceAllocation", id, payload, options);
    }

    # Creates the resource allocation with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the resource allocation, with or without the `eid:` prefix
    # + payload - Fields of the resource allocation
    # + options - Options of the request
    # + return - The ID and URL of the resource allocation if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertResourceAllocation(string externalId, netsuite:ResourceAllocation payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("resourceAllocation", externalId, payload, options);
    }

    # Deletes a resource allocation.
    #
    # + id - Internal ID of the resource allocation, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteResourceAllocation(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("resourceAllocation", id);
    }

    # Gets a resource group.
    #
    # + id - Internal ID of the resource group, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The resource group, or a `netsuite:Error`
    remote isolated function getResourceGroup(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ResourceGroup|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("resourceGroup", id, queries);
        netsuite:ResourceGroup|error value = result.cloneWithType();
        return value is error ? conversionError("resource group", value) : value;
    }

    # Lists resource groups. Each item carries the `id` and `links` of a resource group.
    #
    # + queries - Filter and paging options
    # + return - A page of resource groups, or a `netsuite:Error`
    remote isolated function listResourceGroups(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("resourceGroup", queries);
    }

    # Creates a resource group.
    #
    # + payload - Fields of the resource group
    # + options - Options of the request
    # + return - The ID and URL of the new resource group, or a `netsuite:Error`
    remote isolated function createResourceGroup(netsuite:ResourceGroup payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("resourceGroup", payload, options);
    }

    # Updates the given fields of a resource group.
    #
    # + id - Internal ID of the resource group, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateResourceGroup(string id, netsuite:ResourceGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("resourceGroup", id, payload, options);
    }

    # Creates the resource group with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the resource group, with or without the `eid:` prefix
    # + payload - Fields of the resource group
    # + options - Options of the request
    # + return - The ID and URL of the resource group if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertResourceGroup(string externalId, netsuite:ResourceGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("resourceGroup", externalId, payload, options);
    }

    # Deletes a resource group.
    #
    # + id - Internal ID of the resource group, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteResourceGroup(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("resourceGroup", id);
    }

    # Gets a construction contract.
    #
    # + id - Internal ID of the construction contract, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The construction contract, or a `netsuite:Error`
    remote isolated function getConstructionContract(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ConstructionContract|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("constructionContract", id, queries);
        netsuite:ConstructionContract|error value = result.cloneWithType();
        return value is error ? conversionError("construction contract", value) : value;
    }

    # Lists construction contracts. Each item carries the `id` and `links` of a construction contract.
    #
    # + queries - Filter and paging options
    # + return - A page of construction contracts, or a `netsuite:Error`
    remote isolated function listConstructionContracts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("constructionContract", queries);
    }

    # Creates a construction contract.
    #
    # + payload - Fields of the construction contract
    # + options - Options of the request
    # + return - The ID and URL of the new construction contract, or a `netsuite:Error`
    remote isolated function createConstructionContract(netsuite:ConstructionContract payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("constructionContract", payload, options);
    }

    # Updates the given fields of a construction contract.
    #
    # + id - Internal ID of the construction contract, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateConstructionContract(string id, netsuite:ConstructionContract payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("constructionContract", id, payload, options);
    }

    # Creates the construction contract with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the construction contract, with or without the `eid:` prefix
    # + payload - Fields of the construction contract
    # + options - Options of the request
    # + return - The ID and URL of the construction contract if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertConstructionContract(string externalId, netsuite:ConstructionContract payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("constructionContract", externalId, payload, options);
    }

    # Deletes a construction contract.
    #
    # + id - Internal ID of the construction contract, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteConstructionContract(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("constructionContract", id);
    }

    # Gets a construction estimate.
    #
    # + id - Internal ID of the construction estimate, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The construction estimate, or a `netsuite:Error`
    remote isolated function getConstructionEstimate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:ConstructionEstimate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("constructionEstimate", id, queries);
        netsuite:ConstructionEstimate|error value = result.cloneWithType();
        return value is error ? conversionError("construction estimate", value) : value;
    }

    # Lists construction estimates. Each item carries the `id` and `links` of a construction estimate.
    #
    # + queries - Filter and paging options
    # + return - A page of construction estimates, or a `netsuite:Error`
    remote isolated function listConstructionEstimates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("constructionEstimate", queries);
    }

    # Creates a construction estimate.
    #
    # + payload - Fields of the construction estimate
    # + options - Options of the request
    # + return - The ID and URL of the new construction estimate, or a `netsuite:Error`
    remote isolated function createConstructionEstimate(netsuite:ConstructionEstimate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("constructionEstimate", payload, options);
    }

    # Updates the given fields of a construction estimate.
    #
    # + id - Internal ID of the construction estimate, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateConstructionEstimate(string id, netsuite:ConstructionEstimate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("constructionEstimate", id, payload, options);
    }

    # Creates the construction estimate with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the construction estimate, with or without the `eid:` prefix
    # + payload - Fields of the construction estimate
    # + options - Options of the request
    # + return - The ID and URL of the construction estimate if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertConstructionEstimate(string externalId, netsuite:ConstructionEstimate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("constructionEstimate", externalId, payload, options);
    }

    # Deletes a construction estimate.
    #
    # + id - Internal ID of the construction estimate, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteConstructionEstimate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("constructionEstimate", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
