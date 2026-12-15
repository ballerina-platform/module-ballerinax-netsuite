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

import ballerina/http;
import ballerina/time;

# Client of the Oracle NetSuite connector. It works with NetSuite records, SuiteQL queries, asynchronous jobs and
# RESTlets through SuiteTalk REST web services.
@display {label: "Oracle NetSuite", iconPath: "icon.png"}
public isolated client class Client {
    private final http:Client restClient;
    private final http:Client restletClient;
    private final string serviceUrl;
    private final string accountServiceUrl;
    private final string accountRestletUrl;
    private final string restletUrl;
    private final string realm;
    private final OAuth2TokenProvider? tokenProvider;
    private final (TokenBasedAuthConfig & readonly)? tbaConfig;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(ConnectionConfig config) returns Error? {
        string host = check accountHost(config.accountId);
        if config.auth is TokenBasedAuthConfig && config?.retryConfig !is () {
            // A retried request would repeat the nonce and timestamp of its signature, which NetSuite rejects
            return error Error("The retry configuration is not supported with token-based authentication, "
                + "because every attempt needs a new signature");
        }
        string? serviceUrl = config?.serviceUrl;
        string? restletUrl = config?.restletUrl;
        // NetSuite checks the audience of the client assertion and the URL of a token-based signature against
        // its own URLs, also when the requests are sent through a proxy or gateway
        self.accountServiceUrl = string `https://${host}.suitetalk.api.netsuite.com`;
        self.accountRestletUrl = string `https://${host}.restlets.api.netsuite.com`;
        self.serviceUrl = trimBaseUrl(serviceUrl ?: self.accountServiceUrl);
        self.restletUrl = trimBaseUrl(restletUrl ?: self.accountRestletUrl);
        self.realm = accountRealm(config.accountId);

        http:ClientConfiguration httpConfig = {
            httpVersion: config.httpVersion,
            http1Settings: config.http1Settings,
            http2Settings: config.http2Settings,
            timeout: config.timeout,
            forwarded: config.forwarded,
            poolConfig: config?.poolConfig,
            cache: {enabled: false},
            compression: config.compression,
            circuitBreaker: config?.circuitBreaker,
            retryConfig: config?.retryConfig,
            responseLimits: config.responseLimits,
            secureSocket: config?.secureSocket,
            proxy: config?.proxy,
            socketConfig: config.socketConfig
        };
        http:Client|http:ClientError restClient = new (self.serviceUrl, httpConfig);
        if restClient is http:ClientError {
            return error Error("Failed to initialize the NetSuite REST client", restClient);
        }
        self.restClient = restClient;
        http:Client|http:ClientError restletClient = new (self.restletUrl, httpConfig);
        if restletClient is http:ClientError {
            return error Error("Failed to initialize the NetSuite RESTlet client", restletClient);
        }
        self.restletClient = restletClient;

        OAuth2ClientCredentialsConfig|TokenBasedAuthConfig auth = config.auth;
        if auth is OAuth2ClientCredentialsConfig {
            if auth.scopes.length() == 0 {
                return error Error("At least one OAuth 2.0 scope is required");
            }
            // Fail at start-up, not on the first request, when the private key is unreadable
            _ = check decodePrivateKey(auth.privateKey);
            self.tokenProvider = new (restClient, auth.cloneReadOnly(), self.accountServiceUrl);
            self.tbaConfig = ();
        } else {
            self.tokenProvider = ();
            self.tbaConfig = auth.cloneReadOnly();
        }
    }

    # Gets a record.
    #
    # + recordType - Record type, for example `customer` or `salesOrder`
    # + id - Internal ID of the record, or its external ID prefixed with `eid:`
    # + queries - Query options
    # + return - The record, or a `netsuite:Error`. Convert it to a record type of your own with `cloneWithType`
    remote isolated function getRecord(string recordType, string id, *GetRecordQueries queries)
            returns map<json>|Error {
        string path = check recordPath(recordType, id);
        QueryParam[] params = [];
        boolean? expandSubResources = queries?.expandSubResources;
        if expandSubResources is boolean {
            params.push(["expandSubResources", expandSubResources.toString()]);
        }
        boolean? simpleEnumFormat = queries?.simpleEnumFormat;
        if simpleEnumFormat is boolean {
            params.push(["simpleEnumFormat", simpleEnumFormat.toString()]);
        }
        addList(params, "fields", queries?.fields);
        http:Response response = check self.send(http:GET, path, params);
        return toObject(check readJson(response));
    }

    # Lists the records of a record type. Each item carries the `id` and `links` of a record.
    #
    # + recordType - Record type, for example `customer`
    # + queries - Filter and paging options
    # + return - A page of records, or a `netsuite:Error`
    remote isolated function listRecords(string recordType, *ListRecordsQueries queries)
            returns RecordCollection|Error {
        string path = check recordPath(recordType);
        QueryParam[] params = [];
        addPaging(params, queries);
        http:Response response = check self.send(http:GET, path, params);
        return toRecordCollection(check readJson(response));
    }

    # Creates a record.
    #
    # + recordType - Record type, for example `customer`
    # + payload - Fields of the record
    # + options - Options of the request
    # + return - The ID and URL of the new record, or a `netsuite:Error`
    remote isolated function createRecord(string recordType, record {} payload, *CreateOptions options)
            returns RecordLocation|Error {
        string path = check recordPath(recordType);
        QueryParam[] params = [];
        addList(params, "replace", options?.replace);
        http:Response response = check self.send(http:POST, path, params, validationHeaders(options),
            payload.toJson());
        RecordLocation? location = check toRecordLocation(response);
        if location is () {
            return error Error("NetSuite created the record but returned no Location header");
        }
        return location;
    }

    # Updates the given fields of a record.
    #
    # + recordType - Record type, for example `customer`
    # + id - Internal ID of the record, or its external ID prefixed with `eid:`
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function updateRecord(string recordType, string id, record {} payload,
            *UpdateOptions options) returns Error? {
        string path = check recordPath(recordType, id);
        _ = check self.send(http:PATCH, path, updateParams(options), validationHeaders(options), payload.toJson());
    }

    # Creates the record with the given external ID, or updates it if it exists.
    #
    # + recordType - Record type, for example `customer`
    # + externalId - External ID of the record, with or without the `eid:` prefix
    # + payload - Fields of the record
    # + options - Options of the request
    # + return - The ID and URL of the record if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsertRecord(string recordType, string externalId, record {} payload,
            *UpdateOptions options) returns RecordLocation|Error? {
        check validateName(recordType, "record type");
        string path = string `${RECORD_PATH}/${recordType}/${check externalIdSegment(externalId)}`;
        http:Response response = check self.send(http:PUT, path, updateParams(options),
            validationHeaders(options), payload.toJson());
        return toRecordLocation(response);
    }

    # Deletes a record.
    #
    # + recordType - Record type, for example `customer`
    # + id - Internal ID of the record, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function deleteRecord(string recordType, string id) returns Error? {
        string path = check recordPath(recordType, id);
        _ = check self.send(http:DELETE, path);
    }

    # Creates up to 100 records in one asynchronous batch job.
    #
    # + recordType - Record type, for example `customer`
    # + records - Records to create
    # + options - Options of the batch
    # + return - The job that processes the batch, or a `netsuite:Error`
    remote isolated function createRecords(string recordType, record {}[] records, *BatchOptions options)
            returns AsyncJobReference|Error {
        return self.sendBatch(http:POST, recordType, records, options);
    }

    # Updates up to 100 records in one asynchronous batch job. Each record needs its `id` or `externalId`.
    #
    # + recordType - Record type, for example `customer`
    # + records - Records to update, each with the fields to change
    # + options - Options of the batch
    # + return - The job that processes the batch, or a `netsuite:Error`
    remote isolated function updateRecords(string recordType, record {}[] records, *BatchOptions options)
            returns AsyncJobReference|Error {
        return self.sendBatch(http:PATCH, recordType, records, options);
    }

    # Creates or updates up to 100 records in one asynchronous batch job. Each record needs its `externalId`.
    #
    # + recordType - Record type, for example `customer`
    # + records - Records to create or update
    # + options - Options of the batch
    # + return - The job that processes the batch, or a `netsuite:Error`
    remote isolated function upsertRecords(string recordType, record {}[] records, *BatchOptions options)
            returns AsyncJobReference|Error {
        return self.sendBatch(http:PUT, recordType, records, options);
    }

    # Gets up to 100 records in one asynchronous batch job.
    #
    # + recordType - Record type, for example `customer`
    # + ids - Internal IDs of the records, or external IDs prefixed with `eid:`
    # + options - Options of the batch
    # + return - The job that processes the batch, or a `netsuite:Error`
    remote isolated function getRecords(string recordType, string[] ids, *BatchOptions options)
            returns AsyncJobReference|Error {
        string path = check recordPath(recordType);
        QueryParam[] params = [["expandRecords", "true"], ["ids", check joinIds(ids)]];
        return toBatchJob(self.send(http:GET, path, params, batchHeaders(options)));
    }

    # Deletes up to 100 records in one asynchronous batch job.
    #
    # + recordType - Record type, for example `customer`
    # + ids - Internal IDs of the records, or external IDs prefixed with `eid:`
    # + options - Options of the batch
    # + return - The job that processes the batch, or a `netsuite:Error`
    remote isolated function deleteRecords(string recordType, string[] ids, *BatchOptions options)
            returns AsyncJobReference|Error {
        string path = check recordPath(recordType);
        QueryParam[] params = [["ids", check joinIds(ids)]];
        return toBatchJob(self.send(http:DELETE, path, params, batchHeaders(options)));
    }

    # Gets the status of an asynchronous job.
    #
    # + jobId - ID of the job
    # + return - The job, or a `netsuite:Error`
    remote isolated function getAsyncJob(string jobId) returns AsyncJob|Error {
        string path = string `${ASYNC_PATH}/${check idSegment(jobId)}`;
        http:Response response = check self.send(http:GET, path);
        return toAsyncJob(check readJson(response));
    }

    # Lists the tasks of an asynchronous job. A batch job has one task per record.
    #
    # + jobId - ID of the job
    # + return - The tasks of the job, or a `netsuite:Error`
    remote isolated function listAsyncJobTasks(string jobId) returns AsyncJobTaskCollection|Error {
        string path = string `${ASYNC_PATH}/${check idSegment(jobId)}/task`;
        http:Response response = check self.send(http:GET, path);
        AsyncJobTaskCollection tasks = check toAsyncJobTaskCollection(check readJson(response));
        // A task of the list carries links only, so take its ID from the link to the task
        foreach AsyncJobTask task in tasks.items {
            if task.id == "" {
                task.id = idFromSelfLink(task?.links);
            }
        }
        return tasks;
    }

    # Gets the status of a task of an asynchronous job.
    #
    # + jobId - ID of the job
    # + taskId - ID of the task
    # + return - The task, or a `netsuite:Error`
    remote isolated function getAsyncJobTask(string jobId, string taskId) returns AsyncJobTask|Error {
        string path = string `${ASYNC_PATH}/${check idSegment(jobId)}/task/${check idSegment(taskId)}`;
        http:Response response = check self.send(http:GET, path);
        return toAsyncJobTask(check readJson(response));
    }

    # Gets the result of a task of an asynchronous job: the response that the same request would have returned
    # if it had run synchronously.
    #
    # + jobId - ID of the job
    # + taskId - ID of the task
    # + return - The response body of the task (`()` if it has none), or a `netsuite:Error`
    remote isolated function getAsyncJobTaskResult(string jobId, string taskId) returns json|Error {
        string path = string `${ASYNC_PATH}/${check idSegment(jobId)}/task/${check idSegment(taskId)}/result`;
        http:Response response = check self.send(http:GET, path);
        return readJson(response);
    }

    # Creates a record from another record, for example an invoice from a sales order.
    #
    # + sourceType - Record type of the source record, for example `salesOrder`
    # + id - Internal ID of the source record, or its external ID prefixed with `eid:`
    # + targetType - Record type to create, for example `invoice`
    # + payload - Fields to set on the new record
    # + options - Options of the request
    # + return - The ID and URL of the new record if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transformRecord(string sourceType, string id, string targetType,
            record {} payload = {}, *CreateOptions options) returns RecordLocation|Error? {
        string path = check transformPath(sourceType, id, targetType);
        QueryParam[] params = [];
        addList(params, "replace", options?.replace);
        http:Response response = check self.send(http:POST, path, params, validationHeaders(options),
            payload.toJson());
        return toRecordLocation(response);
    }

    # Gets the record that a transformation would create, with its fields filled in, without saving it.
    #
    # + sourceType - Record type of the source record, for example `salesOrder`
    # + id - Internal ID of the source record, or its external ID prefixed with `eid:`
    # + targetType - Record type to create, for example `invoice`
    # + payload - Fields to set on the new record
    # + queries - Query options
    # + return - The prefilled record, or a `netsuite:Error`
    remote isolated function getTransformForm(string sourceType, string id, string targetType,
            record {} payload = {}, *FormQueries queries) returns map<json>|Error {
        string path = check transformPath(sourceType, id, targetType);
        http:Response response = check self.send(http:POST, path, formParams(queries),
            {[HEADER_ACCEPT]: MEDIA_CREATE_FORM}, payload.toJson());
        return toObject(check readJson(response));
    }

    # Gets a new record of a record type with its default values filled in, without saving it.
    #
    # + recordType - Record type, for example `salesOrder`
    # + payload - Fields to set before NetSuite fills in the defaults
    # + queries - Query options
    # + return - The prefilled record, or a `netsuite:Error`
    remote isolated function getCreateForm(string recordType, record {} payload = {}, *FormQueries queries)
            returns map<json>|Error {
        string path = check recordPath(recordType);
        http:Response response = check self.send(http:POST, path, formParams(queries),
            {[HEADER_ACCEPT]: MEDIA_CREATE_FORM}, payload.toJson());
        return toObject(check readJson(response));
    }

    # Gets an existing record as it would be after the given changes, without saving it.
    #
    # + recordType - Record type, for example `salesOrder`
    # + id - Internal ID of the record, or its external ID prefixed with `eid:`
    # + payload - Changes to apply
    # + queries - Query options
    # + return - The recalculated record, or a `netsuite:Error`
    remote isolated function getEditForm(string recordType, string id, record {} payload = {},
            *FormQueries queries) returns map<json>|Error {
        string path = check recordPath(recordType, id);
        http:Response response = check self.send(http:PATCH, path, formParams(queries),
            {[HEADER_ACCEPT]: MEDIA_EDIT_FORM}, payload.toJson());
        return toObject(check readJson(response));
    }

    # Gets the values that the given select fields of a record type accept.
    #
    # + recordType - Record type, for example `customer`
    # + fields - Names of the select fields, for example `entityStatus`
    # + id - ID of an existing record to get the options for. Omit it to get the options of a new record
    # + payload - Field values that the options depend on
    # + queries - Filter and paging options
    # + return - The record with the options of each field under `_selectOptions`, or a `netsuite:Error`
    remote isolated function getSelectOptions(string recordType, string[] fields, string? id = (),
            record {} payload = {}, *ListRecordsQueries queries) returns map<json>|Error {
        if fields.length() == 0 {
            return error Error("At least one field is required to get select options");
        }
        string path = check recordPath(recordType, id);
        QueryParam[] params = [];
        addList(params, "fields", fields);
        addPaging(params, queries);
        http:Response response = check self.send(id is () ? http:POST : http:PATCH, path, params,
            {[HEADER_ACCEPT]: MEDIA_SELECT_OPTIONS}, payload.toJson());
        return toObject(check readJson(response));
    }

    # Attaches a contact or a file to a record.
    #
    # + recordType - Record type to attach to, for example `customer`
    # + id - Internal ID of the record to attach to, or its external ID prefixed with `eid:`
    # + attachmentType - Type of the record to attach
    # + attachmentId - Internal ID of the record to attach, or its external ID prefixed with `eid:`
    # + payload - Details of the attachment, for example `{role: {id: "-10"}}` for the role of a contact
    # + return - A `netsuite:Error` if the request fails
    remote isolated function attachRecord(string recordType, string id, AttachmentType attachmentType,
            string attachmentId, record {} payload = {}) returns Error? {
        string path = string `${check recordPath(recordType, id)}/!attach/${attachmentType}`
            + string `/${check idSegment(attachmentId)}`;
        _ = check self.send(http:POST, path, payload = payload.toJson());
    }

    # Detaches a contact or a file from a record.
    #
    # + recordType - Record type to detach from, for example `customer`
    # + id - Internal ID of the record to detach from, or its external ID prefixed with `eid:`
    # + attachmentType - Type of the attached record
    # + attachmentId - Internal ID of the attached record, or its external ID prefixed with `eid:`
    # + return - A `netsuite:Error` if the request fails
    remote isolated function detachRecord(string recordType, string id, AttachmentType attachmentType,
            string attachmentId) returns Error? {
        string path = string `${check recordPath(recordType, id)}/!detach/${attachmentType}`
            + string `/${check idSegment(attachmentId)}`;
        _ = check self.send(http:POST, path);
    }

    # Runs a SuiteQL query and returns the rows as a stream, which fetches the next page when it needs it.
    # NetSuite returns at most 100,000 rows for a query.
    #
    # + query - SuiteQL query, for example `SELECT id, companyname FROM customer WHERE isinactive = 'F'`
    # + pageSize - Number of rows to fetch in a request (1 to 1000)
    # + return - A stream of rows, or a `netsuite:Error` if the query fails
    remote isolated function executeSuiteQL(string query, int pageSize = 1000)
            returns stream<map<json>, Error?>|Error {
        if query.trim() == "" {
            return error Error("The SuiteQL query must not be empty");
        }
        if pageSize < 1 || pageSize > 1000 {
            return error Error("The page size of a SuiteQL query must be between 1 and 1000");
        }
        SuiteQlPage firstPage = check self.fetchSuiteQlPage(query, pageSize, 0);
        SuiteQlStream rows = new (self, query, pageSize, firstPage);
        stream<map<json>, Error?> result = new (rows);
        return result;
    }

    # Lists the record types of the account, custom record types included.
    #
    # + return - The record types, or a `netsuite:Error`
    remote isolated function getRecordTypes() returns RecordType[]|Error {
        http:Response response = check self.send(http:GET, string `${RECORD_PATH}/metadata-catalog`,
            headers = {[HEADER_ACCEPT]: MEDIA_JSON});
        map<json> catalog = check toObject(check readJson(response));
        json items = catalog["items"];
        return toRecordTypes(items is json[] ? items : []);
    }

    # Gets the metadata of a record type: its fields, sublists and subrecords, custom fields included.
    #
    # + recordType - Record type, for example `customer`
    # + format - Format of the metadata
    # + return - The metadata in the given format, or a `netsuite:Error`
    remote isolated function getRecordMetadata(string recordType, MetadataFormat format = OPENAPI)
            returns map<json>|Error {
        check validateName(recordType, "record type");
        http:Response response = check self.send(http:GET, string `${RECORD_PATH}/metadata-catalog/${recordType}`,
            headers = {[HEADER_ACCEPT]: format});
        return toObject(check readJson(response));
    }

    # Gets the current time of the NetSuite server in UTC.
    #
    # + return - The time, for example `2026-03-26T16:21:00.000Z`, or a `netsuite:Error`
    remote isolated function getServerTime() returns string|Error {
        http:Response response = check self.send(http:GET, string `${SYSTEM_PATH}/serverTime`);
        map<json> payload = check toObject(check readJson(response));
        json serverTime = payload["serverTime"];
        if serverTime !is string {
            return error Error("NetSuite returned no server time");
        }
        return serverTime;
    }

    # Gets the concurrency limits of the account and of the integration. NetSuite returns them to administrators.
    #
    # + return - The limits, or a `netsuite:Error`
    remote isolated function getGovernanceLimits() returns GovernanceLimits|Error {
        http:Response response = check self.send(http:GET, string `${SYSTEM_PATH}/governanceLimits`);
        return toGovernanceLimits(check readJson(response));
    }

    # Calls a RESTlet: a SuiteScript that is deployed in the account. With OAuth 2.0, the `restlets` scope is
    # required.
    #
    # + scriptId - ID of the script, for example `customscript_orders` or `142`
    # + deploymentId - ID of the script deployment, for example `customdeploy_orders` or `1`
    # + method - HTTP method that the RESTlet implements
    # + payload - Request body for `POST` and `PUT`
    # + params - Additional query parameters that the RESTlet reads
    # + return - The response body as JSON if it is JSON and as a string otherwise (`()` if there is none),
    # or a `netsuite:Error`
    remote isolated function callRestlet(string scriptId, string deploymentId, RestletMethod method = GET,
            json payload = (), map<string> params = {}) returns json|Error {
        if scriptId.trim() == "" || deploymentId.trim() == "" {
            return error Error("The script ID and the deployment ID of a RESTlet must not be empty");
        }
        QueryParam[] queryParams = [["script", scriptId.trim()], ["deploy", deploymentId.trim()]];
        foreach [string, string] [name, value] in params.entries() {
            if name == "script" || name == "deploy" {
                return error Error(string `The RESTlet parameter '${name}' is set from the script and deployment IDs`);
            }
            queryParams.push([name, value]);
        }
        boolean hasBody = method == POST || method == PUT;
        http:Response response = check self.send(method, RESTLET_PATH, queryParams,
            payload = hasBody ? (payload is () ? {} : payload) : (), restlet = true);
        return readJsonOrText(response);
    }

    // Fetches one page of the result of a SuiteQL query.
    isolated function fetchSuiteQlPage(string query, int pageSize, int offset) returns SuiteQlPage|Error {
        QueryParam[] queryParams = [["limit", pageSize.toString()], ["offset", offset.toString()]];
        http:Response response = check self.send(http:POST, QUERY_PATH, queryParams,
            {[HEADER_PREFER]: PREFER_TRANSIENT}, {q: query});
        return toSuiteQlPage(check readJson(response));
    }

    isolated function sendBatch(string method, string recordType, record {}[] records, BatchOptions options)
            returns AsyncJobReference|Error {
        string path = check recordPath(recordType);
        if records.length() == 0 || records.length() > MAX_BATCH_SIZE {
            return error Error(string `A batch must have 1 to ${MAX_BATCH_SIZE} records`);
        }
        json[] items = from record {} item in records
            select item.toJson();
        return toBatchJob(self.send(method, path, headers = batchHeaders(options), payload = {items},
            contentType = MEDIA_COLLECTION));
    }

    // Sends a request with the authorization of the configured authentication type, and returns the response
    // if it is successful. A request that an expired OAuth 2.0 token fails is sent once more with a new token.
    isolated function send(string method, string path, QueryParam[] params = [], map<string> headers = {},
            json payload = (), string contentType = MEDIA_JSON, boolean restlet = false)
            returns http:Response|Error {
        string signedBaseUrl = restlet ? self.accountRestletUrl : self.accountServiceUrl;
        http:Client httpClient = restlet ? self.restletClient : self.restClient;
        string queryString = check buildQueryString(params);
        string target = queryString == "" ? path : string `${path}?${queryString}`;
        OAuth2TokenProvider? tokenProvider = self.tokenProvider;
        (TokenBasedAuthConfig & readonly)? tbaConfig = self.tbaConfig;
        string? rejectedToken = ();
        while true {
            http:Request request = new;
            foreach [string, string] [name, value] in headers.entries() {
                request.setHeader(name, value);
            }
            if payload !is () {
                request.setJsonPayload(payload);
                // Set the header itself to send the media type exactly as NetSuite documents it
                request.setHeader(http:CONTENT_TYPE, contentType);
            }
            string? token = ();
            if tokenProvider is OAuth2TokenProvider {
                token = check tokenProvider.getToken(rejectedToken);
                request.setHeader(http:AUTH_HEADER, string `Bearer ${token ?: ""}`);
            } else if tbaConfig is TokenBasedAuthConfig {
                request.setHeader(http:AUTH_HEADER, check buildTbaAuthorization(tbaConfig, self.realm, method,
                    signedBaseUrl + path, params, createNonce(), time:utcNow()[0].toString()));
            }
            http:Response|http:ClientError response = httpClient->execute(method, target, request);
            if response is http:ClientError {
                return error Error(string `Failed to call NetSuite: ${response.message()}`, response);
            }
            // Get a new token and send the request once more only when NetSuite reports that the token is
            // invalid or expired. Other refusals, such as a missing permission, would fail again
            if token is string && rejectedToken is () && isInvalidTokenResponse(response) {
                rejectedToken = token;
                continue;
            }
            if response.statusCode < 200 || response.statusCode >= 300 {
                return toApiError(response);
            }
            return response;
        }
    }
}

// A page of the result of a SuiteQL query.
type SuiteQlPage record {
    map<json>[] items = [];
    boolean hasMore = false;
};

// Iterates over the rows of a SuiteQL query and fetches the next page when the current one is used up.
class SuiteQlStream {
    private final Client netsuite;
    private final string query;
    private final int pageSize;
    private map<json>[] items;
    private boolean hasMore;
    private int index = 0;
    private int offset = 0;

    isolated function init(Client netsuite, string query, int pageSize, SuiteQlPage firstPage) {
        self.netsuite = netsuite;
        self.query = query;
        self.pageSize = pageSize;
        self.items = firstPage.items;
        self.hasMore = firstPage.hasMore;
    }

    public isolated function next() returns record {|map<json> value;|}|Error? {
        while self.index >= self.items.length() {
            if !self.hasMore {
                return ();
            }
            self.offset += self.pageSize;
            SuiteQlPage page = check self.netsuite.fetchSuiteQlPage(self.query, self.pageSize,
                self.offset);
            self.items = page.items;
            self.hasMore = page.hasMore;
            self.index = 0;
            if page.items.length() == 0 {
                return ();
            }
        }
        map<json> value = self.items[self.index];
        self.index += 1;
        return {value};
    }
}

// Returns the path of a record type, or of a record of it when the ID is given.
isolated function recordPath(string recordType, string? id = ()) returns string|Error {
    check validateName(recordType, "record type");
    if id is () {
        return string `${RECORD_PATH}/${recordType}`;
    }
    return string `${RECORD_PATH}/${recordType}/${check idSegment(id)}`;
}

isolated function transformPath(string sourceType, string id, string targetType) returns string|Error {
    check validateName(targetType, "target record type");
    return string `${check recordPath(sourceType, id)}/!transform/${targetType}`;
}

isolated function addList(QueryParam[] params, string name, string[]? values) {
    if values is string[] && values.length() > 0 {
        params.push([name, string:'join(",", ...values)]);
    }
}

isolated function addPaging(QueryParam[] params, ListRecordsQueries queries) {
    string? q = queries?.q;
    if q is string {
        params.push(["q", q]);
    }
    int? 'limit = queries?.'limit;
    if 'limit is int {
        params.push(["limit", 'limit.toString()]);
    }
    int? offset = queries?.offset;
    if offset is int {
        params.push(["offset", offset.toString()]);
    }
}

isolated function updateParams(UpdateOptions options) returns QueryParam[] {
    QueryParam[] params = [];
    addList(params, "replace", options?.replace);
    boolean? replaceSelectedFields = options?.replaceSelectedFields;
    if replaceSelectedFields is boolean {
        params.push(["replaceSelectedFields", replaceSelectedFields.toString()]);
    }
    return params;
}

isolated function formParams(FormQueries queries) returns QueryParam[] {
    QueryParam[] params = [];
    addList(params, "fields", queries?.fields);
    boolean? expandSubResources = queries?.expandSubResources;
    if expandSubResources is boolean {
        params.push(["expandSubResources", expandSubResources.toString()]);
    }
    addList(params, "expand", queries?.expand);
    return params;
}

isolated function validationHeaders(CreateOptions|UpdateOptions options) returns map<string> {
    map<string> headers = {};
    ValidationMode? nameValidation = options?.propertyNameValidation;
    if nameValidation is ValidationMode {
        headers[HEADER_NAME_VALIDATION] = nameValidation;
    }
    ValidationMode? valueValidation = options?.propertyValueValidation;
    if valueValidation is ValidationMode {
        headers[HEADER_VALUE_VALIDATION] = valueValidation;
    }
    return headers;
}

isolated function batchHeaders(BatchOptions options) returns map<string> {
    map<string> headers = {[HEADER_PREFER]: options.parallel ? PREFER_ASYNC_PARALLEL : PREFER_ASYNC};
    string? idempotencyKey = options?.idempotencyKey;
    if idempotencyKey is string {
        headers[HEADER_IDEMPOTENCY_KEY] = idempotencyKey;
    }
    return headers;
}

isolated function joinIds(string[] ids) returns string|Error {
    if ids.length() == 0 || ids.length() > MAX_BATCH_SIZE {
        return error Error(string `A batch must have 1 to ${MAX_BATCH_SIZE} record IDs`);
    }
    string[] trimmed = [];
    foreach string id in ids {
        string value = id.trim();
        if value == "" || value == EXTERNAL_ID_PREFIX || value.includes(",") {
            return error Error(string `Invalid record ID '${id}' in the batch`);
        }
        trimmed.push(value);
    }
    return string:'join(",", ...trimmed);
}

isolated function toRecordLocation(http:Response response) returns RecordLocation|Error? {
    string|http:HeaderNotFoundError location = response.getHeader(http:LOCATION);
    if location is http:HeaderNotFoundError || location.trim() == "" {
        return ();
    }
    return {id: lastPathSegment(location), location};
}

// Returns the job of a batch request. When a request repeats an idempotency key, NetSuite does not start a
// second job: it answers with the `IDEMPOTENCY_ERROR` code and the `Location` of the job of the first request,
// which is returned here, so that a caller that lost the first response can still follow the job.
isolated function toBatchJob(http:Response|Error result) returns AsyncJobReference|Error {
    if result is ApiError {
        ApiErrorDetails details = result.detail();
        string? location = details?.location;
        boolean repeated = details.errorDetails.some(detail => detail?.errorCode == IDEMPOTENCY_ERROR_CODE);
        if location is string && repeated {
            return {jobId: lastPathSegment(location), location};
        }
    }
    if result is Error {
        return result;
    }
    return toAsyncJobReference(result);
}

isolated function toAsyncJobReference(http:Response response) returns AsyncJobReference|Error {
    string|http:HeaderNotFoundError location = response.getHeader(http:LOCATION);
    if location is http:HeaderNotFoundError || location.trim() == "" {
        return error Error("NetSuite accepted the request but returned no Location header for the job");
    }
    return {jobId: lastPathSegment(location), location};
}

isolated function idFromSelfLink(Link[]? links) returns string {
    if links is Link[] {
        foreach Link link in links {
            string? href = link?.href;
            if link?.rel == "self" && href is string {
                return lastPathSegment(href);
            }
        }
    }
    return "";
}

isolated function toObject(json payload) returns map<json>|Error {
    if payload is map<json> {
        return payload;
    }
    return error Error("NetSuite returned a response that is not a JSON object");
}

isolated function unexpectedResponse(error cause) returns Error {
    return error Error("NetSuite returned a response in an unexpected format", cause);
}

isolated function toRecordCollection(json payload) returns RecordCollection|Error {
    RecordCollection|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toAsyncJob(json payload) returns AsyncJob|Error {
    AsyncJob|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toAsyncJobTask(json payload) returns AsyncJobTask|Error {
    AsyncJobTask|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toAsyncJobTaskCollection(json payload) returns AsyncJobTaskCollection|Error {
    AsyncJobTaskCollection|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toGovernanceLimits(json payload) returns GovernanceLimits|Error {
    GovernanceLimits|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toRecordTypes(json payload) returns RecordType[]|Error {
    RecordType[]|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}

isolated function toSuiteQlPage(json payload) returns SuiteQlPage|Error {
    SuiteQlPage|error result = payload.cloneWithType();
    return result is error ? unexpectedResponse(result) : result;
}
