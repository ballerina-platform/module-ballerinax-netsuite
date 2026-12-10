## Overview

The `ballerinax/netsuite.finance` module provides typed operations for the Finance records of [Oracle NetSuite](https://www.netsuite.com/): accounts, journals, banking, budgets, currencies, taxes, payment instruments and revenue recognition.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 284 operations for 52 record types:

`Account`, `AccountingBook`, `AccountingPeriod`, `JournalEntry`, `AdvIntercompanyJournalEntry`, `IntercompanyJournalEntry`, `StatisticalJournalEntry`, `PeriodEndJournal`, `TaxAdjustmentJournalEntry`, `AnalyticalImpact`, `ImpactSubcategory`, `BankingStatement`, `BankingTransaction`, `BankRecSuggestion`, `TransactionMatch`, `BudgetCategory`, `BudgetExchangeRate`, `Budgetimport`, `ConsolidatedExchangeRate`, `Currency`, `CurrencyRate`, `Check`, `CreditCardCharge`, `CreditCardRefund`, `Deposit`, `ExpenseCategory`, `FairValueFormula`, `FairValuePrice`, `GLNumberingSequence`, `GlobalAccountMapping`, `ItemAccountMapping`, `Nexus`, `SalesTaxItem`, `TaxAcct`, `TaxGroup`, `TaxLiabilityPayment`, `TaxSchedule`, `TaxType`, `Term`, `PaymentMethod`, `PaymentAdjustment`, `PaymentCard`, `PaymentCardToken`, `PaymentTokenType`, `GeneralToken`, `AutomatedClearingHouse`, `DigitalWalletConfiguration`, `RevRecFieldMapping`, `RevRecSchedule`, `RevRecTemplate`, `OtherName`, `OtherNameCategory`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.finance;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final finance:Client financeClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check financeClient->listAccounts('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Account account = check financeClient->getAccount(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
