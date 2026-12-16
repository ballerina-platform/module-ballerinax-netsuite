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

import ballerina/crypto;
import ballerina/http;
import ballerina/lang.array;
import ballerina/time;
import ballerina/uuid;

const JWT_ALGORITHM = "PS256";
const CLIENT_ASSERTION_TYPE = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer";
// Lifetime (in seconds) of the JWT that is exchanged for an access token. NetSuite requires less than an hour.
const int ASSERTION_LIFETIME = 600;
// Get a new access token this many seconds before the current one expires.
const int TOKEN_EXPIRY_SKEW = 60;
// NetSuite access tokens are valid for an hour.
const int DEFAULT_TOKEN_LIFETIME = 3600;

// Fetches OAuth 2.0 access tokens with the client credentials (M2M) flow and reuses each until it is
// about to expire.
isolated class OAuth2TokenProvider {
    private final http:Client tokenClient;
    private final OAuth2ClientCredentialsConfig & readonly config;
    private final string audience;
    private string token = "";
    private int expiresAt = 0;

    // `accountServiceUrl` is the URL of the REST web services of the account, which is the audience that
    // NetSuite expects also when `tokenClient` sends the request through a proxy or gateway.
    isolated function init(http:Client tokenClient, OAuth2ClientCredentialsConfig & readonly config,
            string accountServiceUrl) {
        self.tokenClient = tokenClient;
        self.config = config;
        self.audience = accountServiceUrl + TOKEN_PATH;
    }

    // Returns the cached token, or a new one when there is none yet, it is about to expire, or it is
    // `rejectedToken`.
    isolated function getToken(string? rejectedToken = ()) returns string|Error {
        lock {
            if self.token != "" && self.token != rejectedToken && time:utcNow()[0] < self.expiresAt {
                return self.token;
            }
            int issuedAt = time:utcNow()[0];
            string assertion = check buildClientAssertion(self.config, self.audience, issuedAt);
            string body = string `grant_type=client_credentials`
                + string `&client_assertion_type=${check percentEncode(CLIENT_ASSERTION_TYPE)}`
                + string `&client_assertion=${assertion}`;
            http:Request request = new;
            request.setTextPayload(body, "application/x-www-form-urlencoded");
            http:Response|http:ClientError response = self.tokenClient->post(TOKEN_PATH, request);
            if response is http:ClientError {
                return error Error("Failed to call the NetSuite token endpoint", response);
            }
            if response.statusCode < 200 || response.statusCode >= 300 {
                return toApiError(response);
            }
            json payload = check readJson(response);
            if payload !is map<json> {
                return error Error("The NetSuite token endpoint returned no access token");
            }
            json accessToken = payload["access_token"];
            if accessToken !is string || accessToken == "" {
                return error Error("The NetSuite token endpoint returned no access token");
            }
            json expiresIn = payload["expires_in"];
            int lifetime = DEFAULT_TOKEN_LIFETIME;
            if expiresIn is int {
                lifetime = expiresIn;
            } else if expiresIn is string {
                int|error parsed = int:fromString(expiresIn);
                lifetime = parsed is int ? parsed : DEFAULT_TOKEN_LIFETIME;
            }
            self.token = accessToken;
            // A token with a short lifetime is used for half of it, so that it is not replaced on every request
            self.expiresAt = issuedAt + lifetime - int:min(TOKEN_EXPIRY_SKEW, lifetime / 2);
            return self.token;
        }
    }
}

// Builds the signed JWT that NetSuite exchanges for an access token.
isolated function buildClientAssertion(OAuth2ClientCredentialsConfig config, string audience, int issuedAt)
        returns string|Error {
    map<json> header = {typ: "JWT", alg: JWT_ALGORITHM, kid: config.certificateId};
    Scope[] scopes = config.scopes;
    if scopes.length() == 0 {
        return error Error("At least one OAuth 2.0 scope is required");
    }
    string[] scopeValues = from Scope scope in scopes
        select scope;
    map<json> payload = {
        iss: config.clientId,
        scope: scopeValues,
        aud: audience,
        iat: issuedAt,
        exp: issuedAt + ASSERTION_LIFETIME,
        jti: uuid:createType4AsString()
    };
    string signingInput = base64UrlEncode(header.toJsonString().toBytes()) + "."
        + base64UrlEncode(payload.toJsonString().toBytes());
    crypto:PrivateKey privateKey = check decodePrivateKey(config.privateKey);
    byte[]|crypto:Error signature = crypto:signRsaSsaPss256(signingInput.toBytes(), privateKey);
    if signature is crypto:Error {
        return error Error("Failed to sign the client assertion with the private key", signature);
    }
    return signingInput + "." + base64UrlEncode(signature);
}

isolated function decodePrivateKey(PrivateKeyFile|PrivateKeyContent key) returns crypto:PrivateKey|Error {
    crypto:PrivateKey|crypto:Error privateKey = key is PrivateKeyFile
        ? crypto:decodeRsaPrivateKeyFromKeyFile(key.path, key?.password)
        : crypto:decodeRsaPrivateKeyFromContent(key.content.toBytes(), key?.password);
    if privateKey is crypto:Error {
        return error Error("Failed to read the RSA private key. It must be a PEM key", privateKey);
    }
    return privateKey;
}

// Encodes bytes as base64url without padding (RFC 7515).
isolated function base64UrlEncode(byte[] value) returns string {
    string encoded = array:toBase64(value);
    encoded = re `\+`.replaceAll(encoded, "-");
    encoded = re `/`.replaceAll(encoded, "_");
    return re `=`.replaceAll(encoded, "");
}

// Builds the `Authorization` header of a request for token-based authentication (OAuth 1.0 with HMAC-SHA256).
// `url` is the request URL without the query string, and `queryParams` are the query parameters, not encoded.
isolated function buildTbaAuthorization(TokenBasedAuthConfig config, string realm, string method, string url,
        QueryParam[] queryParams, string nonce, string timestamp) returns string|Error {
    QueryParam[] oauthParams = [
        ["oauth_consumer_key", config.consumerKey],
        ["oauth_nonce", nonce],
        ["oauth_signature_method", "HMAC-SHA256"],
        ["oauth_timestamp", timestamp],
        ["oauth_token", config.tokenId],
        ["oauth_version", "1.0"]
    ];
    // Every parameter is encoded, and then the pairs are sorted by name and by value
    string[][] encodedPairs = [];
    foreach QueryParam [name, value] in [...oauthParams, ...queryParams] {
        encodedPairs.push([check percentEncode(name), check percentEncode(value)]);
    }
    string[][] sortedPairs = from string[] pair in encodedPairs
        order by pair[0], pair[1]
        select pair;
    string[] joinedPairs = from string[] pair in sortedPairs
        select string `${pair[0]}=${pair[1]}`;
    string parameterString = string:'join("&", ...joinedPairs);
    string baseString = string `${method.toUpperAscii()}&${check percentEncode(normalizeUrl(url))}`
        + string `&${check percentEncode(parameterString)}`;
    string signingKey = string `${check percentEncode(config.consumerSecret)}&${check percentEncode(config.tokenSecret)}`;
    byte[]|crypto:Error digest = crypto:hmacSha256(baseString.toBytes(), signingKey.toBytes());
    if digest is crypto:Error {
        return error Error("Failed to sign the request for token-based authentication", digest);
    }
    string signature = array:toBase64(digest);
    return string `OAuth realm="${check percentEncode(realm)}"`
        + string `,oauth_consumer_key="${check percentEncode(config.consumerKey)}"`
        + string `,oauth_token="${check percentEncode(config.tokenId)}"`
        + string `,oauth_signature_method="HMAC-SHA256"`
        + string `,oauth_timestamp="${timestamp}"`
        + string `,oauth_nonce="${check percentEncode(nonce)}"`
        + string `,oauth_version="1.0"`
        + string `,oauth_signature="${check percentEncode(signature)}"`;
}

// Lower-cases the scheme and host of a URL and leaves the path as it is (RFC 5849, section 3.4.1.2).
isolated function normalizeUrl(string url) returns string {
    int? schemeEnd = url.indexOf("://");
    if schemeEnd is () {
        return url;
    }
    int? pathStart = url.indexOf("/", schemeEnd + 3);
    string authority = (pathStart is () ? url : url.substring(0, pathStart)).toLowerAscii();
    // The default port of the scheme is not part of the base string
    if authority.startsWith("https://") && authority.endsWith(":443") {
        authority = authority.substring(0, authority.length() - 4);
    } else if authority.startsWith("http://") && authority.endsWith(":80") {
        authority = authority.substring(0, authority.length() - 3);
    }
    return pathStart is () ? authority : authority + url.substring(pathStart);
}

// Returns a random value that is used once in a signed request.
isolated function createNonce() returns string {
    return re `-`.replaceAll(uuid:createType4AsString(), "");
}
