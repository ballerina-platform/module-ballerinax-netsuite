## Overview

The `ballerinax/netsuite.purchasing` module provides typed operations for the Purchasing records of [Oracle NetSuite](https://www.netsuite.com/): vendors, purchase orders, receipts, vendor bills, payments, credits and returns.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 110 operations for 16 record types:

`Vendor`, `VendorCategory`, `VendorSubsidiaryRelationship`, `PurchaseRequisition`, `PurchaseContract`, `BlanketPurchaseOrder`, `PurchaseOrder`, `InboundShipment`, `ItemReceipt`, `VendorBill`, `VendorPayment`, `VendorPrepayment`, `VendorPrepaymentApplication`, `VendorCredit`, `VendorReturnAuthorization`, `PaymentRun`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.purchasing;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final purchasing:Client purchasingClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check purchasingClient->listVendors('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Vendor vendor = check purchasingClient->getVendor(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
