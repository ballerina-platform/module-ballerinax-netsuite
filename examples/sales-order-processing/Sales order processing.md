# Sales order processing

This example uses the typed operations of the `ballerinax/netsuite.sales` connector. It:

1. Reads a customer as a typed `sales:Customer` record (`getCustomer`).
2. Creates a sales order with one line (`createSalesOrder`) and reads it back (`getSalesOrder`).
3. Creates an item fulfillment and an invoice from the sales order (`transformSalesOrderToItemFulfillment`, `transformSalesOrderToInvoice`).
4. Lists the invoices of the customer (`listInvoices`).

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

The example creates a sales order, fulfills it and bills it, so:

- New sales orders must be approved when they are created. If your account creates them as **Pending Approval**, set the default sales order status to **Pending Fulfillment** at **Setup > Accounting > Accounting Preferences > Order Management**.
- The item must be in stock at the location of the order, or be an item that needs no stock, such as a service item.

If a step fails, the sales order that the example created stays in the account.

## Run the example

```bash
bal run
```
