# API v2 (beta)

API v2 is in beta.

## Configure the client

```ruby
require 'lago-ruby-client'

client = Lago::Api::V2::Client.new(api_key: ENV.fetch('LAGO_API_KEY'))

# EU cluster. api_url is the server base URL, without /api/v2.
eu_client = Lago::Api::V2::Client.new(
  api_key: ENV.fetch('LAGO_API_KEY'),
  api_url: 'https://api.eu.getlago.com/',
)

# Self-hosted instance.
local_client = Lago::Api::V2::Client.new(
  api_key: ENV.fetch('LAGO_API_KEY'),
  api_url: 'http://localhost:3000/',
)
```

The existing `Lago::Api::Client` continues to use API v1. V1 and v2 clients can be used in the same application.
The v2 client uses its configured API server for event ingestion.

## Errors and rate limits

V2 HTTP errors inherit from `Lago::Api::HttpError`; v2 rate-limit errors inherit from `Lago::Api::RateLimitError`.
Both expose the original response body and URI. `error_code` retains its existing meaning as the HTTP status.
Use `http_status` for the HTTP status and `code` for the v2 error code, such as `validation_errors`.
`details` returns an array of hashes with `code`, `field`, and `meta`.

The client retries HTTP 429 responses up to three times by default. Configure this with `max_retries:`
or disable retries with `retry_on_rate_limit: false`. The existing `on_rate_limit_info:` callback is supported.
