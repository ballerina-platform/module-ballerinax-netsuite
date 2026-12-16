# Customer management

This example keeps a customer of an external system in sync with NetSuite. It:

1. Creates the customer with the external ID `CRM-1001`, or updates it if it exists (`upsertRecord`).
2. Reads the customer back by its external ID and converts it to the `Customer` record type of the example (`getRecord`).
3. Changes one field of the customer (`updateRecord`).
4. Lists customers with a SuiteQL query that uses a bound parameter (`executeSuiteQL`).

## Prerequisites

Follow the [prerequisites](../README.md#prerequisites) of the examples, and create a `Config.toml` file in this directory:

```toml
accountId = "<Account ID>"
clientId = "<Client ID of the integration record>"
certificateId = "<Certificate ID>"
privateKeyPath = "<Path of the private key PEM file>"
```

The example sets the subsidiary with the internal ID `1` on the customer. Change it in `main.bal` if your account has no such subsidiary, or remove it if your account is not a OneWorld account.

## Run the example

```bash
bal run
```
