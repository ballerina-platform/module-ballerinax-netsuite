"""Writes docs/spec/operations.json: the methods that NetSuite offers on each path of the REST record service.

Usage: python3 -I extract_operations.py <specification of the record service> <operations.json>

The input is the OpenAPI specification that an account serves from its metadata catalog
(GET /services/rest/record/v1/metadata-catalog?select=<record types>, with the header
Accept: application/swagger+json) for the standard record types. Only the paths and their methods are read.

The catalog lists the same methods for almost every record type. UNSUPPORTED removes the operations that
the NetSuite help center says a record type does not support.
"""
import json, re, sys

METHODS = ('get', 'post', 'put', 'patch', 'delete')
PATH = re.compile(r'^/[A-Za-z]+(/\{id\}(/!transform/[A-Za-z]+)?)?$')

# Record type -> (methods to remove from the collection path, methods to remove from the /{id} path)
UNSUPPORTED = {
    # "Only GET (Read, Search) operation is supported for REST web services."
    'subsidiary': (['post'], ['patch', 'put', 'delete']),
    # "The website record does not work with external ID.", so it has no upsert
    'webSite': ([], ['put']),
    # "You cannot create standalone inventory number records." "You cannot delete inventory number records."
    'inventoryNumber': (['post'], ['put', 'delete']),
    # "You can create a deposit application only by transformation."
    'depositApplication': (['post'], ['put']),
}

def validate(operations):
    """Fails when a path or a method is not one that the generator understands."""
    for path, methods in operations.items():
        if not PATH.match(path):
            raise SystemExit(f'unexpected path: {path}')
        if not methods or sorted(set(methods)) != methods or not set(methods) <= set(METHODS):
            raise SystemExit(f'unexpected methods of {path}: {methods}')
        if '!transform' in path:
            source = path.split('/')[1]
            if methods != ['post'] or f'/{source}/{{id}}' not in operations:
                raise SystemExit(f'unexpected transform path: {path}')
    for record, (collection, item) in UNSUPPORTED.items():
        if set(collection) & set(operations.get(f'/{record}', [])) or set(item) & set(operations.get(f'/{record}/{{id}}', [])):
            raise SystemExit(f'{record} has an operation that NetSuite does not support')

def main(spec_path, out_path):
    paths = json.load(open(spec_path))['paths']
    # The attach and detach paths are left out: the netsuite package has these operations for every record type
    operations = {path: sorted(m for m in item if m in METHODS) for path, item in sorted(paths.items())
                  if PATH.match(path)}
    for record, (collection, item) in UNSUPPORTED.items():
        for path, removed in ((f'/{record}', collection), (f'/{record}/{{id}}', item)):
            if path in operations:
                operations[path] = [m for m in operations[path] if m not in removed]
    # The catalog repeats the methods of the /{id} path on the collection path, which only lists and creates
    operations = {path: (methods if '{id}' in path else [m for m in methods if m in ('get', 'post')])
                  for path, methods in operations.items()}
    operations = {path: methods for path, methods in operations.items() if methods}
    validate(operations)
    with open(out_path, 'w') as out:
        out.write('{\n' + ',\n'.join(f'  {json.dumps(p)}: {json.dumps(m)}' for p, m in operations.items()) + '\n}\n')
    print(len(operations), 'paths,', sum(len(m) for m in operations.values()), 'operations')

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
