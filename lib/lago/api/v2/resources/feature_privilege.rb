# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class FeaturePrivilege < Base
          # GET /features/{feature_code}/privileges
          def get_all(options = {})
            request(
              'GET',
              '/features/{feature_code}/privileges',
              query: options,
            )
          end

          # POST /features/{feature_code}/privileges
          def create(params, options = {})
            request(
              'POST',
              '/features/{feature_code}/privileges',
              params:,
              body_root: 'privilege',
              query: options,
              result_key: 'privilege',
            )
          end

          # GET /features/{feature_code}/privileges/{code}
          def get(code, options = {})
            request(
              'GET',
              '/features/{feature_code}/privileges/{code}',
              query: options,
              result_key: 'privilege',
              code:,
            )
          end

          # PUT /features/{feature_code}/privileges/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/features/{feature_code}/privileges/{code}',
              params:,
              body_root: 'privilege',
              query: options,
              result_key: 'privilege',
              code:,
            )
          end

          # PATCH /features/{feature_code}/privileges/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/features/{feature_code}/privileges/{code}',
              params:,
              body_root: 'privilege',
              query: options,
              result_key: 'privilege',
              code:,
            )
          end

          # DELETE /features/{feature_code}/privileges/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/features/{feature_code}/privileges/{code}',
              query: options,
              result_key: 'privilege',
              code:,
            )
          end
        end
      end
    end
  end
end
