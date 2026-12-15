## Overview

The `ballerinax/netsuite.manufacturing` connector provides typed operations for the Manufacturing records of [Oracle NetSuite](https://www.netsuite.com/) through SuiteTalk REST web services: bills of materials, routings, work orders and assembly builds.

### Key features

- 77 typed operations for 12 record types
- Get, list, create, update, upsert and delete operations, as NetSuite offers them for each record type
- Transform operations for the records that NetSuite can create from another record
- OAuth 2.0 client credentials and token-based authentication, with the configuration of the `ballerinax/netsuite` connector

The connector has operations for these record types:

`Bom`, `BomRevision`, `ManufacturingCostTemplate`, `ManufacturingRouting`, `ManufacturingOperationTask`, `WorkOrder`, `WorkOrderIssue`, `WorkOrderCompletion`, `WorkOrderClose`, `AssemblyBuild`, `AssemblyUnbuild`, `ItemSupplyPlan`

Use the [`ballerinax/netsuite`](https://central.ballerina.io/ballerinax/netsuite/latest) connector for custom record types, batch operations, SuiteQL queries and RESTlets.

## Setup guide

The connector uses the NetSuite account, role and integration record of the `ballerinax/netsuite` connector. Follow its [setup guide](https://github.com/ballerina-platform/module-ballerinax-netsuite#setup-guide) to enable REST web services, create a role with the permissions for the records you use, and get the credentials for OAuth 2.0 or token-based authentication.

NetSuite offers a record type only when its feature is enabled in the account at **Setup** > **Company** > **Enable Features**, for example **Project Management** for projects and **Marketing Automation** for campaigns. It answers a request for a record type whose feature is off with an error.

## Quickstart

### Step 1: Import the modules

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.manufacturing;
```

### Step 2: Create a client

```ballerina
configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final manufacturing:Client manufacturingClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});
```

Set the values in a `Config.toml` file in the project directory:

```toml
accountId = "<account ID>"
clientId = "<client ID of the integration record>"
certificateId = "<certificate ID of the mapping>"
privateKeyPath = "<path of the private key file>"
```

### Step 3: Call an operation

```ballerina
public function main() returns error? {
    netsuite:RecordCollection page = check manufacturingClient->listBoms('limit = 10);
    foreach map<json> item in page.items {
        manufacturing:Bom bom = check manufacturingClient->getBom((check item.id).toString());
    }
}
```

### Step 4: Run the program

```bash
bal run
```

## Records and custom fields

The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`. The typed records hold the standard fields of the record types.

The `get` operations return enumeration fields as objects with an `id` and a `refName`.

## Examples

The [examples](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples) of the NetSuite connectors show their use in various scenarios.
