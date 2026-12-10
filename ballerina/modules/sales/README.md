## Overview

The `ballerinax/netsuite.sales` module provides typed operations for the Sales records of [Oracle NetSuite](https://www.netsuite.com/): customers, contacts, opportunities, estimates, sales orders, fulfillments, invoices, payments, refunds and returns.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 232 operations for 34 record types:

`Customer`, `Contact`, `Opportunity`, `Estimate`, `SalesOrder`, `ItemFulfillment`, `FulfillmentRequest`, `Invoice`, `CashSale`, `CashRefund`, `CustomerPayment`, `CustomerDeposit`, `DepositApplication`, `CustomerRefund`, `CreditMemo`, `ReturnAuthorization`, `CustomerCategory`, `CustomerStatus`, `CustomerMessage`, `CustomerSubsidiaryRelationship`, `CustomerHealthOverview`, `CustomerHealthScore`, `ContactCategory`, `ContactRole`, `Partner`, `PartnerCategory`, `Competitor`, `LeadSource`, `SalesRole`, `WinLossReason`, `PromotionCode`, `CouponCode`, `SalesPriceRule`, `SalesPriceRuleEntry`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.sales;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final sales:Client salesClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check salesClient->listCustomers('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Customer customer = check salesClient->getCustomer(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
