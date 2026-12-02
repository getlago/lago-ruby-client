# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      OPENAPI_REVISION = 'da58e617cebd16c790cca833e5cf697eaa36a08a'
      BASE_URL = 'https://api.getlago.com/'
      API_PATH = 'api/v2/'

      class Client
        attr_reader :api_key, :api_url, :max_retries, :retry_on_rate_limit, :on_rate_limit_info

        def initialize(api_key: nil, api_url: nil, max_retries: 3, retry_on_rate_limit: true, on_rate_limit_info: nil)
          @api_key = api_key
          @api_url = api_url
          @max_retries = max_retries
          @retry_on_rate_limit = retry_on_rate_limit
          @on_rate_limit_info = on_rate_limit_info
        end

        def base_api_url
          base_url = api_url.nil? ? BASE_URL : api_url
          URI.join(base_url, API_PATH)
        end
      end
    end
  end
end
