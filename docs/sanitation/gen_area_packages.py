"""Generates the area packages (ballerina/<area>) of the NetSuite connector.

Usage: python3 -I gen_area_packages.py <record_types.bal> <dir with <area>/client.bal, tests/test.bal> <repo root>

Input: the record types that the Ballerina OpenAPI tool generates from the sanitised specification of the
REST record service, and the client and test of each area as generated from the paths of the specification.
Each package gets only the record types that its operations use, so the packages do not depend on each other.
"""
import json, os, re, sys

AREAS = [
    ('sales', 'Sales', 'customers, contacts, opportunities, estimates, sales orders, fulfillments, invoices, payments, refunds and returns'),
    ('crm', 'CRM', 'campaigns, support cases, activities and messages'),
    ('purchasing', 'Purchasing', 'vendors, purchase orders, receipts, vendor bills, payments, credits and returns'),
    ('inventory', 'Inventory', 'items, bins, stock adjustments, counts and transfers'),
    ('manufacturing', 'Manufacturing', 'bills of materials, routings, work orders and assembly builds'),
    ('finance', 'Finance', 'accounts, journals, banking, budgets, currencies, taxes, payment instruments and revenue recognition'),
    ('billing', 'Billing', 'billing accounts, schedules, charges, subscriptions, price plans and usage'),
    ('hr', 'HR', 'employees, payroll, time tracking, time off and expenses'),
    ('projects', 'Projects', 'projects, project tasks, resource allocations and construction contracts'),
    ('company', 'Company', 'subsidiaries, departments, classes, locations and websites'),
]
# Types of the base package that the area clients use with the `netsuite:` prefix
BASE_TYPES = {'Client', 'ConnectionConfig', 'Error', 'ApiError', 'RecordCollection', 'RecordLocation',
              'ListRecordsQueries', 'CreateOptions', 'UpdateOptions', 'GetRecordQueries'}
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
'''

def parse_types(path):
    """Returns {name: block text} for every public type of the file."""
    lines = open(path).read().split('\n')
    blocks, i = {}, 0
    while i < len(lines):
        m = re.match(r'public type (\w+) record \{$', lines[i])
        if not m:
            i += 1
            continue
        start = i
        while start > 0 and lines[start - 1].startswith('#'):
            start -= 1
        end = i
        while lines[end] != '};':
            end += 1
        head = [l for l in lines[start:i]]
        # A doc comment that the tool left behind from a type that is not generated
        if any('controlling the behaviours when communicating with a remote HTTP endpoint' in l for l in head):
            head = []
        blocks[m.group(1)] = '\n'.join(head + lines[i:end + 1])
        i = end + 1
    return blocks

def fix_enum_value(block):
    """NetSuite returns a boolean `id` in the enumeration value of a yes or no field (for example `dateDriven`
    of a payment term), which the specification declares as a string."""
    if not block.split('public type ')[1].startswith('EnumValue '):
        return block
    fixed = block.replace('    # Internal identifier of the value\n    string? id?;',
                          '    # Internal identifier of the value. NetSuite returns a boolean for a field that holds a yes or no choice\n'
                          '    string|boolean? id?;')
    assert fixed != block
    return fixed

def references(block, names):
    code = '\n'.join(l for l in block.split('\n')[1:] if not l.lstrip().startswith('#'))
    return {t for t in re.findall(r'\b[A-Z]\w*\b', code) if t in names}

def closure(roots, blocks, refs):
    seen, todo = set(), list(roots)
    while todo:
        name = todo.pop()
        if name in seen:
            continue
        seen.add(name)
        todo.extend(refs[name] - seen)
    return seen

def main():
    types_path, areas_dir, root = sys.argv[1:4]
    blocks = parse_types(types_path)
    names = set(blocks)
    refs = {name: references(block, names) for name, block in blocks.items()}
    summary = {}
    for area, label, records in AREAS:
        client = open(os.path.join(areas_dir, area, 'client.bal')).read()
        test = open(os.path.join(areas_dir, area, 'tests', 'test.bal')).read()
        used = {t for t in re.findall(r'netsuite:(\w+)', client + test) if t in names and t not in BASE_TYPES}
        local = closure(used, blocks, refs)

        def localise(source):
            return re.sub(r'netsuite:(\w+)', lambda m: m.group(1) if m.group(1) in local else m.group(0), source)

        client = localise(client)
        # NetSuite returns an enumeration value as plain text in the simple format, which the typed
        # records do not accept, so the typed operations do not offer that option
        client = client.replace('*netsuite:GetRecordQueries queries)', '*GetQueries queries)')
        client = re.sub(r'self\.genericClient->getRecord\("(\w+)", id, queries\)',
                        r'self.genericClient->getRecord("\1", id, toGetRecordQueries(queries))', client)
        client = client.replace('''isolated function conversionError(''', '''isolated function toGetRecordQueries(GetQueries queries) returns netsuite:GetRecordQueries {
    netsuite:GetRecordQueries result = {};
    boolean? expandSubResources = queries?.expandSubResources;
    if expandSubResources is boolean {
        result.expandSubResources = expandSubResources;
    }
    string[]? fields = queries?.fields;
    if fields is string[] {
        result.fields = fields;
    }
    return result;
}

isolated function conversionError(''')
        client = client.replace('# Use `netsuite:Client` for custom records',
                                '# Use the client of the `ballerinax/netsuite` package for custom records')
        client = client.replace('// This file is generated from the paths of the NetSuite REST record service specification.',
                                '// This file is generated by docs/sanitation/gen_area_packages.py.')
        test = localise(test).replace('// This file is generated from the paths of the NetSuite REST record service specification.',
                                      '// This file is generated by docs/sanitation/gen_area_packages.py.')
        test = test.replace('Authentication and request formats are tested in the root module.',
                            'Authentication and request formats are tested in the netsuite package.')
        out = os.path.join(root, 'ballerina', area)
        os.makedirs(os.path.join(out, 'tests'), exist_ok=True)
        open(os.path.join(out, 'client.bal'), 'w').write(client)
        open(os.path.join(out, 'tests', 'test.bal'), 'w').write(test)
        types = [LICENSE, '// AUTO-GENERATED FILE.\n// This file is generated by docs/sanitation/gen_area_packages.py from the record types that the\n'
                 '// Ballerina OpenAPI tool generates for the NetSuite REST record service.\n',
                 '''# Query options to get a record.
public type GetQueries record {|
    # Whether to expand all sublists, sublist lines and subrecords of the record
    boolean expandSubResources?;
    # Names of the fields and sublists to return. All are returned when omitted
    string[] fields?;
|};
''']
        types += [fix_enum_value(blocks[name]) + '\n' for name in sorted(local)]
        open(os.path.join(out, 'types.bal'), 'w').write('\n'.join(types))
        record_types = re.findall(r'remote isolated function get(\w+)\(', client)
        summary[area] = {'label': label, 'records': records, 'recordTypes': record_types,
                         'operations': len(re.findall(r'remote isolated function ', client)), 'types': len(local)}
        print(f'{area}: {len(record_types)} record types, {summary[area]["operations"]} operations, {len(local)} types')
    json.dump(summary, open(os.path.join(root, 'docs', 'sanitation', 'areas.json'), 'w'), indent=2)

main()
