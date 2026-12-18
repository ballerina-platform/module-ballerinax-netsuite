# Ballerina Oracle NetSuite connector

[![Build](https://github.com/ballerina-platform/module-ballerinax-netsuite/actions/workflows/ci.yml/badge.svg)](https://github.com/ballerina-platform/module-ballerinax-netsuite/actions/workflows/ci.yml)
[![GitHub Last Commit](https://img.shields.io/github/last-commit/ballerina-platform/module-ballerinax-netsuite.svg)](https://github.com/ballerina-platform/module-ballerinax-netsuite/commits/master)
[![GitHub Issues](https://img.shields.io/github/issues/ballerina-platform/ballerina-library/module/netsuite.svg?label=Open%20Issues)](https://github.com/ballerina-platform/ballerina-library/labels/module%2Fnetsuite)

## Overview

[Oracle NetSuite](https://www.netsuite.com/) is a cloud ERP suite for financials, inventory, order management, CRM and e-commerce.

The Oracle NetSuite connector works with NetSuite through [SuiteTalk REST web services](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_1540391670.html). It supports:

- Record operations on any standard or custom record type: get, list, create, update, upsert and delete.
- Batch operations of up to 100 records, which NetSuite runs as asynchronous jobs.
- Record actions: transform (for example, sales order to invoice), attach and detach.
- SuiteQL queries, returned as a stream that fetches pages as needed.
- Metadata: record types, record schemas, select options, create forms and edit forms.
- RESTlet calls, for anything the REST record service does not cover.

Version 4.0.0 replaces the SOAP-based implementation of earlier versions. Oracle is removing SOAP web services from NetSuite (the 2020.2 endpoint that version 3.x uses is disabled with release 2027.2, and all SOAP endpoints with 2028.2), so version 4.0.0 is not backward compatible with 3.x.

## Setup guide

The connector authenticates with OAuth 2.0 client credentials (recommended) or with token-based authentication (TBA). The steps below set up OAuth 2.0 client credentials. You need a NetSuite account and the Administrator role, or a role that can manage integrations, roles and users.

### Step 1: Enable the features

1. In NetSuite, go to **Setup** > **Company** > **Enable Features**.
2. On the **SuiteCloud** tab, under **SuiteTalk (Web Services)**, select **REST Web Services**. Under **Manage Authentication**, select **OAuth 2.0**.
3. Select **Save**.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/enable-features.png" alt="REST Web Services and OAuth 2.0 selected on the SuiteCloud tab of the Enable Features page" style="width: 70%;">

### Step 2: Create a role for the integration

The role decides what the connector can read and change. Give it only the permissions that your integration needs.

1. Go to **Setup** > **Users/Roles** > **Manage Roles** > **New**, and enter a name.
2. On the **Permissions** tab, on the **Setup** subtab, add **REST Web Services** and **Log in using OAuth 2.0 Access Tokens**.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/role-permissions-setup.png" alt="Setup permissions of the role" style="width: 70%;">

3. On the **Lists** and **Transactions** subtabs, add a permission for each record type that the integration works with, at the level it needs. Use the **View** level for an integration that only reads. Add **Perform Search** to list or filter records.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/role-permissions-lists.png" alt="Lists permissions of a role that only reads customers and employees" style="width: 70%;">

4. To run SuiteQL queries, add **SuiteAnalytics Workbook** on the **Reports** subtab.
5. Select **Save**.
6. Assign the role to the user that the integration runs as: go to **Lists** > **Employees** > **Employees**, edit the user, add the role on the **Access** tab, and select **Save**. The certificate mapping in step 4 offers only the roles that are assigned to the user.

### Step 3: Create an integration record

1. Go to **Setup** > **Integration** > **Manage Integrations** > **New**.
2. Enter a name.
3. Under **OAuth 2.0**, clear **Authorization Code Grant**, select **Client Credentials (Machine to Machine) Grant**, and select the **REST Web Services** scope. Select the **RESTlets** scope as well if you call RESTlets.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/integration-record.png" alt="Integration record with the client credentials grant and the REST Web Services scope" style="width: 70%;">

4. Select **Save**, and copy the **Client ID**. NetSuite shows it only once.

### Step 4: Create a certificate and map it to the integration

1. Create an RSA key pair and a certificate. For example:

    ```bash
    openssl req -x509 -newkey rsa:4096 -sha256 -nodes -days 365 -keyout private.pem -out public.pem
    ```

    See [OAuth 2.0 client credentials setup](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_162686838198.html) for the key sizes and validity periods NetSuite accepts.

2. Go to **Setup** > **Integration** > **Manage Authentication** > **OAuth 2.0 Client Credentials (M2M) Setup**, and select **Create New**.
3. Select the entity (user), the role from step 2 and the integration from step 3, and choose `public.pem` as the certificate.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/certificate-mapping-dialog.png" alt="Create a New Client Credentials Mapping dialog" style="width: 50%;">

4. Select **Save**, and copy the **Certificate ID** from the list.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/certificate-mapping-list.png" alt="Certificate ID in the list of client credentials mappings" style="width: 70%;">

Keep `private.pem` secret. The connector signs token requests with it.

### Alternative: token-based authentication (TBA)

Use TBA only for an integration that already depends on it. NetSuite does not accept new TBA integrations from the 2027.1 release, and ends TBA support for REST web services with the 2028.2 release. Follow steps 1 and 2 with these differences, and then create an access token in place of steps 3 and 4.

1. In step 1, select **Token-Based Authentication** under **Manage Authentication**.
2. In step 2, add **Log in using Access Tokens** on the **Setup** subtab of the role.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/tba-role-permissions.png" alt="Setup permissions of a role that logs in with TBA and with OAuth 2.0" style="width: 70%;">

3. Go to **Setup** > **Integration** > **Manage Integrations** > **New**. Enter a name, select **Token-Based Authentication**, and clear **TBA: Authorization Flow** and **Authorization Code Grant**.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/tba-integration-record.png" alt="Integration record with token-based authentication selected" style="width: 70%;">

4. Select **Save**, and copy the **Consumer Key** and the **Consumer Secret**. NetSuite shows them only once.
5. Go to **Setup** > **Users/Roles** > **Access Tokens** > **New**. Select the integration as the application, the user, and the role, and enter a token name.

    <img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/setup/resources/tba-access-token.png" alt="New access token with the application, the role and the token name" style="width: 50%;">

6. Select **Save**, and copy the **Token ID** and the **Token Secret**. NetSuite shows them only once.

Configure the connector with these four values:

```ballerina
configurable string accountId = ?;
configurable string consumerKey = ?;
configurable string consumerSecret = ?;
configurable string tokenId = ?;
configurable string tokenSecret = ?;

netsuite:Client netsuiteClient = check new ({
    accountId,
    auth: {
        consumerKey,
        consumerSecret,
        tokenId,
        tokenSecret
    }
});
```

### Find your account ID

Go to **Setup** > **Company** > **Company Information**. The account ID is a value such as `1234567`, or `1234567_SB1` for a sandbox.

## Quickstart

### Step 1: Import the module

```ballerina
import ballerinax/netsuite;
```

### Step 2: Create a client

```ballerina
configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final netsuite:Client netsuiteClient = check new ({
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

To use token-based authentication instead, pass the consumer key and secret of the integration record and the ID and secret of an access token:

```ballerina
configurable string accountId = ?;
configurable string consumerKey = ?;
configurable string consumerSecret = ?;
configurable string tokenId = ?;
configurable string tokenSecret = ?;

final netsuite:Client netsuiteClient = check new ({
    accountId,
    auth: {consumerKey, consumerSecret, tokenId, tokenSecret}
});
```

NetSuite accepts no new integrations that use token-based authentication from release 2027.1.

### Step 3: Call an operation

```ballerina
// The fields of a customer that the program uses
type Customer record {
    string id?;
    string companyName?;
    string email?;
};

public function main() returns error? {
    netsuite:RecordLocation created = check netsuiteClient->createRecord("customer", {
        "companyName": "Glenrock General Hospital",
        "email": "alan.smith@example.com",
        "subsidiary": {"id": "1"}
    });

    map<json> result = check netsuiteClient->getRecord("customer", created.id);
    Customer customer = check result.cloneWithType();
}
```

### Step 4: Run the program

```bash
bal run
```

## Records and types

Every record operation takes the record type as a string, such as `customer`, `salesOrder` or `customrecord_project_risk`, so it works with every record type of your account, custom ones included.

Payloads are open records, so you can pass a record or a map. Results are JSON objects (`map<json>`). To work with typed fields, define a record type with the fields you need and convert the result with `cloneWithType`, as in the quickstart. Custom fields (`custbody_*`, `custentity_*` and so on) are ordinary fields of the payload and of the result.

Use `getRecordMetadata` to get the full schema of a record type in your account.

## Packages

The repository has one connector for the whole REST record service, and a connector with typed, named operations for each business area. Each one is a package of its own, released as described in [Versioning](#versioning).

| Package | Records | Record types | Operations |
| --- | --- | --- | --- |
| [`ballerinax/netsuite`](ballerina/netsuite) | Every standard and custom record type, with the record type as a parameter, plus batch operations, SuiteQL, metadata and RESTlets | All | 28 |
| [`ballerinax/netsuite.sales`](ballerina/sales) | Customers, contacts, opportunities, estimates, sales orders, fulfillments, invoices, payments, refunds and returns | 34 | 230 |
| [`ballerinax/netsuite.crm`](ballerina/crm) | Campaigns, support cases, activities and messages | 28 | 167 |
| [`ballerinax/netsuite.purchasing`](ballerina/purchasing) | Vendors, purchase orders, receipts, vendor bills, payments, credits and returns | 16 | 110 |
| [`ballerinax/netsuite.inventory`](ballerina/inventory) | Items, bins, stock adjustments, counts and transfers | 48 | 289 |
| [`ballerinax/netsuite.manufacturing`](ballerina/manufacturing) | Bills of materials, routings, work orders and assembly builds | 12 | 77 |
| [`ballerinax/netsuite.finance`](ballerina/finance) | Accounts, journals, banking, budgets, currencies, taxes, payment instruments and revenue recognition | 52 | 284 |
| [`ballerinax/netsuite.billing`](ballerina/billing) | Billing accounts, schedules, charges, subscriptions, price plans and usage | 12 | 72 |
| [`ballerinax/netsuite.hr`](ballerina/hr) | Employees, payroll, time tracking, time off and expenses | 11 | 65 |
| [`ballerinax/netsuite.projects`](ballerina/projects) | Projects, project tasks, resource allocations and construction contracts | 8 | 52 |
| [`ballerinax/netsuite.company`](ballerina/company) | Subsidiaries, departments, classes, locations and websites | 5 | 25 |

The area connectors have operations such as `createSalesOrder`, `getVendor` and `transformSalesOrderToInvoice`: the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for each record type, and a `transform` operation for each record that NetSuite can create from it. They take the same configuration as `ballerinax/netsuite` and depend on it.

Batch operations, attaching and detaching records, forms, SuiteQL, RESTlets and custom records are available only in the Oracle NetSuite connector.

## Versioning

Versions 3.x and earlier of the Oracle NetSuite connector use NetSuite SOAP web services (SuiteTalk SOAP). Version 4 moves to NetSuite REST web services (SuiteTalk REST) and is not backward compatible with 3.x. Oracle is removing SOAP web services from NetSuite: the 2020.2 SOAP endpoint that version 3.x uses is disabled with release 2027.2, and all SOAP endpoints with release 2028.2. Use version 4 for new integrations, and move integrations on 3.x to version 4 before your account gets release 2027.2.

The business area connectors, such as the Oracle NetSuite Sales connector, are new with the REST version. They start at 4.0.0, so that their major version matches the Oracle NetSuite connector they are built on.

From version 4, the Oracle NetSuite connectors share a major version:

- All the connectors move to a new major version together, when a release has breaking changes.
- Minor and patch versions are released for each connector on its own, so the connectors can be at different 4.x versions, for example the Oracle NetSuite connector at 4.1.0 and the Oracle NetSuite Sales connector at 4.0.2.
- A business area connector works with every 4.x version of the Oracle NetSuite connector at or above the one it was built on.
- Use connectors with the same major version together.

## Operations

The Oracle NetSuite connector has these operations.

| Area | Operations |
| --- | --- |
| Records | `getRecord`, `listRecords`, `createRecord`, `updateRecord`, `upsertRecord`, `deleteRecord` |
| Batch (asynchronous) | `createRecords`, `getRecords`, `updateRecords`, `upsertRecords`, `deleteRecords` |
| Asynchronous jobs | `getAsyncJob`, `listAsyncJobTasks`, `getAsyncJobTask`, `getAsyncJobTaskResult` |
| Record actions | `transformRecord`, `attachRecord`, `detachRecord` |
| Forms and options | `getCreateForm`, `getEditForm`, `getTransformForm`, `getSelectOptions` |
| Query | `executeSuiteQL` |
| Metadata and system | `getRecordTypes`, `getRecordMetadata`, `getServerTime`, `getGovernanceLimits` |
| RESTlets | `callRestlet` |

An error response of NetSuite is returned as a `netsuite:ApiError`, whose detail holds the HTTP status code and the problems NetSuite reported.

## Limitations

- OAuth 2.0 token requests are signed with RSASSA-PSS (PS256), so the certificate must have an RSA key. Elliptic curve keys are not supported.
- Sub-resource paths, such as `customer/{id}/addressBook`, have no dedicated operation. Use `expandSubResources` of `getRecord` to read sublists and subrecords, and send them in the record payload to change them.
- SuiteQL queries are sent as written. The REST query service has no bind parameters, so validate or escape values that come from outside your program before you put them in a query.
- The retry configuration is not supported with token-based authentication, because every attempt needs a new signature. It works with OAuth 2.0.
- The SOAP-only operations of earlier versions have no REST equivalent in NetSuite. Use a RESTlet for functionality that the REST record service does not provide.

## Examples

The `netsuite` connector provides practical examples that illustrate its usage in various scenarios. Explore these [examples](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples).

1. [Customer management](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/customer-management): upsert a customer by external ID, read it back as a record and query customers with SuiteQL.
2. [Order to invoice](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/order-to-invoice): create a sales order, transform it into an invoice and update customers in a batch job.
3. [Custom record operations](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/custom-record-operations): create, update, upsert, batch create and delete records of a custom record type, without touching standard records.
4. [Sales order processing](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/sales-order-processing): use the typed operations of the Oracle NetSuite Sales connector to create, fulfill and bill a sales order.

## Build from the source

### Prerequisites

1. Download and install Java SE Development Kit (JDK) version 21. You can download it from either of the following sources:

    * [Oracle JDK](https://www.oracle.com/java/technologies/downloads/)
    * [OpenJDK](https://adoptium.net/)

    > **Note:** After installation, remember to set the `JAVA_HOME` environment variable to the directory where JDK was installed.

2. Download and install [Ballerina Swan Lake](https://ballerina.io/).

    > **Note:** The examples are built with a shell script. On Windows, run the build from Git Bash, or install Git for Windows with the option that adds the Unix tools to the `PATH`, so that `sh` is available.

3. Export a GitHub personal access token with read package permissions as follows:

    ```bash
    export packageUser=<Username>
    export packagePAT=<Personal access token>
    ```

### Build options

The repository holds one Ballerina package in each directory of `ballerina`. Each package has its own version in `gradle.properties` and is released on its own; see [Versioning](#versioning) for how the versions move.

Execute the commands below to build from the source. To build one package, use its task, for example `./gradlew :netsuite-ballerina:netsuite:build`.

1. To build the package:

    ```bash
    ./gradlew clean build
    ```

2. To run the tests:

    ```bash
    ./gradlew clean test
    ```

3. To build the package without the tests:

    ```bash
    ./gradlew clean build -x test
    ```

4. To publish the generated artifacts to the local Ballerina Central repository:

    ```bash
    ./gradlew clean build -PpublishToLocalCentral=true
    ```

The tests run against a mock NetSuite service that the test suite starts, so they need no NetSuite account.

The examples call a NetSuite account. To run them, add a `Config.toml` file to each example and run `./gradlew :netsuite-examples:test -PrunExamples`.

## Contribute to Ballerina

As an open-source project, Ballerina welcomes contributions from the community.

For more information, go to the [contribution guidelines](https://github.com/ballerina-platform/ballerina-lang/blob/master/CONTRIBUTING.md).

## Code of conduct

All the contributors are encouraged to read the [Ballerina Code of Conduct](https://ballerina.io/code-of-conduct).

## Useful links

* For more information go to the [`netsuite` package](https://central.ballerina.io/ballerinax/netsuite/latest).
* For example demonstrations of the usage, go to [Ballerina By Examples](https://ballerina.io/learn/by-example/).
* Chat live with us via our [Discord server](https://discord.gg/ballerinalang).
* Post all technical questions on Stack Overflow with the [#ballerina](https://stackoverflow.com/questions/tagged/ballerina) tag.
