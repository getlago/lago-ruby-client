# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class Feature < Base
          # GET /features
          def get_all(options = {})
            request(
              'GET',
              '/features',
              query: options,
            )
          end

          # POST /features
          def create(params, options = {})
            request(
              'POST',
              '/features',
              params:,
              body_root: 'feature',
              query: options,
              result_key: 'feature',
            )
          end

          # GET /features/{code}
          def get(code, options = {})
            request(
              'GET',
              '/features/{code}',
              query: options,
              result_key: 'feature',
              code:,
            )
          end

          # PUT /features/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/features/{code}',
              params:,
              body_root: 'feature',
              query: options,
              result_key: 'feature',
              code:,
            )
          end

          # PATCH /features/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/features/{code}',
              params:,
              body_root: 'feature',
              query: options,
              result_key: 'feature',
              code:,
            )
          end

          # DELETE /features/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/features/{code}',
              query: options,
              result_key: 'feature',
              code:,
            )
          end
        end
      end
    end
  end
end
