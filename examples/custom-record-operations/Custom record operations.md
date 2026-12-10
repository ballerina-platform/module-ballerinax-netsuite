# Custom record operations

This example runs the write operations of the connector on a custom record type, so that you can try them without touching standard records such as customers or orders. It:

1. Creates a record (`createRecord`), updates it (`updateRecord`) and reads it back (`getRecord`).
2. Creates and then updates a record by its external ID (`upsertRecord`).
3. Creates three records in one asynchronous batch job (`createRecords`) and waits for the job (`getAsyncJob`).
4. Lists the records (`listRecords`) and deletes them (`deleteRecord`).

## Prerequisites

1. Follow the [prerequisites](../README.md#prerequisites) of the examples.
2. In NetSuite, go to **Customization** > **Lists, Records, & Fields** > **Record Types** > **New**, and create a custom record type, for example **Connector test record** with the ID `_connector_test`. Set **Access Type** to **Use Permission List**, and on the **Permissions** subtab add the role of your integration with the **Full** level.
3. Create a `Config.toml` file in this directory:

    ```toml
    accountId = "<Account ID>"
    clientId = "<Client ID of the integration record>"
    certificateId = "<Certificate ID>"
    privateKeyPath = "<Path of the private key PEM file>"
    recordType = "customrecord_connector_test"
    ```

> **Note:** The example deletes every record of the given record type at the end. Use a record type that you created for this example.

## Run the example

```bash
bal run
```

While the example runs, the records appear in NetSuite in the list of the custom record type:

<img src="https://raw.githubusercontent.com/ballerina-platform/module-ballerinax-netsuite/master/docs/examples/resources/custom-record-list.png" alt="Records created by the example in the list of the custom record type" style="width: 70%;">
