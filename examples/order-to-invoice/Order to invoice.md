# Order to invoice

This example takes an order through to billing in NetSuite. It:

1. Creates a sales order with one line for a customer (`createRecord`).
2. Transforms the sales order into an invoice (`transformRecord`).
3. Updates the customer in a batch, which NetSuite runs as an asynchronous job (`updateRecords`).
4. Waits for the job and prints the status of each of its tasks (`getAsyncJob`, `listAsyncJobTasks`, `getAsyncJobTask`).

## Prerequisites

The example bills a sales order as soon as it creates it. NetSuite does that only when:

- New sales orders are approved when they are created. If your account creates them as **Pending Approval**, approve the order before it is billed, or set the default sales order status to **Pending Fulfillment** at **Setup > Accounting > Accounting Preferences > Order Management**.
- The item can be invoiced before it is fulfilled. Use an item whose **Can be Fulfilled/Received** box is cleared (a service or non-inventory item can have it checked), or an account where **Advanced Shipping** is off or **Invoice in Advance of Fulfillment** is on. Otherwise, fulfill the order first by transforming it to an `itemFulfillment`.

If NetSuite refuses to bill the order, the example deletes the sales order that it created and returns the error. If the request fails without an answer of NetSuite, or with a server or gateway error (HTTP 5xx), the example leaves the order and tells you to check it.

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
