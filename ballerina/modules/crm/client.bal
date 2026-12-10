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

# Client of the CRM records of Oracle NetSuite, with typed operations: campaigns, support cases, activities and messages.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {label: "Oracle NetSuite CRM", iconPath: "icon.png"}
public isolated client class Client {
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {
        self.genericClient = check new (config);
    }

    # Gets a campaign.
    #
    # + id - Internal ID of the campaign, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign, or a `netsuite:Error`
    remote isolated function getCampaign(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Campaign|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaign", id, queries);
        netsuite:Campaign|error value = result.cloneWithType();
        return value is error ? conversionError("campaign", value) : value;
    }

    # Lists campaigns. Each item carries the `id` and `links` of a campaign.
    #
    # + queries - Filter and paging options
    # + return - A page of campaigns, or a `netsuite:Error`
    remote isolated function listCampaigns(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaign", queries);
    }

    # Creates a campaign.
    #
    # + payload - Fields of the campaign
    # + options - Options of the request
    # + return - The ID and URL of the new campaign, or a `netsuite:Error`
    remote isolated function createCampaign(netsuite:Campaign payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaign", payload, options);
    }

    # Updates the given fields of a campaign.
    #
    # + id - Internal ID of the campaign, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaign(string id, netsuite:Campaign payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaign", id, payload, options);
    }

    # Creates the campaign with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign, with or without the `eid:` prefix
    # + payload - Fields of the campaign
    # + options - Options of the request
    # + return - The ID and URL of the campaign if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaign(string externalId, netsuite:Campaign payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaign", externalId, payload, options);
    }

    # Deletes a campaign.
    #
    # + id - Internal ID of the campaign, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaign(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaign", id);
    }

    # Gets a campaign audience.
    #
    # + id - Internal ID of the campaign audience, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign audience, or a `netsuite:Error`
    remote isolated function getCampaignAudience(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignAudience|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignAudience", id, queries);
        netsuite:CampaignAudience|error value = result.cloneWithType();
        return value is error ? conversionError("campaign audience", value) : value;
    }

    # Lists campaign audiences. Each item carries the `id` and `links` of a campaign audience.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign audiences, or a `netsuite:Error`
    remote isolated function listCampaignAudiences(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignAudience", queries);
    }

    # Creates a campaign audience.
    #
    # + payload - Fields of the campaign audience
    # + options - Options of the request
    # + return - The ID and URL of the new campaign audience, or a `netsuite:Error`
    remote isolated function createCampaignAudience(netsuite:CampaignAudience payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignAudience", payload, options);
    }

    # Updates the given fields of a campaign audience.
    #
    # + id - Internal ID of the campaign audience, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignAudience(string id, netsuite:CampaignAudience payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignAudience", id, payload, options);
    }

    # Creates the campaign audience with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign audience, with or without the `eid:` prefix
    # + payload - Fields of the campaign audience
    # + options - Options of the request
    # + return - The ID and URL of the campaign audience if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignAudience(string externalId, netsuite:CampaignAudience payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignAudience", externalId, payload, options);
    }

    # Deletes a campaign audience.
    #
    # + id - Internal ID of the campaign audience, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignAudience(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignAudience", id);
    }

    # Gets a campaign category.
    #
    # + id - Internal ID of the campaign category, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign category, or a `netsuite:Error`
    remote isolated function getCampaignCategory(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignCategory|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignCategory", id, queries);
        netsuite:CampaignCategory|error value = result.cloneWithType();
        return value is error ? conversionError("campaign category", value) : value;
    }

    # Lists campaign categories. Each item carries the `id` and `links` of a campaign category.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign categories, or a `netsuite:Error`
    remote isolated function listCampaignCategories(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignCategory", queries);
    }

    # Creates a campaign category.
    #
    # + payload - Fields of the campaign category
    # + options - Options of the request
    # + return - The ID and URL of the new campaign category, or a `netsuite:Error`
    remote isolated function createCampaignCategory(netsuite:CampaignCategory payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignCategory", payload, options);
    }

    # Updates the given fields of a campaign category.
    #
    # + id - Internal ID of the campaign category, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignCategory(string id, netsuite:CampaignCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignCategory", id, payload, options);
    }

    # Creates the campaign category with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign category, with or without the `eid:` prefix
    # + payload - Fields of the campaign category
    # + options - Options of the request
    # + return - The ID and URL of the campaign category if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignCategory(string externalId, netsuite:CampaignCategory payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignCategory", externalId, payload, options);
    }

    # Deletes a campaign category.
    #
    # + id - Internal ID of the campaign category, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignCategory(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignCategory", id);
    }

    # Gets a campaign channel.
    #
    # + id - Internal ID of the campaign channel, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign channel, or a `netsuite:Error`
    remote isolated function getCampaignChannel(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignChannel|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignChannel", id, queries);
        netsuite:CampaignChannel|error value = result.cloneWithType();
        return value is error ? conversionError("campaign channel", value) : value;
    }

    # Lists campaign channels. Each item carries the `id` and `links` of a campaign channel.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign channels, or a `netsuite:Error`
    remote isolated function listCampaignChannels(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignChannel", queries);
    }

    # Creates a campaign channel.
    #
    # + payload - Fields of the campaign channel
    # + options - Options of the request
    # + return - The ID and URL of the new campaign channel, or a `netsuite:Error`
    remote isolated function createCampaignChannel(netsuite:CampaignChannel payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignChannel", payload, options);
    }

    # Updates the given fields of a campaign channel.
    #
    # + id - Internal ID of the campaign channel, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignChannel(string id, netsuite:CampaignChannel payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignChannel", id, payload, options);
    }

    # Creates the campaign channel with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign channel, with or without the `eid:` prefix
    # + payload - Fields of the campaign channel
    # + options - Options of the request
    # + return - The ID and URL of the campaign channel if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignChannel(string externalId, netsuite:CampaignChannel payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignChannel", externalId, payload, options);
    }

    # Deletes a campaign channel.
    #
    # + id - Internal ID of the campaign channel, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignChannel(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignChannel", id);
    }

    # Gets a campaign family.
    #
    # + id - Internal ID of the campaign family, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign family, or a `netsuite:Error`
    remote isolated function getCampaignFamily(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignFamily|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignFamily", id, queries);
        netsuite:CampaignFamily|error value = result.cloneWithType();
        return value is error ? conversionError("campaign family", value) : value;
    }

    # Lists campaign families. Each item carries the `id` and `links` of a campaign family.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign families, or a `netsuite:Error`
    remote isolated function listCampaignFamilies(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignFamily", queries);
    }

    # Creates a campaign family.
    #
    # + payload - Fields of the campaign family
    # + options - Options of the request
    # + return - The ID and URL of the new campaign family, or a `netsuite:Error`
    remote isolated function createCampaignFamily(netsuite:CampaignFamily payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignFamily", payload, options);
    }

    # Updates the given fields of a campaign family.
    #
    # + id - Internal ID of the campaign family, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignFamily(string id, netsuite:CampaignFamily payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignFamily", id, payload, options);
    }

    # Creates the campaign family with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign family, with or without the `eid:` prefix
    # + payload - Fields of the campaign family
    # + options - Options of the request
    # + return - The ID and URL of the campaign family if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignFamily(string externalId, netsuite:CampaignFamily payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignFamily", externalId, payload, options);
    }

    # Deletes a campaign family.
    #
    # + id - Internal ID of the campaign family, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignFamily(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignFamily", id);
    }

    # Gets a campaign offer.
    #
    # + id - Internal ID of the campaign offer, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign offer, or a `netsuite:Error`
    remote isolated function getCampaignOffer(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignOffer|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignOffer", id, queries);
        netsuite:CampaignOffer|error value = result.cloneWithType();
        return value is error ? conversionError("campaign offer", value) : value;
    }

    # Lists campaign offers. Each item carries the `id` and `links` of a campaign offer.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign offers, or a `netsuite:Error`
    remote isolated function listCampaignOffers(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignOffer", queries);
    }

    # Creates a campaign offer.
    #
    # + payload - Fields of the campaign offer
    # + options - Options of the request
    # + return - The ID and URL of the new campaign offer, or a `netsuite:Error`
    remote isolated function createCampaignOffer(netsuite:CampaignOffer payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignOffer", payload, options);
    }

    # Updates the given fields of a campaign offer.
    #
    # + id - Internal ID of the campaign offer, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignOffer(string id, netsuite:CampaignOffer payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignOffer", id, payload, options);
    }

    # Creates the campaign offer with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign offer, with or without the `eid:` prefix
    # + payload - Fields of the campaign offer
    # + options - Options of the request
    # + return - The ID and URL of the campaign offer if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignOffer(string externalId, netsuite:CampaignOffer payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignOffer", externalId, payload, options);
    }

    # Deletes a campaign offer.
    #
    # + id - Internal ID of the campaign offer, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignOffer(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignOffer", id);
    }

    # Gets a campaign response.
    #
    # + id - Internal ID of the campaign response, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign response, or a `netsuite:Error`
    remote isolated function getCampaignResponse(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignResponse|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignResponse", id, queries);
        netsuite:CampaignResponse|error value = result.cloneWithType();
        return value is error ? conversionError("campaign response", value) : value;
    }

    # Lists campaign responses. Each item carries the `id` and `links` of a campaign response.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign responses, or a `netsuite:Error`
    remote isolated function listCampaignResponses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignResponse", queries);
    }

    # Creates a campaign response.
    #
    # + payload - Fields of the campaign response
    # + options - Options of the request
    # + return - The ID and URL of the new campaign response, or a `netsuite:Error`
    remote isolated function createCampaignResponse(netsuite:CampaignResponse payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignResponse", payload, options);
    }

    # Updates the given fields of a campaign response.
    #
    # + id - Internal ID of the campaign response, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignResponse(string id, netsuite:CampaignResponse payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignResponse", id, payload, options);
    }

    # Creates the campaign response with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign response, with or without the `eid:` prefix
    # + payload - Fields of the campaign response
    # + options - Options of the request
    # + return - The ID and URL of the campaign response if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignResponse(string externalId, netsuite:CampaignResponse payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignResponse", externalId, payload, options);
    }

    # Deletes a campaign response.
    #
    # + id - Internal ID of the campaign response, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignResponse(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignResponse", id);
    }

    # Gets a campaign search engine.
    #
    # + id - Internal ID of the campaign search engine, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign search engine, or a `netsuite:Error`
    remote isolated function getCampaignSearchEngine(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignSearchEngine|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignSearchEngine", id, queries);
        netsuite:CampaignSearchEngine|error value = result.cloneWithType();
        return value is error ? conversionError("campaign search engine", value) : value;
    }

    # Lists campaign search engines. Each item carries the `id` and `links` of a campaign search engine.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign search engines, or a `netsuite:Error`
    remote isolated function listCampaignSearchEngines(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignSearchEngine", queries);
    }

    # Creates a campaign search engine.
    #
    # + payload - Fields of the campaign search engine
    # + options - Options of the request
    # + return - The ID and URL of the new campaign search engine, or a `netsuite:Error`
    remote isolated function createCampaignSearchEngine(netsuite:CampaignSearchEngine payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignSearchEngine", payload, options);
    }

    # Updates the given fields of a campaign search engine.
    #
    # + id - Internal ID of the campaign search engine, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignSearchEngine(string id, netsuite:CampaignSearchEngine payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignSearchEngine", id, payload, options);
    }

    # Creates the campaign search engine with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign search engine, with or without the `eid:` prefix
    # + payload - Fields of the campaign search engine
    # + options - Options of the request
    # + return - The ID and URL of the campaign search engine if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignSearchEngine(string externalId, netsuite:CampaignSearchEngine payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignSearchEngine", externalId, payload, options);
    }

    # Deletes a campaign search engine.
    #
    # + id - Internal ID of the campaign search engine, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignSearchEngine(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignSearchEngine", id);
    }

    # Gets a campaign subscription.
    #
    # + id - Internal ID of the campaign subscription, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign subscription, or a `netsuite:Error`
    remote isolated function getCampaignSubscription(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignSubscription|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignSubscription", id, queries);
        netsuite:CampaignSubscription|error value = result.cloneWithType();
        return value is error ? conversionError("campaign subscription", value) : value;
    }

    # Lists campaign subscriptions. Each item carries the `id` and `links` of a campaign subscription.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign subscriptions, or a `netsuite:Error`
    remote isolated function listCampaignSubscriptions(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignSubscription", queries);
    }

    # Creates a campaign subscription.
    #
    # + payload - Fields of the campaign subscription
    # + options - Options of the request
    # + return - The ID and URL of the new campaign subscription, or a `netsuite:Error`
    remote isolated function createCampaignSubscription(netsuite:CampaignSubscription payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignSubscription", payload, options);
    }

    # Updates the given fields of a campaign subscription.
    #
    # + id - Internal ID of the campaign subscription, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignSubscription(string id, netsuite:CampaignSubscription payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignSubscription", id, payload, options);
    }

    # Creates the campaign subscription with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign subscription, with or without the `eid:` prefix
    # + payload - Fields of the campaign subscription
    # + options - Options of the request
    # + return - The ID and URL of the campaign subscription if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignSubscription(string externalId, netsuite:CampaignSubscription payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignSubscription", externalId, payload, options);
    }

    # Deletes a campaign subscription.
    #
    # + id - Internal ID of the campaign subscription, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignSubscription(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignSubscription", id);
    }

    # Gets a campaign template.
    #
    # + id - Internal ID of the campaign template, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign template, or a `netsuite:Error`
    remote isolated function getCampaignTemplate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignTemplate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignTemplate", id, queries);
        netsuite:CampaignTemplate|error value = result.cloneWithType();
        return value is error ? conversionError("campaign template", value) : value;
    }

    # Lists campaign templates. Each item carries the `id` and `links` of a campaign template.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign templates, or a `netsuite:Error`
    remote isolated function listCampaignTemplates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignTemplate", queries);
    }

    # Creates a campaign template.
    #
    # + payload - Fields of the campaign template
    # + options - Options of the request
    # + return - The ID and URL of the new campaign template, or a `netsuite:Error`
    remote isolated function createCampaignTemplate(netsuite:CampaignTemplate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignTemplate", payload, options);
    }

    # Updates the given fields of a campaign template.
    #
    # + id - Internal ID of the campaign template, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignTemplate(string id, netsuite:CampaignTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignTemplate", id, payload, options);
    }

    # Creates the campaign template with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign template, with or without the `eid:` prefix
    # + payload - Fields of the campaign template
    # + options - Options of the request
    # + return - The ID and URL of the campaign template if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignTemplate(string externalId, netsuite:CampaignTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignTemplate", externalId, payload, options);
    }

    # Deletes a campaign template.
    #
    # + id - Internal ID of the campaign template, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignTemplate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignTemplate", id);
    }

    # Gets a campaign vertical.
    #
    # + id - Internal ID of the campaign vertical, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The campaign vertical, or a `netsuite:Error`
    remote isolated function getCampaignVertical(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CampaignVertical|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("campaignVertical", id, queries);
        netsuite:CampaignVertical|error value = result.cloneWithType();
        return value is error ? conversionError("campaign vertical", value) : value;
    }

    # Lists campaign verticals. Each item carries the `id` and `links` of a campaign vertical.
    #
    # + queries - Filter and paging options
    # + return - A page of campaign verticals, or a `netsuite:Error`
    remote isolated function listCampaignVerticals(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("campaignVertical", queries);
    }

    # Creates a campaign vertical.
    #
    # + payload - Fields of the campaign vertical
    # + options - Options of the request
    # + return - The ID and URL of the new campaign vertical, or a `netsuite:Error`
    remote isolated function createCampaignVertical(netsuite:CampaignVertical payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("campaignVertical", payload, options);
    }

    # Updates the given fields of a campaign vertical.
    #
    # + id - Internal ID of the campaign vertical, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCampaignVertical(string id, netsuite:CampaignVertical payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("campaignVertical", id, payload, options);
    }

    # Creates the campaign vertical with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the campaign vertical, with or without the `eid:` prefix
    # + payload - Fields of the campaign vertical
    # + options - Options of the request
    # + return - The ID and URL of the campaign vertical if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCampaignVertical(string externalId, netsuite:CampaignVertical payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("campaignVertical", externalId, payload, options);
    }

    # Deletes a campaign vertical.
    #
    # + id - Internal ID of the campaign vertical, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCampaignVertical(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("campaignVertical", id);
    }

    # Gets a sales campaign.
    #
    # + id - Internal ID of the sales campaign, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The sales campaign, or a `netsuite:Error`
    remote isolated function getSalesCampaign(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SalesCampaign|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("salesCampaign", id, queries);
        netsuite:SalesCampaign|error value = result.cloneWithType();
        return value is error ? conversionError("sales campaign", value) : value;
    }

    # Creates a sales campaign.
    #
    # + payload - Fields of the sales campaign
    # + options - Options of the request
    # + return - The ID and URL of the new sales campaign, or a `netsuite:Error`
    remote isolated function createSalesCampaign(netsuite:SalesCampaign payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("salesCampaign", payload, options);
    }

    # Updates the given fields of a sales campaign.
    #
    # + id - Internal ID of the sales campaign, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSalesCampaign(string id, netsuite:SalesCampaign payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("salesCampaign", id, payload, options);
    }

    # Creates the sales campaign with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the sales campaign, with or without the `eid:` prefix
    # + payload - Fields of the sales campaign
    # + options - Options of the request
    # + return - The ID and URL of the sales campaign if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSalesCampaign(string externalId, netsuite:SalesCampaign payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("salesCampaign", externalId, payload, options);
    }

    # Deletes a sales campaign.
    #
    # + id - Internal ID of the sales campaign, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSalesCampaign(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("salesCampaign", id);
    }

    # Gets a support case.
    #
    # + id - Internal ID of the support case, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The support case, or a `netsuite:Error`
    remote isolated function getSupportCase(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SupportCase|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("supportCase", id, queries);
        netsuite:SupportCase|error value = result.cloneWithType();
        return value is error ? conversionError("support case", value) : value;
    }

    # Lists support cases. Each item carries the `id` and `links` of a support case.
    #
    # + queries - Filter and paging options
    # + return - A page of support cases, or a `netsuite:Error`
    remote isolated function listSupportCases(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("supportCase", queries);
    }

    # Creates a support case.
    #
    # + payload - Fields of the support case
    # + options - Options of the request
    # + return - The ID and URL of the new support case, or a `netsuite:Error`
    remote isolated function createSupportCase(netsuite:SupportCase payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("supportCase", payload, options);
    }

    # Updates the given fields of a support case.
    #
    # + id - Internal ID of the support case, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSupportCase(string id, netsuite:SupportCase payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("supportCase", id, payload, options);
    }

    # Creates the support case with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the support case, with or without the `eid:` prefix
    # + payload - Fields of the support case
    # + options - Options of the request
    # + return - The ID and URL of the support case if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSupportCase(string externalId, netsuite:SupportCase payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("supportCase", externalId, payload, options);
    }

    # Deletes a support case.
    #
    # + id - Internal ID of the support case, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSupportCase(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("supportCase", id);
    }

    # Gets a support case origin.
    #
    # + id - Internal ID of the support case origin, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The support case origin, or a `netsuite:Error`
    remote isolated function getSupportCaseOrigin(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SupportCaseOrigin|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("supportCaseOrigin", id, queries);
        netsuite:SupportCaseOrigin|error value = result.cloneWithType();
        return value is error ? conversionError("support case origin", value) : value;
    }

    # Lists support case origins. Each item carries the `id` and `links` of a support case origin.
    #
    # + queries - Filter and paging options
    # + return - A page of support case origins, or a `netsuite:Error`
    remote isolated function listSupportCaseOrigins(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("supportCaseOrigin", queries);
    }

    # Creates a support case origin.
    #
    # + payload - Fields of the support case origin
    # + options - Options of the request
    # + return - The ID and URL of the new support case origin, or a `netsuite:Error`
    remote isolated function createSupportCaseOrigin(netsuite:SupportCaseOrigin payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("supportCaseOrigin", payload, options);
    }

    # Updates the given fields of a support case origin.
    #
    # + id - Internal ID of the support case origin, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSupportCaseOrigin(string id, netsuite:SupportCaseOrigin payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("supportCaseOrigin", id, payload, options);
    }

    # Creates the support case origin with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the support case origin, with or without the `eid:` prefix
    # + payload - Fields of the support case origin
    # + options - Options of the request
    # + return - The ID and URL of the support case origin if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSupportCaseOrigin(string externalId, netsuite:SupportCaseOrigin payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("supportCaseOrigin", externalId, payload, options);
    }

    # Deletes a support case origin.
    #
    # + id - Internal ID of the support case origin, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSupportCaseOrigin(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("supportCaseOrigin", id);
    }

    # Gets a support case priority.
    #
    # + id - Internal ID of the support case priority, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The support case priority, or a `netsuite:Error`
    remote isolated function getSupportCasePriority(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SupportCasePriority|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("supportCasePriority", id, queries);
        netsuite:SupportCasePriority|error value = result.cloneWithType();
        return value is error ? conversionError("support case priority", value) : value;
    }

    # Lists support case priorities. Each item carries the `id` and `links` of a support case priority.
    #
    # + queries - Filter and paging options
    # + return - A page of support case priorities, or a `netsuite:Error`
    remote isolated function listSupportCasePriorities(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("supportCasePriority", queries);
    }

    # Creates a support case priority.
    #
    # + payload - Fields of the support case priority
    # + options - Options of the request
    # + return - The ID and URL of the new support case priority, or a `netsuite:Error`
    remote isolated function createSupportCasePriority(netsuite:SupportCasePriority payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("supportCasePriority", payload, options);
    }

    # Updates the given fields of a support case priority.
    #
    # + id - Internal ID of the support case priority, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSupportCasePriority(string id, netsuite:SupportCasePriority payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("supportCasePriority", id, payload, options);
    }

    # Creates the support case priority with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the support case priority, with or without the `eid:` prefix
    # + payload - Fields of the support case priority
    # + options - Options of the request
    # + return - The ID and URL of the support case priority if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSupportCasePriority(string externalId, netsuite:SupportCasePriority payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("supportCasePriority", externalId, payload, options);
    }

    # Deletes a support case priority.
    #
    # + id - Internal ID of the support case priority, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSupportCasePriority(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("supportCasePriority", id);
    }

    # Gets a support case status.
    #
    # + id - Internal ID of the support case status, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The support case status, or a `netsuite:Error`
    remote isolated function getSupportCaseStatus(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SupportCaseStatus|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("supportCaseStatus", id, queries);
        netsuite:SupportCaseStatus|error value = result.cloneWithType();
        return value is error ? conversionError("support case status", value) : value;
    }

    # Lists support case statuses. Each item carries the `id` and `links` of a support case status.
    #
    # + queries - Filter and paging options
    # + return - A page of support case statuses, or a `netsuite:Error`
    remote isolated function listSupportCaseStatuses(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("supportCaseStatus", queries);
    }

    # Creates a support case status.
    #
    # + payload - Fields of the support case status
    # + options - Options of the request
    # + return - The ID and URL of the new support case status, or a `netsuite:Error`
    remote isolated function createSupportCaseStatus(netsuite:SupportCaseStatus payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("supportCaseStatus", payload, options);
    }

    # Updates the given fields of a support case status.
    #
    # + id - Internal ID of the support case status, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSupportCaseStatus(string id, netsuite:SupportCaseStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("supportCaseStatus", id, payload, options);
    }

    # Creates the support case status with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the support case status, with or without the `eid:` prefix
    # + payload - Fields of the support case status
    # + options - Options of the request
    # + return - The ID and URL of the support case status if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSupportCaseStatus(string externalId, netsuite:SupportCaseStatus payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("supportCaseStatus", externalId, payload, options);
    }

    # Deletes a support case status.
    #
    # + id - Internal ID of the support case status, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSupportCaseStatus(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("supportCaseStatus", id);
    }

    # Gets a support case type.
    #
    # + id - Internal ID of the support case type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The support case type, or a `netsuite:Error`
    remote isolated function getSupportCaseType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:SupportCaseType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("supportCaseType", id, queries);
        netsuite:SupportCaseType|error value = result.cloneWithType();
        return value is error ? conversionError("support case type", value) : value;
    }

    # Lists support case types. Each item carries the `id` and `links` of a support case type.
    #
    # + queries - Filter and paging options
    # + return - A page of support case types, or a `netsuite:Error`
    remote isolated function listSupportCaseTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("supportCaseType", queries);
    }

    # Creates a support case type.
    #
    # + payload - Fields of the support case type
    # + options - Options of the request
    # + return - The ID and URL of the new support case type, or a `netsuite:Error`
    remote isolated function createSupportCaseType(netsuite:SupportCaseType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("supportCaseType", payload, options);
    }

    # Updates the given fields of a support case type.
    #
    # + id - Internal ID of the support case type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateSupportCaseType(string id, netsuite:SupportCaseType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("supportCaseType", id, payload, options);
    }

    # Creates the support case type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the support case type, with or without the `eid:` prefix
    # + payload - Fields of the support case type
    # + options - Options of the request
    # + return - The ID and URL of the support case type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertSupportCaseType(string externalId, netsuite:SupportCaseType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("supportCaseType", externalId, payload, options);
    }

    # Deletes a support case type.
    #
    # + id - Internal ID of the support case type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteSupportCaseType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("supportCaseType", id);
    }

    # Gets an issue.
    #
    # + id - Internal ID of the issue, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The issue, or a `netsuite:Error`
    remote isolated function getIssue(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Issue|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("issue", id, queries);
        netsuite:Issue|error value = result.cloneWithType();
        return value is error ? conversionError("issue", value) : value;
    }

    # Lists issues. Each item carries the `id` and `links` of an issue.
    #
    # + queries - Filter and paging options
    # + return - A page of issues, or a `netsuite:Error`
    remote isolated function listIssues(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("issue", queries);
    }

    # Creates an issue.
    #
    # + payload - Fields of the issue
    # + options - Options of the request
    # + return - The ID and URL of the new issue, or a `netsuite:Error`
    remote isolated function createIssue(netsuite:Issue payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("issue", payload, options);
    }

    # Updates the given fields of an issue.
    #
    # + id - Internal ID of the issue, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateIssue(string id, netsuite:Issue payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("issue", id, payload, options);
    }

    # Creates the issue with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the issue, with or without the `eid:` prefix
    # + payload - Fields of the issue
    # + options - Options of the request
    # + return - The ID and URL of the issue if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertIssue(string externalId, netsuite:Issue payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("issue", externalId, payload, options);
    }

    # Deletes an issue.
    #
    # + id - Internal ID of the issue, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteIssue(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("issue", id);
    }

    # Gets a topic.
    #
    # + id - Internal ID of the topic, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The topic, or a `netsuite:Error`
    remote isolated function getTopic(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Topic|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("topic", id, queries);
        netsuite:Topic|error value = result.cloneWithType();
        return value is error ? conversionError("topic", value) : value;
    }

    # Lists topics. Each item carries the `id` and `links` of a topic.
    #
    # + queries - Filter and paging options
    # + return - A page of topics, or a `netsuite:Error`
    remote isolated function listTopics(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("topic", queries);
    }

    # Creates a topic.
    #
    # + payload - Fields of the topic
    # + options - Options of the request
    # + return - The ID and URL of the new topic, or a `netsuite:Error`
    remote isolated function createTopic(netsuite:Topic payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("topic", payload, options);
    }

    # Updates the given fields of a topic.
    #
    # + id - Internal ID of the topic, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTopic(string id, netsuite:Topic payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("topic", id, payload, options);
    }

    # Creates the topic with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the topic, with or without the `eid:` prefix
    # + payload - Fields of the topic
    # + options - Options of the request
    # + return - The ID and URL of the topic if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTopic(string externalId, netsuite:Topic payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("topic", externalId, payload, options);
    }

    # Deletes a topic.
    #
    # + id - Internal ID of the topic, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTopic(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("topic", id);
    }

    # Gets a transcript.
    #
    # + id - Internal ID of the transcript, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The transcript, or a `netsuite:Error`
    remote isolated function getTranscript(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Transcript|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("transcript", id, queries);
        netsuite:Transcript|error value = result.cloneWithType();
        return value is error ? conversionError("transcript", value) : value;
    }

    # Lists transcripts. Each item carries the `id` and `links` of a transcript.
    #
    # + queries - Filter and paging options
    # + return - A page of transcripts, or a `netsuite:Error`
    remote isolated function listTranscripts(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("transcript", queries);
    }

    # Creates a transcript.
    #
    # + payload - Fields of the transcript
    # + options - Options of the request
    # + return - The ID and URL of the new transcript, or a `netsuite:Error`
    remote isolated function createTranscript(netsuite:Transcript payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("transcript", payload, options);
    }

    # Updates the given fields of a transcript.
    #
    # + id - Internal ID of the transcript, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTranscript(string id, netsuite:Transcript payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("transcript", id, payload, options);
    }

    # Creates the transcript with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the transcript, with or without the `eid:` prefix
    # + payload - Fields of the transcript
    # + options - Options of the request
    # + return - The ID and URL of the transcript if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTranscript(string externalId, netsuite:Transcript payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("transcript", externalId, payload, options);
    }

    # Deletes a transcript.
    #
    # + id - Internal ID of the transcript, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTranscript(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("transcript", id);
    }

    # Gets a calendar event.
    #
    # + id - Internal ID of the calendar event, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The calendar event, or a `netsuite:Error`
    remote isolated function getCalendarEvent(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:CalendarEvent|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("calendarEvent", id, queries);
        netsuite:CalendarEvent|error value = result.cloneWithType();
        return value is error ? conversionError("calendar event", value) : value;
    }

    # Lists calendar events. Each item carries the `id` and `links` of a calendar event.
    #
    # + queries - Filter and paging options
    # + return - A page of calendar events, or a `netsuite:Error`
    remote isolated function listCalendarEvents(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("calendarEvent", queries);
    }

    # Creates a calendar event.
    #
    # + payload - Fields of the calendar event
    # + options - Options of the request
    # + return - The ID and URL of the new calendar event, or a `netsuite:Error`
    remote isolated function createCalendarEvent(netsuite:CalendarEvent payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("calendarEvent", payload, options);
    }

    # Updates the given fields of a calendar event.
    #
    # + id - Internal ID of the calendar event, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateCalendarEvent(string id, netsuite:CalendarEvent payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("calendarEvent", id, payload, options);
    }

    # Creates the calendar event with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the calendar event, with or without the `eid:` prefix
    # + payload - Fields of the calendar event
    # + options - Options of the request
    # + return - The ID and URL of the calendar event if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertCalendarEvent(string externalId, netsuite:CalendarEvent payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("calendarEvent", externalId, payload, options);
    }

    # Deletes a calendar event.
    #
    # + id - Internal ID of the calendar event, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteCalendarEvent(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("calendarEvent", id);
    }

    # Gets a phone call.
    #
    # + id - Internal ID of the phone call, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The phone call, or a `netsuite:Error`
    remote isolated function getPhoneCall(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:PhoneCall|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("phoneCall", id, queries);
        netsuite:PhoneCall|error value = result.cloneWithType();
        return value is error ? conversionError("phone call", value) : value;
    }

    # Lists phone calls. Each item carries the `id` and `links` of a phone call.
    #
    # + queries - Filter and paging options
    # + return - A page of phone calls, or a `netsuite:Error`
    remote isolated function listPhoneCalls(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("phoneCall", queries);
    }

    # Creates a phone call.
    #
    # + payload - Fields of the phone call
    # + options - Options of the request
    # + return - The ID and URL of the new phone call, or a `netsuite:Error`
    remote isolated function createPhoneCall(netsuite:PhoneCall payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("phoneCall", payload, options);
    }

    # Updates the given fields of a phone call.
    #
    # + id - Internal ID of the phone call, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updatePhoneCall(string id, netsuite:PhoneCall payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("phoneCall", id, payload, options);
    }

    # Creates the phone call with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the phone call, with or without the `eid:` prefix
    # + payload - Fields of the phone call
    # + options - Options of the request
    # + return - The ID and URL of the phone call if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertPhoneCall(string externalId, netsuite:PhoneCall payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("phoneCall", externalId, payload, options);
    }

    # Deletes a phone call.
    #
    # + id - Internal ID of the phone call, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deletePhoneCall(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("phoneCall", id);
    }

    # Gets a task.
    #
    # + id - Internal ID of the task, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The task, or a `netsuite:Error`
    remote isolated function getTask(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Task|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("task", id, queries);
        netsuite:Task|error value = result.cloneWithType();
        return value is error ? conversionError("task", value) : value;
    }

    # Lists tasks. Each item carries the `id` and `links` of a task.
    #
    # + queries - Filter and paging options
    # + return - A page of tasks, or a `netsuite:Error`
    remote isolated function listTasks(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("task", queries);
    }

    # Creates a task.
    #
    # + payload - Fields of the task
    # + options - Options of the request
    # + return - The ID and URL of the new task, or a `netsuite:Error`
    remote isolated function createTask(netsuite:Task payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("task", payload, options);
    }

    # Updates the given fields of a task.
    #
    # + id - Internal ID of the task, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateTask(string id, netsuite:Task payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("task", id, payload, options);
    }

    # Creates the task with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the task, with or without the `eid:` prefix
    # + payload - Fields of the task
    # + options - Options of the request
    # + return - The ID and URL of the task if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertTask(string externalId, netsuite:Task payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("task", externalId, payload, options);
    }

    # Deletes a task.
    #
    # + id - Internal ID of the task, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteTask(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("task", id);
    }

    # Gets a message.
    #
    # + id - Internal ID of the message, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The message, or a `netsuite:Error`
    remote isolated function getMessage(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Message|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("message", id, queries);
        netsuite:Message|error value = result.cloneWithType();
        return value is error ? conversionError("message", value) : value;
    }

    # Lists messages. Each item carries the `id` and `links` of a message.
    #
    # + queries - Filter and paging options
    # + return - A page of messages, or a `netsuite:Error`
    remote isolated function listMessages(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("message", queries);
    }

    # Creates a message.
    #
    # + payload - Fields of the message
    # + options - Options of the request
    # + return - The ID and URL of the new message, or a `netsuite:Error`
    remote isolated function createMessage(netsuite:Message payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("message", payload, options);
    }

    # Updates the given fields of a message.
    #
    # + id - Internal ID of the message, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateMessage(string id, netsuite:Message payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("message", id, payload, options);
    }

    # Creates the message with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the message, with or without the `eid:` prefix
    # + payload - Fields of the message
    # + options - Options of the request
    # + return - The ID and URL of the message if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertMessage(string externalId, netsuite:Message payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("message", externalId, payload, options);
    }

    # Deletes a message.
    #
    # + id - Internal ID of the message, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteMessage(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("message", id);
    }

    # Gets a goal.
    #
    # + id - Internal ID of the goal, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The goal, or a `netsuite:Error`
    remote isolated function getGoal(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:Goal|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("goal", id, queries);
        netsuite:Goal|error value = result.cloneWithType();
        return value is error ? conversionError("goal", value) : value;
    }

    # Lists goals. Each item carries the `id` and `links` of a goal.
    #
    # + queries - Filter and paging options
    # + return - A page of goals, or a `netsuite:Error`
    remote isolated function listGoals(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("goal", queries);
    }

    # Creates a goal.
    #
    # + payload - Fields of the goal
    # + options - Options of the request
    # + return - The ID and URL of the new goal, or a `netsuite:Error`
    remote isolated function createGoal(netsuite:Goal payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("goal", payload, options);
    }

    # Updates the given fields of a goal.
    #
    # + id - Internal ID of the goal, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateGoal(string id, netsuite:Goal payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("goal", id, payload, options);
    }

    # Creates the goal with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the goal, with or without the `eid:` prefix
    # + payload - Fields of the goal
    # + options - Options of the request
    # + return - The ID and URL of the goal if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertGoal(string externalId, netsuite:Goal payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("goal", externalId, payload, options);
    }

    # Deletes a goal.
    #
    # + id - Internal ID of the goal, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteGoal(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("goal", id);
    }

    # Gets a note type.
    #
    # + id - Internal ID of the note type, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The note type, or a `netsuite:Error`
    remote isolated function getNoteType(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:NoteType|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("noteType", id, queries);
        netsuite:NoteType|error value = result.cloneWithType();
        return value is error ? conversionError("note type", value) : value;
    }

    # Lists note types. Each item carries the `id` and `links` of a note type.
    #
    # + queries - Filter and paging options
    # + return - A page of note types, or a `netsuite:Error`
    remote isolated function listNoteTypes(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("noteType", queries);
    }

    # Creates a note type.
    #
    # + payload - Fields of the note type
    # + options - Options of the request
    # + return - The ID and URL of the new note type, or a `netsuite:Error`
    remote isolated function createNoteType(netsuite:NoteType payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("noteType", payload, options);
    }

    # Updates the given fields of a note type.
    #
    # + id - Internal ID of the note type, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateNoteType(string id, netsuite:NoteType payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("noteType", id, payload, options);
    }

    # Creates the note type with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the note type, with or without the `eid:` prefix
    # + payload - Fields of the note type
    # + options - Options of the request
    # + return - The ID and URL of the note type if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertNoteType(string externalId, netsuite:NoteType payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("noteType", externalId, payload, options);
    }

    # Deletes a note type.
    #
    # + id - Internal ID of the note type, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteNoteType(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("noteType", id);
    }

    # Gets an email template.
    #
    # + id - Internal ID of the email template, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The email template, or a `netsuite:Error`
    remote isolated function getEmailTemplate(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:EmailTemplate|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("emailTemplate", id, queries);
        netsuite:EmailTemplate|error value = result.cloneWithType();
        return value is error ? conversionError("email template", value) : value;
    }

    # Lists email templates. Each item carries the `id` and `links` of an email template.
    #
    # + queries - Filter and paging options
    # + return - A page of email templates, or a `netsuite:Error`
    remote isolated function listEmailTemplates(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("emailTemplate", queries);
    }

    # Creates an email template.
    #
    # + payload - Fields of the email template
    # + options - Options of the request
    # + return - The ID and URL of the new email template, or a `netsuite:Error`
    remote isolated function createEmailTemplate(netsuite:EmailTemplate payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("emailTemplate", payload, options);
    }

    # Updates the given fields of an email template.
    #
    # + id - Internal ID of the email template, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateEmailTemplate(string id, netsuite:EmailTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("emailTemplate", id, payload, options);
    }

    # Creates the email template with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the email template, with or without the `eid:` prefix
    # + payload - Fields of the email template
    # + options - Options of the request
    # + return - The ID and URL of the email template if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertEmailTemplate(string externalId, netsuite:EmailTemplate payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("emailTemplate", externalId, payload, options);
    }

    # Deletes an email template.
    #
    # + id - Internal ID of the email template, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteEmailTemplate(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("emailTemplate", id);
    }

    # Gets an entity group.
    #
    # + id - Internal ID of the entity group, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The entity group, or a `netsuite:Error`
    remote isolated function getEntityGroup(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:EntityGroup|netsuite:Error {
        map<json> result = check self.genericClient->getRecord("entityGroup", id, queries);
        netsuite:EntityGroup|error value = result.cloneWithType();
        return value is error ? conversionError("entity group", value) : value;
    }

    # Lists entity groups. Each item carries the `id` and `links` of an entity group.
    #
    # + queries - Filter and paging options
    # + return - A page of entity groups, or a `netsuite:Error`
    remote isolated function listEntityGroups(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {
        return self.genericClient->listRecords("entityGroup", queries);
    }

    # Creates an entity group.
    #
    # + payload - Fields of the entity group
    # + options - Options of the request
    # + return - The ID and URL of the new entity group, or a `netsuite:Error`
    remote isolated function createEntityGroup(netsuite:EntityGroup payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {
        return self.genericClient->createRecord("entityGroup", payload, options);
    }

    # Updates the given fields of an entity group.
    #
    # + id - Internal ID of the entity group, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateEntityGroup(string id, netsuite:EntityGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {
        return self.genericClient->updateRecord("entityGroup", id, payload, options);
    }

    # Creates the entity group with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the entity group, with or without the `eid:` prefix
    # + payload - Fields of the entity group
    # + options - Options of the request
    # + return - The ID and URL of the entity group if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertEntityGroup(string externalId, netsuite:EntityGroup payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {
        return self.genericClient->upsertRecord("entityGroup", externalId, payload, options);
    }

    # Deletes an entity group.
    #
    # + id - Internal ID of the entity group, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteEntityGroup(string id) returns netsuite:Error? {
        return self.genericClient->deleteRecord("entityGroup", id);
    }
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
