## Overview

The `ballerinax/netsuite.billing` module provides typed operations for the Billing records of [Oracle NetSuite](https://www.netsuite.com/): billing accounts, schedules, charges, subscriptions, price plans and usage.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 72 operations for 12 record types:

`BillingAccount`, `BillingSchedule`, `BillingRevenueEvent`, `Charge`, `Subscription`, `SubscriptionChangeOrder`, `SubscriptionLine`, `SubscriptionPlan`, `SubscriptionTerm`, `PriceBook`, `PricePlan`, `Usage`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.billing;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final billing:Client billingClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check billingClient->listBillingAccounts('limit = 10);
    foreach map<json> item in page.items {
        netsuite:BillingAccount billingAccount = check billingClient->getBillingAccount(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
