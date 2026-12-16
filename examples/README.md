# Examples

The `ballerinax/netsuite` connector provides practical examples that illustrate its usage in various scenarios.

1. [Customer management](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/customer-management): upsert a customer by external ID, read it back as a record and query customers with SuiteQL.
2. [Order to invoice](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/order-to-invoice): create a sales order, transform it into an invoice and update customers in a batch job.
3. [Custom record operations](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/custom-record-operations): create, update, upsert, batch create and delete records of a custom record type, without touching standard records.
4. [Sales order processing](https://github.com/ballerina-platform/module-ballerinax-netsuite/tree/master/examples/sales-order-processing): use the typed operations of the `ballerinax/netsuite.sales` connector to create, fulfill and bill a sales order.

## Prerequisites

1. Set up NetSuite for OAuth 2.0 client credentials as the [setup guide](https://github.com/ballerina-platform/module-ballerinax-netsuite#setup-guide) describes.
2. For each example, create a `Config.toml` file in the example directory with your values:

    ```toml
    accountId = "<Account ID>"
    clientId = "<Client ID of the integration record>"
    certificateId = "<Certificate ID>"
    privateKeyPath = "<Path of the private key PEM file>"
    ```

    The order to invoice and sales order processing examples also need `customerId` and `itemId`: the internal IDs of a customer and of an item in your account.

The examples create and change records, so run them against a sandbox account.

## Run an example

Execute the following commands to build an example from the source:

* To build an example:

    ```bash
    bal build
    ```

* To run an example:

    ```bash
    bal run
    ```

## Build the examples with the local module

**Warning**: Due to the absence of support for reading local repositories for single Ballerina files, the bala of the module is manually written to the central repository as a workaround. Consequently, the bash script may modify your local Ballerina repositories.

Execute the following commands to build all the examples against the changes you have made to the module locally:

* To build all the examples:

    ```bash
    ./build.sh build
    ```

* To run all the examples:

    ```bash
    ./build.sh run
    ```
