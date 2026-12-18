## Overview

The Oracle NetSuite Inventory connector provides typed operations for the Inventory records of [Oracle NetSuite](https://www.netsuite.com/) through SuiteTalk REST web services: items, bins, stock adjustments, counts and transfers.

### Key features

- 289 typed operations for 48 record types
- Get, list, create, update, upsert and delete operations, as NetSuite offers them for each record type
- Transform operations for the records that NetSuite can create from another record
- OAuth 2.0 client credentials and token-based authentication, with the configuration of the Oracle NetSuite connector

The connector has operations for these record types:

`InventoryItem`, `LotNumberedInventoryItem`, `SerializedInventoryItem`, `AssemblyItem`, `LotNumberedAssemblyItem`, `SerializedAssemblyItem`, `KitItem`, `ItemGroup`, `NonInventoryPurchaseItem`, `NonInventoryResaleItem`, `NonInventorySaleItem`, `ServicePurchaseItem`, `ServiceResaleItem`, `ServiceSaleItem`, `OtherChargePurchaseItem`, `OtherChargeResaleItem`, `OtherChargeSaleItem`, `DescriptionItem`, `DiscountItem`, `MarkupItem`, `PaymentItem`, `SubtotalItem`, `DownloadItem`, `GiftCertificateItem`, `GiftCertificate`, `ItemCollection`, `ItemRevision`, `UnitsType`, `PriceLevel`, `PricingGroup`, `CostCategory`, `MerchandiseHierarchyLevel`, `MerchandiseHierarchyNode`, `MerchandiseHierarchyVersion`, `CommerceCategory`, `SiteCategory`, `ShipItem`, `Bin`, `BinTransfer`, `BinWorksheet`, `InventoryAdjustment`, `InventoryCostRevaluation`, `InventoryCount`, `InventoryNumber`, `InventoryStatus`, `InventoryTransfer`, `TransferOrder`, `IntercompanyTransferOrder`

Use the [Oracle NetSuite](https://central.ballerina.io/ballerinax/netsuite/latest) connector for custom record types, batch operations, SuiteQL queries and RESTlets.

## Setup guide

The connector uses the NetSuite account, role and integration record of the Oracle NetSuite connector. Follow its [setup guide](https://github.com/ballerina-platform/module-ballerinax-netsuite#setup-guide) to enable REST web services, create a role with the permissions for the records you use, and get the credentials for OAuth 2.0 or token-based authentication.

NetSuite offers a record type only when its feature is enabled in the account at **Setup** > **Company** > **Enable Features**, for example **Project Management** for projects and **Marketing Automation** for campaigns. It answers a request for a record type whose feature is off with an error.

## Quickstart

### Step 1: Import the modules

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.inventory;
```

### Step 2: Create a client

```ballerina
configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final inventory:Client inventoryClient = check new ({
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
    netsuite:RecordCollection page = check inventoryClient->listInventoryItems('limit = 10);
    foreach map<json> item in page.items {
        inventory:InventoryItem inventoryItem = check inventoryClient->getInventoryItem((check item.id).toString());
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

## Versioning

Versions 3.x and earlier of the Oracle NetSuite connector use NetSuite SOAP web services (SuiteTalk SOAP). Version 4 moves to NetSuite REST web services (SuiteTalk REST) and is not backward compatible with 3.x. Oracle is removing SOAP web services from NetSuite: the 2020.2 SOAP endpoint that version 3.x uses is disabled with release 2027.2, and all SOAP endpoints with release 2028.2. Use version 4 for new integrations, and move integrations on 3.x to version 4 before your account gets release 2027.2.

The business area connectors, such as the Oracle NetSuite Sales connector, are new with the REST version. They start at 4.0.0, so that their major version matches the Oracle NetSuite connector they are built on.

From version 4, the Oracle NetSuite connectors share a major version:

- All the connectors move to a new major version together, when a release has breaking changes.
- Minor and patch versions are released for each connector on its own, so the connectors can be at different 4.x versions, for example the Oracle NetSuite connector at 4.1.0 and the Oracle NetSuite Sales connector at 4.0.2.
- A business area connector works with every 4.x version of the Oracle NetSuite connector at or above the one it was built on.
- Use connectors with the same major version together.

## Examples

The [examples](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples) of the NetSuite connectors show their use in various scenarios.
