## Overview

The `ballerinax/netsuite.hr` module provides typed operations for the HR records of [Oracle NetSuite](https://www.netsuite.com/): employees, payroll, time tracking, time off and expenses.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 65 operations for 11 record types:

`Employee`, `HcmJob`, `PayrollItem`, `Paycheck`, `PaycheckInsightStatement`, `PaycheckJournal`, `TimeBill`, `TimeSheet`, `TimeOffRequest`, `ExpenseReport`, `Expense`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.hr;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final hr:Client hrClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check hrClient->listEmployees('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Employee employee = check hrClient->getEmployee(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
