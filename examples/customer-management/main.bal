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
import ballerinax/netsuite;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;

// The fields of a customer that this example uses. The other fields that NetSuite returns are ignored
type Customer record {
    string id?;
    string companyName?;
    string email?;
    string phone?;
    record {string id?; string refName?;} subsidiary?;
};

final netsuite:Client netsuiteClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    // Create the customer with the external ID CRM-1001, or update it if it exists
    Customer customer = {
        companyName: "Glenrock General Hospital",
        email: "alan.smith@example.com",
        phone: "555-0100",
        subsidiary: {id: "1"}
    };
    _ = check netsuiteClient->upsertRecord("customer", "CRM-1001", customer);

    // Read the customer back by its external ID, and convert it to the record type of this example
    map<json> result = check netsuiteClient->getRecord("customer", "eid:CRM-1001");
    Customer saved = check result.cloneWithType();
    io:println(string `Customer ${saved?.id ?: ""}: ${saved?.companyName ?: ""} (${saved?.email ?: ""})`);

    // Change one field
    check netsuiteClient->updateRecord("customer", "eid:CRM-1001", {"phone": "555-0199"});

    // Query customers with SuiteQL. The stream fetches the next page when it needs it
    stream<map<json>, netsuite:Error?> rows = check netsuiteClient->executeSuiteQL(
        "SELECT id, companyname, email FROM customer WHERE email LIKE '%@example.com' ORDER BY id", 100);
    check from map<json> row in rows
        do {
            io:println(row);
        };
}
