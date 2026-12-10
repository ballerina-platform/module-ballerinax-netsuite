## Overview

The `ballerinax/netsuite.projects` module provides typed operations for the Projects records of [Oracle NetSuite](https://www.netsuite.com/): projects, project tasks, resource allocations and construction contracts.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 52 operations for 8 record types:

`Job`, `JobStatus`, `JobType`, `ProjectTask`, `ResourceAllocation`, `ResourceGroup`, `ConstructionContract`, `ConstructionEstimate`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.projects;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final projects:Client projectsClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check projectsClient->listJobs('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Job job = check projectsClient->getJob(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
