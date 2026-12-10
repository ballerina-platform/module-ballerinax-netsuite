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

# Client of the Company records of Oracle NetSuite, with typed operations: subsidiaries, departments, classes, locations and websites.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite Company", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a subsidiary.
    #
    # + id - Internal ID of the subsidiary, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The subsidiary, or a `netsuite:Error`
    remote isolated function getSubsidiary(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Subsidiary|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("subsidiary", id, queries);
        netsuite:Subsidiary|error value = result.cloneWithType();
        return value is error ? conversionError("subsidiary", value) : value;
    }

    # Lists subsidiaries. Each item carries the `id` and `links` of a subsidiary.
    #
    # + queries - Filter and paging options
    # + return - A page of subsidiaries, or a `netsuite:Error`
    remote isolated function listSubsidiaries(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("subsidiary", queries);
    }

    # Creates a subsidiary.
    #
    # + payload - Fields of the subsidiary
    # + options - Options of the request
    # + return - The ID and URL of the new subsidiary, or a `netsuite:Error`
    remote isolated function createSubsidiary(netsuite:Subsidiary payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("subsidiary", payload, options);
    }

    # Updates the given fields of a subsidiary.
    #
    # + id - Internal ID of the subsidiary, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSubsidiary(string id, netsuite:Subsidiary payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("subsidiary", id, payload, options);
    }

    # Creates the subsidiary with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the subsidiary, with or without the `eid:` prefix
    # + payload - Fields of the subsidiary
    # + options - Options of the request
    # + return - The ID and URL of the subsidiary if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSubsidiary(string externalId, netsuite:Subsidiary payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("subsidiary", externalId, payload, options);
    }

    # Deletes a subsidiary.
    #
    # + id - Internal ID of the subsidiary, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSubsidiary(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("subsidiary", id);
    }

    # Gets a department.
    #
    # + id - Internal ID of the department, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The department, or a `netsuite:Error`
    remote isolated function getDepartment(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Department|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("department", id, queries);
        netsuite:Department|error value = result.cloneWithType();
        return value is error ? conversionError("department", value) : value;
    }

    # Lists departments. Each item carries the `id` and `links` of a department.
    #
    # + queries - Filter and paging options
    # + return - A page of departments, or a `netsuite:Error`
    remote isolated function listDepartments(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("department", queries);
    }

    # Creates a department.
    #
    # + payload - Fields of the department
    # + options - Options of the request
    # + return - The ID and URL of the new department, or a `netsuite:Error`
    remote isolated function createDepartment(netsuite:Department payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("department", payload, options);
    }

    # Updates the given fields of a department.
    #
    # + id - Internal ID of the department, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateDepartment(string id, netsuite:Department payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("department", id, payload, options);
    }

    # Creates the department with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the department, with or without the `eid:` prefix
    # + payload - Fields of the department
    # + options - Options of the request
    # + return - The ID and URL of the department if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertDepartment(string externalId, netsuite:Department payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("department", externalId, payload, options);
    }

    # Deletes a department.
    #
    # + id - Internal ID of the department, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteDepartment(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("department", id);
    }

    # Gets a class.
    #
    # + id - Internal ID of the class, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The class, or a `netsuite:Error`
    remote isolated function getClassification(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Classification|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("classification", id, queries);
        netsuite:Classification|error value = result.cloneWithType();
        return value is error ? conversionError("class", value) : value;
    }

    # Lists classes. Each item carries the `id` and `links` of a class.
    #
    # + queries - Filter and paging options
    # + return - A page of classes, or a `netsuite:Error`
    remote isolated function listClassifications(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("classification", queries);
    }

    # Creates a class.
    #
    # + payload - Fields of the class
    # + options - Options of the request
    # + return - The ID and URL of the new class, or a `netsuite:Error`
    remote isolated function createClassification(netsuite:Classification payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("classification", payload, options);
    }

    # Updates the given fields of a class.
    #
    # + id - Internal ID of the class, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateClassification(string id, netsuite:Classification payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("classification", id, payload, options);
    }

    # Creates the class with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the class, with or without the `eid:` prefix
    # + payload - Fields of the class
    # + options - Options of the request
    # + return - The ID and URL of the class if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertClassification(string externalId, netsuite:Classification payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("classification", externalId, payload, options);
    }

    # Deletes a class.
    #
    # + id - Internal ID of the class, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteClassification(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("classification", id);
    }

    # Gets a location.
    #
    # + id - Internal ID of the location, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The location, or a `netsuite:Error`
    remote isolated function getLocation(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Location|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("location", id, queries);
        netsuite:Location|error value = result.cloneWithType();
        return value is error ? conversionError("location", value) : value;
    }

    # Lists locations. Each item carries the `id` and `links` of a location.
    #
    # + queries - Filter and paging options
    # + return - A page of locations, or a `netsuite:Error`
    remote isolated function listLocations(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("location", queries);
    }

    # Creates a location.
    #
    # + payload - Fields of the location
    # + options - Options of the request
    # + return - The ID and URL of the new location, or a `netsuite:Error`
    remote isolated function createLocation(netsuite:Location payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("location", payload, options);
    }

    # Updates the given fields of a location.
    #
    # + id - Internal ID of the location, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateLocation(string id, netsuite:Location payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("location", id, payload, options);
    }

    # Creates the location with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the location, with or without the `eid:` prefix
    # + payload - Fields of the location
    # + options - Options of the request
    # + return - The ID and URL of the location if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertLocation(string externalId, netsuite:Location payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("location", externalId, payload, options);
    }

    # Deletes a location.
    #
    # + id - Internal ID of the location, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteLocation(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("location", id);
    }

    # Gets a website.
    #
    # + id - Internal ID of the website, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The website, or a `netsuite:Error`
    remote isolated function getWebSite(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:WebSite|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("webSite", id, queries);
        netsuite:WebSite|error value = result.cloneWithType();
        return value is error ? conversionError("website", value) : value;
    }

    # Lists websites. Each item carries the `id` and `links` of a website.
    #
    # + queries - Filter and paging options
    # + return - A page of websites, or a `netsuite:Error`
    remote isolated function listWebSites(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("webSite", queries);
    }

    # Creates a website.
    #
    # + payload - Fields of the website
    # + options - Options of the request
    # + return - The ID and URL of the new website, or a `netsuite:Error`
    remote isolated function createWebSite(netsuite:WebSite payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("webSite", payload, options);
    }

    # Updates the given fields of a website.
    #
    # + id - Internal ID of the website, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateWebSite(string id, netsuite:WebSite payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("webSite", id, payload, options);
    }

    # Creates the website with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the website, with or without the `eid:` prefix
    # + payload - Fields of the website
    # + options - Options of the request
    # + return - The ID and URL of the website if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertWebSite(string externalId, netsuite:WebSite payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("webSite", externalId, payload, options);
    }

    # Deletes a website.
    #
    # + id - Internal ID of the website, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteWebSite(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("webSite", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
