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
import ballerinax/netsuite.sales;

configurable string accountId = ?;
configurable string clientId = ?;
configurable string certificateId = ?;
configurable string privateKeyPath = ?;
// Internal IDs of the customer and of the item to order
configurable string customerId = ?;
configurable string itemId = ?;

final sales:Client salesClient = check new ({
    accountId,
    auth: {
        clientId,
        certificateId,
        privateKey: {path: privateKeyPath}
    }
});

public function main() returns error? {
    // Read the customer as a typed record
    netsuite:Customer customer = check salesClient->getCustomer(customerId);
    io:println(string `Customer ${customer?.id ?: ""}: ${customer?.companyName ?: ""}`);

    // Create a sales order with one line
    netsuite:RecordLocation created = check salesClient->createSalesOrder({
        entity: {id: customerId},
        memo: "Created by the Ballerina NetSuite connector",
        item: {
            items: [{item: {id: itemId}, quantity: 2}]
        }
    });
    netsuite:SalesOrder salesOrder = check salesClient->getSalesOrder(created.id);
    io:println(string `Created sales order ${created.id}, total ${salesOrder?.total ?: 0d}`);

    // Fulfill the order, and then bill it
    netsuite:RecordLocation? fulfillment = check salesClient->transformSalesOrderToItemFulfillment(created.id);
    io:println(fulfillment is netsuite:RecordLocation
            ? string `Created item fulfillment ${fulfillment.id}` : "Created the item fulfillment");
    netsuite:RecordLocation? invoice = check salesClient->transformSalesOrderToInvoice(created.id,
        {memo: "Invoice of sales order " + created.id});
    io:println(invoice is netsuite:RecordLocation ? string `Created invoice ${invoice.id}` : "Created the invoice");

    // List the open invoices of the customer
    netsuite:RecordCollection invoices = check salesClient->listInvoices(q = string `entity EQUAL ${customerId}`,
        'limit = 10);
    io:println(string `The customer has ${invoices?.totalResults ?: 0} invoices`);
}
