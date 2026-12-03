# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class PlanEntitlement < Base
          # GET /plans/{plan_code}/entitlements
          def get_all(options = {})
            request(
              'GET',
              '/plans/{plan_code}/entitlements',
              query: options,
            )
          end

          # POST /plans/{plan_code}/entitlements
          def replace(params, options = {})
            request(
              'POST',
              '/plans/{plan_code}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'plan_entitlements',
            )
          end

          # PATCH /plans/{plan_code}/entitlements
          def update(params, options = {})
            request(
              'PATCH',
              '/plans/{plan_code}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'plan_entitlements',
            )
          end

          # GET /plans/{plan_code}/entitlements/{code}
          def get(code, options = {})
            request(
              'GET',
              '/plans/{plan_code}/entitlements/{code}',
              query: options,
              result_key: 'plan_entitlement',
              code:,
            )
          end

          # DELETE /plans/{plan_code}/entitlements/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/entitlements/{code}',
              query: options,
              result_key: 'plan_entitlement',
              code:,
            )
          end

          # DELETE /plans/{plan_code}/entitlements/{code}/privileges/{privilege_code}
          def destroy_privilege(code, privilege_code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/entitlements/{code}/privileges/{privilege_code}',
              query: options,
              result_key: 'plan_entitlement',
              code:,
              privilege_code:,
            )
          end
        end
      end
    end
  end
end
