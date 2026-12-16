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
// Script ID of a custom record type, for example customrecord_connector_test
configurable string recordType = ?;

final netsuite:Client netsuiteClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    // Create a record. NetSuite returns the ID of the new record
    netsuite:RecordLocation created = check netsuiteClient->createRecord(recordType,
        {"name": "connector-test-1", "externalId": "connector-test-ext-1"});
    io:println("Created record ", created.id);

    // Update one field, and read the record back
    check netsuiteClient->updateRecord(recordType, created.id, {"name": "connector-test-1-updated"});
    map<json> updated = check netsuiteClient->getRecord(recordType, created.id, fields = ["id", "name"]);
    io:println("Name after the update: ", updated["name"]);

    // Create or update a record by its external ID
    _ = check netsuiteClient->upsertRecord(recordType, "connector-test-ext-2", {"name": "connector-test-2"});
    _ = check netsuiteClient->upsertRecord(recordType, "connector-test-ext-2", {"name": "connector-test-2-upserted"});
    map<json> upserted = check netsuiteClient->getRecord(recordType, "eid:connector-test-ext-2",
        fields = ["id", "name"]);
    io:println("Name after the upsert: ", upserted["name"]);

    // Create three records in one asynchronous batch job, and wait for it
    netsuite:AsyncJobReference job = check netsuiteClient->createRecords(recordType, [
        {"name": "connector-test-b1", "externalId": "connector-test-ext-b1"},
        {"name": "connector-test-b2", "externalId": "connector-test-ext-b2"},
        {"name": "connector-test-b3", "externalId": "connector-test-ext-b3"}
    ]);
    check waitForJob(job.jobId);
    netsuite:RecordCollection all = check netsuiteClient->listRecords(recordType);
    io:println("Records of the type after the batch job: ", all.items.length());

    // Delete only the records that this example created, by their external IDs. Other records of the
    // type are left as they are
    foreach string externalId in ["connector-test-ext-1", "connector-test-ext-2", "connector-test-ext-b1",
        "connector-test-ext-b2", "connector-test-ext-b3"] {
        check netsuiteClient->deleteRecord(recordType, string `eid:${externalId}`);
    }
    io:println("Deleted the records of this example");
}

function waitForJob(string jobId) returns error? {
    foreach int attempt in 0 ..< 30 {
        netsuite:AsyncJob job = check netsuiteClient->getAsyncJob(jobId);
        if job.completed {
            return;
        }
        runtime:sleep(2);
    }
    return error("The job did not complete in 60 seconds");
}
