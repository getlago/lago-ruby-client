# frozen_string_literal: true

require 'lago/api/v2/http_error'

module Lago
  module Api
    module V2
      class ResponseDecodeError < HttpError
        attr_reader :headers

        def initialize(code, body, uri, headers:)
          super(code, body, uri)
          @headers = headers
        end
      end
    end
  end
end
