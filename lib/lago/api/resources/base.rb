# frozen_string_literal: true

module Lago
  module Api
    module Resources
      class Base
        attr_reader :client

        def initialize(client)
          @client = client
        end

        def api_resource
          raise NotImplementedError
        end

        def root_name
          raise NotImplementedError
        end

        def whitelist_params(_params)
          raise NotImplementedError
        end

        def create(params)
          payload = whitelist_params(params)
          response = connection.post(payload)[root_name]

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def update(params, identifier = nil)
          payload = whitelist_params(params)
          response = connection.put(identifier: identifier, body: payload)[root_name]

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def get(identifier)
          response = connection.get(identifier: identifier)[root_name]

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def destroy(identifier, options: nil)
          response = connection.destroy(identifier: identifier, options: options)[root_name]

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def get_all(options = {})
          response = connection.get_all(options)

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        private

        # Absolute request path for an endpoint that is not under `api_resource`.
        # Built from the client's base URL so a path prefix in `api_url` (for
        # example a reverse proxy mounted at /lago/) is kept.
        def api_path(relative_path)
          URI.join(client.base_api_url, relative_path).path
        end

        def connection
          uri = URI.join(client.base_api_url, api_resource)

          Lago::Api::Connection.new(
            client.api_key,
            uri,
            max_retries: client.max_retries,
            retry_on_rate_limit: client.retry_on_rate_limit,
            on_rate_limit_info: client.on_rate_limit_info,
          )
        end
      end
    end
  end
end
