# Sanitation for the OpenAPI specification

_Author_: @RDPerera \
_Created_: 2026-12-09 \
_Edition_: Swan Lake

## Introduction

Oracle publishes no static OpenAPI specification for the NetSuite REST record service. Each account serves its own specification from the metadata catalog (`GET /services/rest/record/v1/metadata-catalog?select=<record types>` with the `Accept: application/swagger+json` header), and that specification includes the custom fields and custom record types of the account.

`openapi.json` in this directory is derived from the metadata catalog of a NetSuite sandbox account (NetSuite release 2026.2). It holds the schemas of the record types that the connector provides typed records for. The connector's operations are written by hand and are not generated from it.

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

## Generating the packages

The packages of the business areas (`ballerina/sales`, `ballerina/finance` and so on) are generated in three steps. The `netsuite` package is written by hand.

1. Generate the record types from the sanitized specification with the Ballerina OpenAPI tool. Only the generated `types.bal` is used. `--nullable` makes every field accept `null`, because NetSuite returns `null` for empty fields.

    ```bash
    bal openapi -i docs/spec/openapi.json --mode client --nullable -o <output directory>
    ```

2. Generate the client and the tests of each area from the paths of the sanitized specification with `docs/sanitation/gen_area_clients.py`. Each record type is assigned to one area, and an operation is generated only for a path and method that the specification has.

3. Generate the packages with `docs/sanitation/gen_area_packages.py` and `docs/sanitation/gen_area_scaffolding.py`. Each package gets its client, its tests, only the record types that its operations use, a `docs.json` file, and a README from `build-config/resources/README.md`. A record type that several areas use is repeated in each of them, so the packages do not depend on each other.

The scripts make one change to the generated types: the `id` of `EnumValue` accepts a boolean as well as a string. NetSuite returns a boolean `id` in the enumeration value of a yes or no field, for example `dateDriven` of a payment term, although the specification declares a string.
