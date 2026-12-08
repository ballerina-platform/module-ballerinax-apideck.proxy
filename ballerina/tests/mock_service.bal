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

import ballerina/http;

listener http:Listener ep0 = new (9090);

@http:ServiceConfig {treatNilableAsOptional: true}
service /proxy on ep0 {
    # Proxy a downstream DELETE request
    #
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function delete .() returns anydata {
        return {status_code: 200, status: "OK", data: {id: "9f3c2a10", deleted: true}};
    }

    # Proxy a downstream GET request
    #
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function get .() returns anydata {
        return {status_code: 200, status: "OK", data: {id: "9f3c2a10", name: "Bluth Company", url: "http://thebluthcompany.tumblr.com/"}};
    }

    # Proxy a downstream OPTIONS request
    #
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function options .() returns anydata {
        return {status_code: 200, status: "OK", data: {allow: "GET,POST,PUT,PATCH,DELETE,OPTIONS"}};
    }

    # Proxy a downstream PATCH request
    #
    # + payload - Depending on the verb/method of the request this will contain the request body you want to POST/PATCH/PUT
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function patch .(@http:Payload ProxyRequestBody payload) returns anydata {
        return {status_code: 200, status: "OK", data: {id: "9f3c2a10", name: "Bluth Company", updated: true}};
    }

    # Proxy a downstream POST request
    #
    # + payload - Depending on the verb/method of the request this will contain the request body you want to POST/PATCH/PUT
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function post .(@http:Payload ProxyRequestBody payload) returns anydata {
        return {status_code: 201, status: "Created", data: {id: "9f3c2a10", name: "Bluth Company", url: "http://thebluthcompany.tumblr.com/"}};
    }

    # Proxy a downstream PUT request
    #
    # + payload - Depending on the verb/method of the request this will contain the request body you want to POST/PATCH/PUT
    # + return - returns can be any of following types
    # http:Ok (Response of the downstream service to the proxied request, with its status code, headers and body. The body can be JSON (an object or an array), XML, plain text, CSV, binary content or empty, depending on the downstream service. When `x-apideck-follow-redirects` is `false` and the downstream response would redirect to a presigned URL, the body is a JSON object with `url` and `expires_at` instead)
    # http:Unauthorized (Unauthorized. The Apideck API key or application ID is missing or invalid)
    # http:DefaultStatusCodeResponse (Proxy error. The request could not be forwarded, or the downstream service returned an error, which is indicated by the x-apideck-downstream-error header)
    resource function put .(@http:Payload ProxyRequestBody payload) returns anydata {
        return {status_code: 200, status: "OK", data: {id: "9f3c2a10", name: "Rich Company", updated: true}};
    }
}
