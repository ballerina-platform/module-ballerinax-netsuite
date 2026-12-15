"""Writes the build file, docs.json and Ballerina.toml of each area package, and registers the packages
in the Gradle build and the workflows.

Usage: python3 -I gen_area_scaffolding.py <repo root>   (after gen_area_packages.py)
"""
import json, os, re, sys

root = sys.argv[1]
areas = json.load(open(os.path.join(root, 'docs', 'sanitation', 'areas.json')))
license_header = open(os.path.join(root, 'ballerina', 'netsuite', 'build.gradle')).read().split('*/')[0] + '*/\n'
base_gradle = open(os.path.join(root, 'ballerina', 'netsuite', 'build.gradle')).read().split('*/', 1)[1]
base_version = re.search(r'(?m)^netsuiteBaseVersion=(.+)$', open(os.path.join(root, 'gradle.properties')).read()).group(1).strip()
toml_template = open(os.path.join(root, 'build-config', 'resources', 'Ballerina.toml')).read()

# The area packages are built on a released version of the base package (netsuiteBaseVersion in gradle.properties)
BASE_DEPENDENCY = '''// The released version of the netsuite package that this package is built on
def netsuiteDependency = """
[[dependency]]
org = "ballerinax"
name = "netsuite"
version = "${project.netsuiteBaseVersion}"
"""
'''

for area, info in areas.items():
    out = os.path.join(root, 'ballerina', area)
    label, records = info['label'], info['records']
    first = info['recordTypes'][0]
    variable = first[0].lower() + first[1:]
    list_name = re.search(r'remote isolated function (list\w+)\(', open(os.path.join(out, 'client.bal')).read()).group(1)
    docs = {
        'display-name': f'Oracle NetSuite {label}',
        'keywords': ['NetSuite', 'ERP', label],
        'description': f'The `ballerinax/netsuite.{area}` connector provides typed operations for the {label} records of '
                       f'[Oracle NetSuite](https://www.netsuite.com/) through SuiteTalk REST web services: {records}.',
        'key-features': [
            f'{info["operations"]} typed operations for {len(info["recordTypes"])} record types',
            'Get, list, create, update, upsert and delete operations, as NetSuite offers them for each record type',
            *(['Transform operations for the records that NetSuite can create from another record']
              if 'remote isolated function transform' in open(os.path.join(out, 'client.bal')).read() else []),
            'OAuth 2.0 client credentials and token-based authentication, with the configuration of the `ballerinax/netsuite` connector',
        ],
        'record-types': ', '.join(f'`{name}`' for name in info['recordTypes']),
        'import-statement': f'import ballerinax/netsuite;\nimport ballerinax/netsuite.{area};',
        'client-init': f'final {area}:Client {area}Client = check new ({{',
        'api-invocation': f'    netsuite:RecordCollection page = check {area}Client->{list_name}(\'limit = 10);\n'
                          f'    foreach map<json> item in page.items {{\n'
                          f'        {area}:{first} {variable} = check {area}Client->get{first}((check item.id).toString());\n'
                          f'    }}',
    }
    json.dump(docs, open(os.path.join(out, 'docs.json'), 'w'), indent=2)
    open(os.path.join(out, 'docs.json'), 'a').write('\n')
    keywords = ', '.join(f'"{k}"' for k in docs['keywords'])
    gradle = base_gradle.replace("description = 'Ballerina - Oracle NetSuite connector'",
                                 f"description = 'Ballerina - Oracle NetSuite {label} connector'")
    gradle = gradle.replace('def packageName = "netsuite"', f'def packageName = "netsuite.{area}"')
    gradle = gradle.replace('project.netsuiteVersion', f'project.{area}Version')
    gradle = gradle.replace('"@display.name@", "Oracle NetSuite")', f'"@display.name@", "Oracle NetSuite {label}")')
    gradle = gradle.replace('\'"NetSuite", "ERP", "SuiteTalk", "SuiteQL"\'', f"'{keywords}'")
    gradle = gradle.replace('.replace("@dependencies@", "")', '.replace("@dependencies@", netsuiteDependency)')
    gradle = gradle.replace('def ballerinaTomlFile =', BASE_DEPENDENCY + 'def ballerinaTomlFile =')
    gradle = gradle.replace("versionProperties = ['netsuiteVersion']", f"versionProperties = ['{area}Version']")
    gradle = gradle.replace("tagTemplate = 'netsuite-v${version}'", f"tagTemplate = '{area}-v${{version}}'")
    gradle = gradle.replace('requireBranch = "release-netsuite-${moduleVersion}"', f'requireBranch = "release-{area}-${{moduleVersion}}"')
    assert gradle.count('netsuiteBaseVersion') == 1 and 'netsuiteVersion' not in gradle and f'"netsuite.{area}"' in gradle
    open(os.path.join(out, 'build.gradle'), 'w').write(license_header + gradle)
    toml = toml_template.replace('@package.name@', f'netsuite.{area}').replace('@toml.version@', '1.0.0')
    toml = toml.replace('@display.name@', docs['display-name']).replace('@keywords@', keywords)
    toml = toml.replace('@dependencies@', '\n[[dependency]]\norg = "ballerinax"\nname = "netsuite"\nversion = "%s"\n' % base_version)
    open(os.path.join(out, 'Ballerina.toml'), 'w').write(toml)

# The README of each package, from the shared template and the docs.json of the package
readme_template = open(os.path.join(root, 'build-config', 'resources', 'README.md')).read()
for area in areas:
    out = os.path.join(root, 'ballerina', area)
    docs = json.load(open(os.path.join(out, 'docs.json')))
    readme = readme_template
    for key in ('description', 'record-types', 'import-statement', 'client-init', 'api-invocation'):
        readme = readme.replace(f'@{key}@', docs[key])
    readme = readme.replace('@key-features@', '\n'.join(f'- {item}' for item in docs['key-features']))
    assert '@' not in re.sub(r'`[^`]*`', '', readme.replace('@import', '')), area
    open(os.path.join(out, 'README.md'), 'w').write(readme)

names = list(areas)
# settings.gradle
p = os.path.join(root, 'settings.gradle'); s = open(p).read()
s = re.sub(r"(include ':netsuite-ballerina:netsuite'\n)(include ':netsuite-ballerina:\w+'\n)*",
           lambda m: m.group(1) + ''.join(f"include ':netsuite-ballerina:{a}'\n" for a in names), s)
s = re.sub(r"(project\(':netsuite-ballerina:netsuite'\)\.projectDir = file\(\"ballerina/netsuite\"\)\n)(project\(':netsuite-ballerina:\w+'\)[^\n]*\n)*",
           lambda m: m.group(1) + ''.join(f"project(':netsuite-ballerina:{a}').projectDir = file(\"ballerina/{a}\")\n" for a in names), s)
open(p, 'w').write(s)
# gradle.properties
p = os.path.join(root, 'gradle.properties'); s = open(p).read()
# A package that is already there keeps its version. A new package starts at 1.0.0
missing = [a for a in names if not re.search(rf"(?m)^{a}Version=", s)]
s = re.sub(r"(?m)^(netsuiteBaseVersion=[^\n]*\n)", lambda m: m.group(1) + ''.join(f"{a}Version=1.0.0-SNAPSHOT\n" for a in missing), s, count=1)
open(p, 'w').write(s)
# ballerina/build.gradle
p = os.path.join(root, 'ballerina', 'build.gradle'); s = open(p).read()
s = re.sub(r"(    dependsOn\(':netsuite-ballerina:netsuite:build'\)\n)(    dependsOn\(':netsuite-ballerina:\w+:build'\)\n)*",
           lambda m: m.group(1) + ''.join(f"    dependsOn(':netsuite-ballerina:{a}:build')\n" for a in names), s)
open(p, 'w').write(s)
# workflows
for wf in ('release.yml', 'dev-stage-release-single.yml'):
    p = os.path.join(root, '.github', 'workflows', wf); s = open(p).read()
    s = re.sub(r"(          - netsuite\n)(          - \w+\n)*", lambda m: m.group(1) + ''.join(f"          - {a}\n" for a in names), s)
    open(p, 'w').write(s)
print('scaffolded', len(names), 'packages')
