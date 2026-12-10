# Order to invoice

This example takes an order through to billing in NetSuite. It:

1. Creates a sales order with one line for a customer (`createRecord`).
2. Transforms the sales order into an invoice (`transformRecord`).
3. Updates the customer in a batch, which NetSuite runs as an asynchronous job (`updateRecords`).
4. Waits for the job and prints the status of each of its tasks (`getAsyncJob`, `listAsyncJobTasks`, `getAsyncJobTask`).

## Prerequisites

Follow the [prerequisites](../README.md#prerequisites) of the examples, and create a `Config.toml` file in this directory:

```toml
accountId = "<Account ID>"
clientId = "<Client ID of the integration record>"
certificateId = "<Certificate ID>"
privateKeyPath = "<Path of the private key PEM file>"
customerId = "<Internal ID of a customer>"
itemId = "<Internal ID of an item>"
```

## Run the example

```bash
bal run
```
