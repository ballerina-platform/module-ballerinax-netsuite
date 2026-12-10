## Overview

The `ballerinax/netsuite.company` module provides typed operations for the Company records of [Oracle NetSuite](https://www.netsuite.com/): subsidiaries, departments, classes, locations and websites.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 30 operations for 5 record types:

`Subsidiary`, `Department`, `Classification`, `Location`, `WebSite`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.company;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final company:Client companyClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check companyClient->listSubsidiaries('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Subsidiary subsidiary = check companyClient->getSubsidiary(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
