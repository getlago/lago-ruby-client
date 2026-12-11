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
          def create(params, options = {})
            request(
              'POST',
              '/plans/{plan_code}/entitlements',
              params:,
              body_root: 'entitlement',
              query: options,
              result_key: 'plan_entitlement',
            )
          end

          # GET /plans/{plan_code}/entitlements/{feature_code}
          def get(feature_code, options = {})
            request(
              'GET',
              '/plans/{plan_code}/entitlements/{feature_code}',
              query: options,
              result_key: 'plan_entitlement',
              feature_code:,
            )
          end

          # DELETE /plans/{plan_code}/entitlements/{feature_code}
          def destroy(feature_code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/entitlements/{feature_code}',
              query: options,
              result_key: 'plan_entitlement',
              feature_code:,
            )
          end

          # PUT /plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}
          def update_value(params, feature_code, privilege_code, options = {})
            request(
              'PUT',
              '/plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'plan_entitlement',
              feature_code:,
              privilege_code:,
            )
          end

          # PATCH /plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}
          def patch_value(params, feature_code, privilege_code, options = {})
            request(
              'PATCH',
              '/plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'plan_entitlement',
              feature_code:,
              privilege_code:,
            )
          end

          # DELETE /plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}
          def destroy_value(feature_code, privilege_code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/entitlements/{feature_code}/values/{privilege_code}',
              query: options,
              result_key: 'plan_entitlement',
              feature_code:,
              privilege_code:,
            )
          end
        end
      end
    end
  end
end
