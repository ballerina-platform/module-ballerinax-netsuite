"""Generates the client and the tests of each area connector (typed, named operations).

Usage: python3 -I gen_area_clients.py <operations.json> <openapi.json> <output directory>

docs/spec/operations.json lists the methods that NetSuite offers on each path of the REST record service,
so an operation exists only if NetSuite offers it for the record type. docs/spec/openapi.json has the
schemas of the record types. The output is the input of gen_area_packages.py.
"""
import json, os, re, sys

# With -I, Python does not look for modules in the directory of the script
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract_operations import validate

# module name, label, summary of the records, record types
AREAS = [
    ('sales', 'Sales', 'customers, contacts, opportunities, estimates, sales orders, fulfillments, invoices, payments, refunds and returns',
     'customer contact opportunity estimate salesOrder itemFulfillment fulfillmentRequest invoice cashSale cashRefund '
     'customerPayment customerDeposit depositApplication customerRefund creditMemo returnAuthorization customerCategory '
     'customerStatus customerMessage customerSubsidiaryRelationship customerHealthOverview customerHealthScore '
     'contactCategory contactRole partner partnerCategory competitor leadSource salesRole winLossReason promotionCode '
     'couponCode salesPriceRule salesPriceRuleEntry'),
    ('crm', 'CRM', 'campaigns, support cases, activities and messages',
     'campaign campaignAudience campaignCategory campaignChannel campaignFamily campaignOffer campaignResponse '
     'campaignSearchEngine campaignSubscription campaignTemplate campaignVertical salesCampaign supportCase '
     'supportCaseOrigin supportCasePriority supportCaseStatus supportCaseType issue topic transcript calendarEvent '
     'phoneCall task message goal noteType emailTemplate entityGroup'),
    ('purchasing', 'Purchasing', 'vendors, purchase orders, receipts, vendor bills, payments, credits and returns',
     'vendor vendorCategory vendorSubsidiaryRelationship purchaseRequisition purchaseContract blanketPurchaseOrder '
     'purchaseOrder inboundShipment itemReceipt vendorBill vendorPayment vendorPrepayment vendorPrepaymentApplication '
     'vendorCredit vendorReturnAuthorization paymentRun'),
    ('inventory', 'Inventory', 'items, bins, stock adjustments, counts and transfers',
     'inventoryItem lotNumberedInventoryItem serializedInventoryItem assemblyItem lotNumberedAssemblyItem '
     'serializedAssemblyItem kitItem itemGroup nonInventoryPurchaseItem nonInventoryResaleItem nonInventorySaleItem '
     'servicePurchaseItem serviceResaleItem serviceSaleItem otherChargePurchaseItem otherChargeResaleItem '
     'otherChargeSaleItem descriptionItem discountItem markupItem paymentItem subtotalItem downloadItem '
     'giftCertificateItem giftCertificate itemCollection itemRevision unitsType priceLevel pricingGroup costCategory '
     'merchandiseHierarchyLevel merchandiseHierarchyNode merchandiseHierarchyVersion commerceCategory siteCategory '
     'shipItem bin binTransfer binWorksheet inventoryAdjustment inventoryCostRevaluation inventoryCount '
     'inventoryNumber inventoryStatus inventoryTransfer transferOrder intercompanyTransferOrder'),
    ('manufacturing', 'Manufacturing', 'bills of materials, routings, work orders and assembly builds',
     'bom bomRevision manufacturingCostTemplate manufacturingRouting manufacturingOperationTask workOrder '
     'workOrderIssue workOrderCompletion workOrderClose assemblyBuild assemblyUnbuild itemSupplyPlan'),
    ('finance', 'Finance', 'accounts, journals, banking, budgets, currencies, taxes, payment instruments and revenue recognition',
     'account accountingBook accountingPeriod journalEntry advIntercompanyJournalEntry intercompanyJournalEntry '
     'statisticalJournalEntry periodEndJournal taxAdjustmentJournalEntry analyticalImpact impactSubcategory '
     'bankingStatement bankingTransaction bankRecSuggestion transactionMatch budgetCategory budgetExchangeRate '
     'budgetimport consolidatedExchangeRate currency currencyRate check creditCardCharge creditCardRefund deposit '
     'expenseCategory fairValueFormula fairValuePrice gLNumberingSequence globalAccountMapping itemAccountMapping '
     'nexus salesTaxItem taxAcct taxGroup taxLiabilityPayment taxSchedule taxType term paymentMethod '
     'paymentAdjustment paymentCard paymentCardToken paymentTokenType generalToken automatedClearingHouse '
     'digitalWalletConfiguration revRecFieldMapping revRecSchedule revRecTemplate otherName otherNameCategory'),
    ('billing', 'Billing', 'billing accounts, schedules, charges, subscriptions, price plans and usage',
     'billingAccount billingSchedule billingRevenueEvent charge subscription subscriptionChangeOrder subscriptionLine '
     'subscriptionPlan subscriptionTerm priceBook pricePlan usage'),
    ('hr', 'HR', 'employees, payroll, time tracking, time off and expenses',
     'employee hcmJob payrollItem paycheck paycheckInsightStatement paycheckJournal timeBill timeSheet timeOffRequest '
     'expenseReport expense'),
    ('projects', 'Projects', 'projects, project tasks, resource allocations and construction contracts',
     'job jobStatus jobType projectTask resourceAllocation resourceGroup constructionContract constructionEstimate'),
    ('company', 'Company', 'subsidiaries, departments, classes, locations and websites',
     'subsidiary department classification location webSite'),
]
FIRST_MOCK_PORT = 9596

# Nouns that cannot be derived from the record type name.
NOUNS = {'advIntercompanyJournalEntry': 'advanced intercompany journal entry', 'bom': 'bill of materials',
         'bomRevision': 'bill of materials revision', 'budgetimport': 'budget import', 'classification': 'class',
         'gLNumberingSequence': 'GL numbering sequence', 'hcmJob': 'HCM job', 'job': 'project',
         'jobStatus': 'project status', 'jobType': 'project type', 'taxAcct': 'tax account',
         'revRecFieldMapping': 'revenue recognition field mapping', 'revRecSchedule': 'revenue recognition schedule',
         'revRecTemplate': 'revenue recognition template', 'bankRecSuggestion': 'bank reconciliation suggestion',
         'webSite': 'website', 'automatedClearingHouse': 'automated clearing house (ACH) record',
         'timeBill': 'time entry', 'timeSheet': 'timesheet', 'unitsType': 'units type', 'term': 'payment term',
         'otherName': 'other name record', 'check': 'check', 'usage': 'usage record'}

def noun_of(rec):
    if rec in NOUNS: return NOUNS[rec]
    return re.sub(r'(?<=[a-z0-9])(?=[A-Z])', ' ', rec).lower()

def plural_word(word):
    if re.search(r'[^aeiou]y$', word): return word[:-1] + 'ies'
    if re.search(r'(s|x|sh|ch)$', word): return word + 'es'
    return word + 's'

def plural_noun(noun):
    if noun == 'bill of materials': return 'bills of materials'
    m = re.match(r'^(.*?)( \(ACH\) record| record)?$', noun)
    head = m.group(1)
    if m.group(2): return noun + 's'
    return re.sub(r'\w+$', lambda w: plural_word(w.group(0)), head)


LICENSE = '''// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

// AUTO-GENERATED FILE.
// This file is generated from the paths of the NetSuite REST record service specification.
'''

# Record types that do not work with an external ID
NO_EXTERNAL_ID = {'webSite'}

def pascal(name): return name[:1].upper() + name[1:]
def article(noun): return 'an' if noun[0] in 'aeiou' or noun.startswith('HCM') else 'a'

PAYLOAD_FIELDS = ['externalId', 'memo', 'name', 'title', 'message', 'comments', 'description']

def payload_field(schema):
    """A plain string field of the record type, for the payloads of the generated tests."""
    props = schema.get('properties', {})
    def usable(k):
        v = props[k]
        return v.get('type') == 'string' and 'format' not in v and not v.get('readOnly') and re.match(r'^[a-z][A-Za-z]+$', k)
    for k in PAYLOAD_FIELDS:
        if k in props and usable(k): return k
    for k in sorted(props):
        if usable(k) and k not in ('id', 'refName', 'type', 'class', 'function', 'order', 'limit', 'start', 'source',
                                   'version', 'object', 'service', 'resource', 'check', 'from', 'to', 'on', 'in', 'is'):
            return k
    return None

def generate(area, label, summary, records, port, paths, schemas, bal_dir, all_records):
    ops, tests, count = [], [], 0
    for rec in records:
        T, noun = pascal(rec), noun_of(rec)
        plural, nouns = plural_word(T), plural_noun(noun)
        coll, item = paths.get('/' + rec, {}), paths.get('/' + rec + '/{id}', {})
        a = article(noun)
        field = payload_field(schemas[T])
        id_doc = (f'Internal ID of the {noun}' if rec in NO_EXTERNAL_ID
                  else f'Internal ID of the {noun}, or its external ID prefixed with `eid:`')
        body = '{%s: "value"}' % field if field else '{}'
        calls = []
        if 'get' in item:
            ops.append(f"""
    # Gets {a} {noun}.
    #
    # + id - {id_doc}
    # + queries - Query options
    # + return - The {noun}, or a `netsuite:Error`
    remote isolated function get{T}(string id, *netsuite:GetRecordQueries queries)
            returns netsuite:{T}|netsuite:Error {{
        map<json> result = check self.genericClient->getRecord("{rec}", id, queries);
        netsuite:{T}|error value = result.cloneWithType();
        return value is error ? conversionError("{noun}", value) : value;
    }}""")
            calls.append(f"""    netsuite:{T} fetched = check areaClient->get{T}("42", expandSubResources = true);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/{rec}/42?expandSubResources=true");""")
        if 'get' in coll:
            ops.append(f"""
    # Lists {nouns}. Each item carries the `id` and `links` of {a} {noun}.
    #
    # + queries - Filter and paging options
    # + return - A page of {nouns}, or a `netsuite:Error`
    remote isolated function list{plural}(*netsuite:ListRecordsQueries queries)
            returns netsuite:RecordCollection|netsuite:Error {{
        return self.genericClient->listRecords("{rec}", queries);
    }}""")
            calls.append(f"""    netsuite:RecordCollection page = check areaClient->list{plural}('limit = 5);
    test:assertEquals(page.items.length(), 1);
    assertRequest("GET", "/services/rest/record/v1/{rec}?limit=5");""")
        if 'post' in coll:
            ops.append(f"""
    # Creates {a} {noun}.
    #
    # + payload - Fields of the {noun}
    # + options - Options of the request
    # + return - The ID and URL of the new {noun}, or a `netsuite:Error`
    remote isolated function create{T}(netsuite:{T} payload, *netsuite:CreateOptions options)
            returns netsuite:RecordLocation|netsuite:Error {{
        return self.genericClient->createRecord("{rec}", payload, options);
    }}""")
            calls.append(f"""    netsuite:RecordLocation created = check areaClient->create{T}({body});
    test:assertEquals(created.id, "900");
    assertRequest("POST", "/services/rest/record/v1/{rec}", {body});""")
        if 'patch' in item:
            ops.append(f"""
    # Updates the given fields of {a} {noun}.
    #
    # + id - {id_doc}
    # + payload - Fields to change
    # + options - Options of the request
    # + return - A `netsuite:Error` if the update fails
    remote isolated function update{T}(string id, netsuite:{T} payload, *netsuite:UpdateOptions options)
            returns netsuite:Error? {{
        return self.genericClient->updateRecord("{rec}", id, payload, options);
    }}""")
            calls.append(f"""    check areaClient->update{T}("42", {body});
    assertRequest("PATCH", "/services/rest/record/v1/{rec}/42", {body});""")
        if 'put' in item:
            ops.append(f"""
    # Creates the {noun} with the given external ID, or updates it if it exists.
    #
    # + externalId - External ID of the {noun}, with or without the `eid:` prefix
    # + payload - Fields of the {noun}
    # + options - Options of the request
    # + return - The ID and URL of the {noun} if NetSuite returns them, or a `netsuite:Error`
    remote isolated function upsert{T}(string externalId, netsuite:{T} payload, *netsuite:UpdateOptions options)
            returns netsuite:RecordLocation|netsuite:Error? {{
        return self.genericClient->upsertRecord("{rec}", externalId, payload, options);
    }}""")
            calls.append(f"""    netsuite:RecordLocation? upserted = check areaClient->upsert{T}("EXT-42", {{}});
    test:assertEquals(upserted?.id, "900");
    assertRequest("PUT", "/services/rest/record/v1/{rec}/eid:EXT-42", {{}});""")
        if 'delete' in item:
            ops.append(f"""
    # Deletes {a} {noun}.
    #
    # + id - {id_doc}
    # + return - A `netsuite:Error` if the deletion fails
    remote isolated function delete{T}(string id) returns netsuite:Error? {{
        return self.genericClient->deleteRecord("{rec}", id);
    }}""")
            calls.append(f"""    check areaClient->delete{T}("42");
    assertRequest("DELETE", "/services/rest/record/v1/{rec}/42");""")
        for target in all_records:
            if '/' + rec + '/{id}/!transform/' + target not in paths: continue
            TT, tn = pascal(target), noun_of(target)
            ops.append(f"""
    # Creates {article(tn)} {tn} from {a} {noun}.
    #
    # + id - {id_doc}
    # + payload - Fields to set on the new {tn}
    # + options - Options of the request
    # + return - The ID and URL of the new {tn} if NetSuite returns them, or a `netsuite:Error`
    remote isolated function transform{T}To{TT}(string id, netsuite:{TT} payload = {{}},
            *netsuite:CreateOptions options) returns netsuite:RecordLocation|netsuite:Error? {{
        return self.genericClient->transformRecord("{rec}", id, "{target}", payload, options);
    }}""")
            calls.append(f"""    netsuite:RecordLocation? {target}Location = check areaClient->transform{T}To{TT}("42");
    test:assertEquals({target}Location?.id, "900");
    assertRequest("POST", "/services/rest/record/v1/{rec}/42/!transform/{target}", {{}});""")
        count += len(calls)
        tests.append("\n@test:Config {}\nfunction test%sOperations() returns error? {\n%s\n}" % (T, '\n\n'.join(calls)))

    client = LICENSE + f"""
import ballerinax/netsuite;

# Client of the {label} records of Oracle NetSuite, with typed operations: {summary}.
# Use `netsuite:Client` for custom records, batch operations, SuiteQL and RESTlets.
@display {{label: "Oracle NetSuite {label}", iconPath: "icon.png"}}
public isolated client class Client {{
    private final netsuite:Client genericClient;

    # Initializes the connector.
    #
    # + config - Configurations of the connector
    # + return - A `netsuite:Error` if the initialization fails
    public isolated function init(netsuite:ConnectionConfig config) returns netsuite:Error? {{
        self.genericClient = check new (config);
    }}
""" + '\n'.join(ops) + """
}

isolated function conversionError(string noun, error cause) returns netsuite:Error {
    return error netsuite:Error(string `NetSuite returned a ${noun} in an unexpected format`, cause);
}
"""
    first_get_rec = next(r for r in records if 'get' in paths.get('/' + r + '/{id}', {}))
    first_get = pascal(first_get_rec)
    test = LICENSE + f"""
import ballerina/http;
import ballerina/test;
import ballerinax/netsuite;

const MOCK_URL = "http://localhost:{port}";

// The last request that the mock service received.
isolated [string, string, json] lastRequest = ["", "", ()];

// A minimal NetSuite record service. Authentication and request formats are tested in the root module.
service / on new http:Listener({port}) {{
    isolated resource function default [string... segments](http:Request request) returns http:Response {{
        string|http:ClientError text = request.getTextPayload();
        json body = ();
        if text is string && text.trim() != "" {{
            json|error parsed = text.fromJsonString();
            body = parsed is error ? text : parsed;
        }}
        lock {{
            lastRequest = [request.method, request.rawPath, body.clone()];
        }}
        http:Response response = new;
        string recordType = segments[4];
        if request.method == "GET" && segments.length() == 6 {{
            // A record whose `links` field is not a list does not fit the typed record
            response.setJsonPayload(segments[5] == "bad-format" ? {{id: "1", links: "none"}} : {{id: segments[5], links: []}});
        }} else if request.method == "GET" {{
            response.setJsonPayload({{items: [{{id: "42", links: []}}], count: 1, hasMore: false, offset: 0,
                totalResults: 1}});
        }} else if request.method == "POST" || request.method == "PUT" {{
            string createdType = segments.length() == 8 ? segments[7] : recordType;
            response.statusCode = 204;
            response.setHeader("Location", string `${{MOCK_URL}}/services/rest/record/v1/${{createdType}}/900`);
        }} else {{
            response.statusCode = 204;
        }}
        return response;
    }}
}}

final Client areaClient = check new ({{
    accountId: "1234567",
    serviceUrl: MOCK_URL,
    auth: {{consumerKey: "key", consumerSecret: "secret", tokenId: "token", tokenSecret: "secret"}}
}});

isolated function assertRequest(string method, string rawPath, json body = ()) {{
    [string, string, json] request;
    lock {{
        request = lastRequest.clone();
    }}
    test:assertEquals(request[0], method);
    test:assertEquals(request[1], rawPath);
    test:assertEquals(request[2], body);
}}
""" + '\n'.join(tests) + f"""

@test:Config {{}}
function testInvalidIdIsRejected() {{
    netsuite:Error? result = areaClient->delete{pascal(next(r for r in records if 'delete' in paths.get('/' + r + '/{id}', {})))}(" ");
    test:assertTrue(result is netsuite:Error);
}}

@test:Config {{}}
function testFieldSelection() returns error? {{
    netsuite:{first_get} fetched = check areaClient->get{first_get}("42", fields = ["id", "externalId"]);
    test:assertEquals(fetched["id"], "42");
    assertRequest("GET", "/services/rest/record/v1/{first_get_rec}/42?fields=id%2CexternalId");
}}

@test:Config {{}}
function testUnexpectedFormatIsAnError() {{
    netsuite:{first_get}|netsuite:Error result = areaClient->get{first_get}("bad-format");
    if result is netsuite:Error {{
        test:assertTrue(result.message().includes("unexpected format"));
    }} else {{
        test:assertFail("Expected a netsuite:Error");
    }}
}}
"""
    record_list = ', '.join('`%s`' % pascal(r) for r in records)
    first = pascal(records[0])
    readme = f"""## Overview

The `ballerinax/netsuite.{area}` module provides typed operations for the {label} records of [Oracle NetSuite](https://www.netsuite.com/): {summary}.

Each record type has the `get`, `list`, `create`, `update`, `upsert` and `delete` operations that NetSuite offers for it, with typed records, and a `transform` operation for each record that NetSuite can create from it. The module has {count} operations for {len(records)} record types:

{record_list}.

The module uses the same configuration as the `ballerinax/netsuite` module. Use `netsuite:Client` for custom records, batch operations, SuiteQL queries and RESTlets.

## Quickstart

```ballerina
import ballerinax/netsuite;
import ballerinax/netsuite.{area};

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

final {area}:Client {area}Client = check new ({{
    accountId,
    auth: {{
        clientId,
        certificateId,
        privateKey: {{path: privateKeyPath}}
    }}
}});

public function main() returns error? {{
    netsuite:RecordCollection page = check {area}Client->list{plural_word(first)}('limit = 10);
    foreach map<json> item in page.items {{
        netsuite:{first} {records[0]} = check {area}Client->get{first}(check item.id);
    }}
}}
```

Custom fields are not declared in the typed records. The records are open, so you set and read a custom field as a rest field, for example `{{"custbody_channel": "web"}}`.
"""
    out = os.path.join(bal_dir, area)
    os.makedirs(os.path.join(out, 'tests'), exist_ok=True)
    open(os.path.join(out, 'client.bal'), 'w').write(client)
    open(os.path.join(out, 'tests', 'test.bal'), 'w').write(test)
    return count

def main(operations_path, spec_path, bal_dir):
    # operations.json lists the methods that NetSuite offers on each path of the record service
    operations = json.load(open(operations_path))
    validate(operations)
    paths = {path: dict.fromkeys(methods, {}) for path, methods in operations.items()}
    schemas = json.load(open(spec_path))['components']['schemas']
    all_records = sorted({p.split('/')[1] for p in paths})
    assigned = [r for a in AREAS for r in a[3].split()]
    if sorted(assigned) != all_records:
        dup = sorted({r for r in assigned if assigned.count(r) > 1})
        raise SystemExit('assignment mismatch: missing %s, unknown %s, duplicate %s' % (
            sorted(set(all_records) - set(assigned)), sorted(set(assigned) - set(all_records)), dup))
    total, rows = 0, []
    for i, (area, label, summary, recs) in enumerate(AREAS):
        records = recs.split()
        n = generate(area, label, summary, records, FIRST_MOCK_PORT + i, paths, schemas, bal_dir, all_records)
        total += n
        rows.append('| `ballerinax/netsuite.%s` | %s%s | %d | %d |' % (area, summary[:1].upper(), summary[1:], len(records), n))
        print('%-14s records %3d operations %4d' % (area, len(records), n))
    print('total operations', total)
    print('\n'.join(rows))
    print('export = [' + ', '.join('"%s"' % m for m in ['netsuite'] + ['netsuite.' + a[0] for a in AREAS]) + ']')

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2], sys.argv[3])
