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

# Configurations of the NetSuite connector.
public type ConnectionConfig record {|
    # NetSuite account ID, for example `1234567`, or `1234567_SB1` for a sandbox account
    string accountId;
    # Authentication configuration: OAuth 2.0 client credentials (recommended) or token-based authentication
    OAuth2ClientCredentialsConfig|TokenBasedAuthConfig auth;
    # Base URL of SuiteTalk REST web services. Defaults to `https://<accountId>.suitetalk.api.netsuite.com`
    string serviceUrl?;
    # Base URL of RESTlets. Defaults to `https://<accountId>.restlets.api.netsuite.com`
    string restletUrl?;
    # The HTTP version understood by the client
    http:HttpVersion httpVersion = http:HTTP_1_1;
    # Configurations related to HTTP/1.x protocol
    http:ClientHttp1Settings http1Settings = {};
    # Configurations related to HTTP/2 protocol
    http:ClientHttp2Settings http2Settings = {};
    # The maximum time to wait (in seconds) for a response before closing the connection
    decimal timeout = 60;
    # The choice of setting `forwarded`/`x-forwarded` header
    string forwarded = "disable";
    # Configurations associated with request pooling
    http:PoolConfiguration poolConfig?;
    # Specifies the way of handling compression (`accept-encoding`) header
    http:Compression compression = http:COMPRESSION_AUTO;
    # Configurations associated with the behaviour of the Circuit Breaker
    http:CircuitBreakerConfig circuitBreaker?;
    # Configurations associated with retrying. Not supported with token-based authentication, where every
    # attempt needs a new signature. A retried `POST` can create a record twice, so retry only the status
    # codes that are safe for your requests
    http:RetryConfig retryConfig?;
    # Configurations associated with inbound response size limits
    http:ResponseLimitConfigs responseLimits = {};
    # SSL/TLS-related options
    http:ClientSecureSocket secureSocket?;
    # Proxy server related options
    http:ProxyConfig proxy?;
    # Provides settings related to client socket configuration
    http:ClientSocketConfig socketConfig = {};
|};

# OAuth 2.0 client credentials (machine-to-machine) configuration. For every token request the connector signs a
# short-lived JWT with the private key, whose certificate is uploaded in NetSuite at Setup > Integration >
# Manage Authentication > OAuth 2.0 Client Credentials (M2M) Setup, and exchanges it for an access token.
public type OAuth2ClientCredentialsConfig record {|
    # Client ID (consumer key) of the NetSuite integration record
    string clientId;
    # Certificate ID that NetSuite generated for the uploaded certificate
    string certificateId;
    # RSA private key that matches the uploaded certificate. The JWT is signed with RSASSA-PSS (PS256)
    PrivateKeyFile|PrivateKeyContent privateKey;
    # Scopes to request. Each scope must be enabled on the integration record
    Scope[] scopes = [REST_WEBSERVICES];
|};

# A PEM private key file.
public type PrivateKeyFile record {|
    # Path of the PEM file that holds the private key
    string path;
    # Password of the private key, if it is encrypted
    string password?;
|};

# A PEM private key held in memory.
public type PrivateKeyContent record {|
    # The private key in PEM format
    string content;
    # Password of the private key, if it is encrypted
    string password?;
|};

# OAuth 2.0 scopes of NetSuite.
public enum Scope {
    # Access to SuiteTalk REST web services (records, SuiteQL, asynchronous jobs)
    REST_WEBSERVICES = "rest_webservices",
    # Access to RESTlets
    RESTLETS = "restlets",
    # Access to SuiteAnalytics Connect
    SUITE_ANALYTICS = "suite_analytics"
}

# Token-based authentication (OAuth 1.0, HMAC-SHA256) configuration. NetSuite accepts no new integrations that
# use token-based authentication from release 2027.1, so prefer OAuth 2.0.
public type TokenBasedAuthConfig record {|
    # Consumer key of the NetSuite integration record
    string consumerKey;
    # Consumer secret of the NetSuite integration record
    string consumerSecret;
    # Token ID of the access token
    string tokenId;
    # Token secret of the access token
    string tokenSecret;
|};

# Strictness of the validation NetSuite applies to property names or values of a request.
public enum ValidationMode {
    # Reject the request
    ERROR = "Error",
    # Accept the request and report a warning
    WARNING = "Warning",
    # Accept the request silently
    IGNORE = "Ignore"
}

# Query options to get a record.
public type GetRecordQueries record {|
    # Whether to expand all sublists, sublist lines and subrecords of the record
    boolean expandSubResources?;
    # Whether to return enumeration values as the internal ID only
    boolean simpleEnumFormat?;
    # Names of the fields and sublists to return. All are returned when omitted
    string[] fields?;
|};

# Query options to list records.
public type ListRecordsQueries record {|
    # Filter condition, for example `email START_WITH "info"`
    string q?;
    # Maximum number of results in a page (1000 at most)
    int 'limit?;
    # Index of the first result of the page. Must be divisible by the limit
    int offset?;
|};

# Options to create or transform a record.
public type CreateOptions record {|
    # Names of the sublists whose lines the request replaces
    string[] replace?;
    # How NetSuite treats unknown property names. Defaults to `WARNING` in NetSuite
    ValidationMode propertyNameValidation?;
    # How NetSuite treats invalid property values. Defaults to `ERROR` in NetSuite
    ValidationMode propertyValueValidation?;
|};

# Options to update or upsert a record.
public type UpdateOptions record {|
    *CreateOptions;
    # Whether the fields to delete, body fields included, are named in `replace`
    boolean replaceSelectedFields?;
|};

# Options of a batch operation.
public type BatchOptions record {|
    # Whether NetSuite processes the records of the batch in parallel instead of in sequence
    boolean parallel = false;
    # A unique key (for example a UUID) that makes NetSuite run the request only once. A request that
    # repeats the key returns the job of the first request
    string idempotencyKey?;
|};

# Query options to get a create form, an edit form or a transform form.
public type FormQueries record {|
    # Names of the fields and sublists to return
    string[] fields?;
    # Whether to expand all sublists, sublist lines and subrecords
    boolean expandSubResources?;
    # Names of the sublists, sublist lines and subrecords to expand
    string[] expand?;
|};

# Record types that can be attached to another record.
public enum AttachmentType {
    CONTACT = "contact",
    FILE = "file"
}

# Formats of record metadata.
public enum MetadataFormat {
    # OpenAPI 3.0 (Swagger)
    OPENAPI = "application/swagger+json",
    # JSON Schema
    JSON_SCHEMA = "application/schema+json"
}

# HTTP methods a RESTlet can implement.
public enum RestletMethod {
    GET,
    POST,
    PUT,
    DELETE
}

# Identifies the record that a request created or changed.
public type RecordLocation record {|
    # Internal ID of the record
    string id;
    # URL of the record
    string location;
|};

# Identifies an asynchronous job that a batch request started.
public type AsyncJobReference record {|
    # ID of the job
    string jobId;
    # URL (or path) of the job
    string location;
|};

# A page of records. Each item carries the record's `id` and `links` only; use `getRecord` for the fields.
public type RecordCollection record {
    # Records of the page
    map<json>[] items = [];
    # Number of records in the page
    int count?;
    # Whether more pages follow
    boolean hasMore = false;
    # Index of the first record of the page
    int offset?;
    # Total number of matching records
    int totalResults?;
    # Links of the page
    Link[] links?;
};

# An asynchronous job.
public type AsyncJob record {
    # ID of the job
    string id = "";
    # Whether the job has finished
    boolean completed = false;
    # Progress of the job, for example `pending` or `succeeded`
    string progress = "";
    # Links of the job
    Link[] links?;
};

# A task of an asynchronous job. A batch job has one task per record.
public type AsyncJobTask record {
    # ID of the task
    string id = "";
    # Whether the task has finished
    boolean completed = false;
    # Progress of the task, for example `pending` or `succeeded`
    string progress = "";
    # Time the task started
    string startTime?;
    # Time the task ended
    string endTime?;
    # Links of the task
    Link[] links?;
};

# The tasks of an asynchronous job.
public type AsyncJobTaskCollection record {
    # Tasks of the page. Each item carries the task's `id` and `links`
    AsyncJobTask[] items = [];
    # Number of tasks in the page
    int count?;
    # Whether more pages follow
    boolean hasMore = false;
    # Index of the first task of the page
    int offset?;
    # Total number of tasks
    int totalResults?;
    # Links of the page
    Link[] links?;
};

# A record type of the account.
public type RecordType record {
    # Name of the record type, for example `customer`
    string name;
    # Links to the metadata of the record type
    Link[] links?;
};

# Concurrency limits of the account and of the integration.
public type GovernanceLimits record {
    # Concurrency limit of the account
    int accountConcurrencyLimit?;
    # Concurrency limit of the account that is not allocated to an integration
    int accountUnallocatedConcurrencyLimit?;
    # Concurrency limit allocated to this integration
    int integrationConcurrencyLimit?;
    # How the limit of this integration is set: `integrationSpecific`, `accountLimit` or `internal`
    string integrationLimitType?;
};

# Details of one problem that NetSuite reported.
public type ErrorDetail record {|
    # Human-readable description of the problem
    string detail?;
    # Machine-readable category of the problem, for example `INVALID_CONTENT`
    string errorCode?;
    # JSON path of the request body property the problem is about
    string errorPath?;
    # Part of the URL the problem is about
    string urlPath?;
    # Request header the problem is about
    string errorHeader?;
    # Query parameter the problem is about
    string errorQueryParam?;
|};

# Details of an error response of NetSuite.
public type ApiErrorDetails record {|
    # HTTP status code of the response
    int statusCode;
    # Title of the problem, for example `Bad Request`
    string title?;
    # Problems that NetSuite reported
    ErrorDetail[] errorDetails;
    # Response body
    json body?;
    # Value of the `Location` header of the response, when NetSuite returned one
    string location?;
|};

# An error of the NetSuite connector.
public type Error distinct error;

# An error response of NetSuite.
public type ApiError distinct (Error & error<ApiErrorDetails>);

# A link of a NetSuite REST resource.
public type Link record {
    # URL of the linked resource
    string? href?;
    # Relation of the linked resource to this one, for example `self` or `next`
    string? rel?;
};
