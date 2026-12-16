# Sanitation for the OpenAPI specification

_Author_: @RDPerera \
_Created_: 2026-12-09 \
_Edition_: Swan Lake

## Introduction

Oracle publishes no static OpenAPI specification for the NetSuite REST record service. Each account serves its own specification from the metadata catalog (`GET /services/rest/record/v1/metadata-catalog?select=<record types>` with the `Accept: application/swagger+json` header), and that specification includes the custom fields and custom record types of the account.

`openapi.json` in this directory is derived from the metadata catalog of a NetSuite sandbox account (NetSuite release 2026.2). It holds the schemas of the record types that the connector provides typed records for. The `netsuite` package is written by hand and is not generated from it. The packages of the business areas are generated from it and from `operations.json`, as described below.

## Sanitations

These changes were made to the downloaded specification, in this order.

1. **Removed account-specific content.**
   - Custom fields: every property and every entry of a field list whose name starts with `custbody`, `custcol`, `custentity`, `custitem`, `custrecord`, `custevent` or `custpage`. The `x-ns-custom-field` flag is not set on every custom field, so the name prefix is used.
   - Custom segments: every property whose name starts with `cseg`.
   - Custom record types, custom lists and custom transaction types.
   - The account ID, the user name and the role in `info.description`, and the account-specific server URL.
2. **Kept the schemas of the 226 standard record types** and the schemas they refer to. All paths were removed. One placeholder `GET` path for each record type was added so that the Ballerina OpenAPI tool generates every schema.
3. **Renamed the schemas** to Ballerina type names: `customer-addressBookElement` became `CustomerAddressBookElement`, `nsLink` became `Link`, and `nsResource` became `RecordRef`.
4. **Replaced inline enumeration objects** (an object with only `id` and `refName`) with a reference to one shared schema, `EnumValue`.
5. **Replaced `oneOf` fields with a reference.** A field that takes either a reference or one of several full records (for example `entity` of a vendor bill) is declared as a `RecordRef`, so that a record literal such as `{id: "12"}` is not ambiguous.
6. **Removed `enum` lists.** The allowed values differ between accounts and NetSuite releases, and a typed record must not reject a value that a newer release adds.
7. **Removed the `x-ns-*` extensions**, which the generated types do not use.
8. **Left four arrays untyped.** Oracle's specification declares `quantity` of the `*-priceElement` schemas as an array without an item schema, which is not valid OpenAPI.
9. **Cleaned up text.** HTML entities in titles and descriptions were decoded, and a title is used as the description of a property that has none.
10. **Sorted** the schemas and their properties by name.
11. **Declared five date fields as strings.** Oracle's specification declares `tokenExpirationDate` of `GeneralToken`, `expirationDate` and `validFromDate` of `PaymentCard`, and `cardExpirationDate` and `tokenExpirationDate` of `PaymentCardToken` as objects, but NetSuite sends and accepts them as strings such as `"2029-12"`.

## Operations

`docs/spec/operations.json` lists the methods that NetSuite offers on each path of the record service: the collection path, the `/{id}` path and the `/{id}/!transform/{type}` paths of each record type. `docs/sanitation/extract_operations.py` writes it from the paths of the specification that the account serves, before the paths are removed from `openapi.json`:

```bash
python3 -I docs/sanitation/extract_operations.py <specification of the record service> docs/spec/operations.json
```

The script validates the paths and the methods, and the client generator validates the file again when it reads it. The script makes these changes:

1. **Left out the attach and detach paths.** The `netsuite` package has these operations for every record type.
2. **Kept only `GET` and `POST` on the collection paths.** The metadata catalog repeats the methods of the `/{id}` path there.
3. **Removed the operations that the NetSuite help center says a record type does not support**, although the metadata catalog lists them:
    - `subsidiary`: only reading is supported, so create, update, upsert and delete are removed.
    - `webSite`: the record does not work with an external ID, so upsert is removed.
    - `inventoryNumber`: NetSuite creates these records itself and they cannot be deleted, so create, upsert and delete are removed.
    - `depositApplication`: it can be created only by transforming a customer deposit, so create and upsert are removed.

## Generating the packages

The `netsuite` package is written by hand. The packages of the business areas (`ballerina/sales`, `ballerina/finance` and so on) are generated from `docs/spec/openapi.json` and `docs/spec/operations.json` in four steps. Run them from the root of the repository. They reproduce the committed packages.

1. Generate the record types from the schemas with the Ballerina OpenAPI tool. Only the generated `types.bal` is used. `--nullable` makes every field accept `null`, because NetSuite returns `null` for empty fields.

    ```bash
    mkdir -p build/gen/oas
    bal openapi -i docs/spec/openapi.json --mode client --nullable -o build/gen/oas
    ```

2. Generate the client and the tests of each area. Each record type is assigned to one area in the script, and an operation is generated only for a path and method that `operations.json` has.

    ```bash
    python3 -I docs/sanitation/gen_area_clients.py docs/spec/operations.json docs/spec/openapi.json build/gen/areas
    ```

3. Generate the packages. Each package gets its client, its tests and only the record types that its operations use. A record type that several areas use is repeated in each of them, so the packages do not depend on each other.

    ```bash
    python3 -I docs/sanitation/gen_area_packages.py build/gen/oas/types.bal build/gen/areas .
    ```

4. Generate the build file, `Ballerina.toml`, `docs.json` and the README of each package from the templates in `build-config/resources`, and register the packages in the Gradle build and the workflows.

    ```bash
    python3 -I docs/sanitation/gen_area_scaffolding.py .
    ```

The scripts make two changes to the generated code:

- The `id` of `EnumValue` accepts a boolean as well as a string. NetSuite returns a boolean `id` in the enumeration value of a yes or no field, for example `dateDriven` of a payment term, although the specification declares a string.
- The typed `get` operations do not offer `simpleEnumFormat`, because the typed records expect an enumeration value as an object.
