## Overview

The `ballerinax/netsuite.inventory` module provides typed operations for the Inventory records of [Oracle NetSuite](https://www.netsuite.com/): items, bins, stock adjustments, counts and transfers.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 292 operations for 48 record types:

`InventoryItem`, `LotNumberedInventoryItem`, `SerializedInventoryItem`, `AssemblyItem`, `LotNumberedAssemblyItem`, `SerializedAssemblyItem`, `KitItem`, `ItemGroup`, `NonInventoryPurchaseItem`, `NonInventoryResaleItem`, `NonInventorySaleItem`, `ServicePurchaseItem`, `ServiceResaleItem`, `ServiceSaleItem`, `OtherChargePurchaseItem`, `OtherChargeResaleItem`, `OtherChargeSaleItem`, `DescriptionItem`, `DiscountItem`, `MarkupItem`, `PaymentItem`, `SubtotalItem`, `DownloadItem`, `GiftCertificateItem`, `GiftCertificate`, `ItemCollection`, `ItemRevision`, `UnitsType`, `PriceLevel`, `PricingGroup`, `CostCategory`, `MerchandiseHierarchyLevel`, `MerchandiseHierarchyNode`, `MerchandiseHierarchyVersion`, `CommerceCategory`, `SiteCategory`, `ShipItem`, `Bin`, `BinTransfer`, `BinWorksheet`, `InventoryAdjustment`, `InventoryCostRevaluation`, `InventoryCount`, `InventoryNumber`, `InventoryStatus`, `InventoryTransfer`, `TransferOrder`, `IntercompanyTransferOrder`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.inventory;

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

public function main() returns error? {
    netsuite:RecordCollection page = check inventoryClient->listInventoryItems('limit = 10);
    foreach map<json> item in page.items {
        netsuite:InventoryItem inventoryItem = check inventoryClient->getInventoryItem(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
