# API Summary

## What is a REST API?

A REST API lets one program request information from another program over the web.
The program makes a request to a web address, and the service sends back a response,
often as JSON data.

## HTTP status codes

- 200 means the request succeeded and the server returned the requested information.
- 404 means the requested page or resource could not be found.

## jq filter

Filter used:

`{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}`

This creates a smaller JSON object from the GitHub response.
`.name`, `.public_repos`, `.followers`, and `.created_at` select those fields
from the original JSON. The labels before the colons are the names shown in the result.
