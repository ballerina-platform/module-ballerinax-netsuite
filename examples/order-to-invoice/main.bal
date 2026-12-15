// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/io;
import ballerina/lang.runtime;
import ballerinax/netsuite;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;
// Internal IDs of the customer and of the item to order
configurable string customerId = ?;
configurable string itemId = ?;

final netsuite:Client netsuiteClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    // Create a sales order with one line
    map<json> salesOrder = {
        entity: {id: customerId},
        memo: "Created by the Ballerina NetSuite connector",
        item: {
            items: [{item: {id: itemId}, quantity: 2}]
        }
    };
    netsuite:RecordLocation created = check netsuiteClient->createRecord("salesOrder", salesOrder);
    io:println(string `Created sales order ${created.id}`);

    // Bill the sales order: NetSuite creates the invoice from it. The order must be approved, and its item
    // must be one that can be invoiced before it is fulfilled (see the prerequisites of the example)
    netsuite:RecordLocation?|netsuite:Error invoice = netsuiteClient->transformRecord("salesOrder", created.id,
        "invoice", {"memo": "Invoice of sales order " + created.id});
    if invoice is netsuite:ApiError && invoice.detail().statusCode >= 400 && invoice.detail().statusCode < 500 {
        // NetSuite refused to bill the order, for example because it is not approved or its item must be
        // fulfilled first. Delete the order that this example created, so that nothing is left behind
        netsuite:Error? deleted = netsuiteClient->deleteRecord("salesOrder", created.id);
        io:println(deleted is netsuite:Error
            ? string `Sales order ${created.id} could not be billed, and is not deleted: ${deleted.message()}`
            : string `Deleted sales order ${created.id}, because it could not be billed`);
        return invoice;
    }
    if invoice is netsuite:Error {
        // The request failed without an answer of NetSuite, or with a server or gateway error, so the invoice
        // may or may not exist
        io:println(string `The result of billing sales order ${created.id} is unknown. Check the order in NetSuite`);
        return invoice;
    }
    io:println(invoice is netsuite:RecordLocation ? string `Created invoice ${invoice.id}` : "Created the invoice");

    // Update customers in one batch. NetSuite runs a batch as an asynchronous job
    netsuite:AsyncJobReference batch = check netsuiteClient->updateRecords("customer", [
        {"id": customerId, "comments": "Ordered through the integration"}
    ]);
    netsuite:AsyncJob job = check netsuiteClient->getAsyncJob(batch.jobId);
    int attempts = 0;
    while !job.completed && attempts < 30 {
        runtime:sleep(2);
        job = check netsuiteClient->getAsyncJob(batch.jobId);
        attempts += 1;
    }
    io:println(string `Batch job ${job.id}: ${job.progress}`);

    // Each record of the batch is a task of the job
    netsuite:AsyncJobTaskCollection tasks = check netsuiteClient->listAsyncJobTasks(batch.jobId);
    string[] failedTasks = [];
    foreach netsuite:AsyncJobTask item in tasks.items {
        netsuite:AsyncJobTask task = check netsuiteClient->getAsyncJobTask(batch.jobId, item.id);
        io:println(string `Task ${task.id}: ${task.progress}`);
        if task.progress != "succeeded" {
            failedTasks.push(task.id);
        }
    }
    if !job.completed {
        return error(string `Batch job ${job.id} did not complete in time`);
    }
    if failedTasks.length() > 0 {
        return error(string `Tasks of batch job ${job.id} did not succeed: ${string:'join(", ", ...failedTasks)}`);
    }
}
