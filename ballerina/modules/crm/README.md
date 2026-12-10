## Overview

The `ballerinax/netsuite.crm` module provides typed operations for the CRM records of [Oracle NetSuite](https://www.netsuite.com/): campaigns, support cases, activities and messages.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has 167 operations for 28 record types:

`Campaign`, `CampaignAudience`, `CampaignCategory`, `CampaignChannel`, `CampaignFamily`, `CampaignOffer`, `CampaignResponse`, `CampaignSearchEngine`, `CampaignSubscription`, `CampaignTemplate`, `CampaignVertical`, `SalesCampaign`, `SupportCase`, `SupportCaseOrigin`, `SupportCasePriority`, `SupportCaseStatus`, `SupportCaseType`, `Issue`, `Topic`, `Transcript`, `CalendarEvent`, `PhoneCall`, `Task`, `Message`, `Goal`, `NoteType`, `EmailTemplate`, `EntityGroup`.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.crm;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final crm:Client crmClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    netsuite:RecordCollection page = check crmClient->listCampaigns('limit = 10);
    foreach map<json> item in page.items {
        netsuite:Campaign campaign = check crmClient->getCampaign(check item.id);
    }
}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{"custbody_channel": "web"}`.
