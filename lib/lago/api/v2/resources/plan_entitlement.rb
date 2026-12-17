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

          # Sets one privilege value. `params` is `{ value: ... }`.
          # PUT /plans/{plan_code}/entitlements/{code}/values/{privilege_code}
          def update_value(params, code, privilege_code, options = {})
            request(
              'PUT',
              '/plans/{plan_code}/entitlements/{code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'plan_entitlement',
              code:,
              privilege_code:,
            )
          end

          # PATCH /plans/{plan_code}/entitlements/{code}/values/{privilege_code}
          def patch_value(params, code, privilege_code, options = {})
            request(
              'PATCH',
              '/plans/{plan_code}/entitlements/{code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'plan_entitlement',
              code:,
              privilege_code:,
            )
          end

          # DELETE /plans/{plan_code}/entitlements/{code}/values/{privilege_code}
          def destroy_value(code, privilege_code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/entitlements/{code}/values/{privilege_code}',
              query: options,
              result_key: 'plan_entitlement',
              code:,
              privilege_code:,
            )
          end

          # @deprecated The API no longer serves this route. Use {#create} and {#update_value}.
          def replace(params, options = {})
            warn('[DEPRECATION] `replace` is deprecated. The API no longer serves this route.')
            request(
              'POST',
              '/plans/{plan_code}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'plan_entitlements',
            )
          end

          # @deprecated The API no longer serves this route. Use {#create} and {#update_value}.
          def update(params, options = {})
            warn('[DEPRECATION] `update` is deprecated. The API no longer serves this route.')
            request(
              'PATCH',
              '/plans/{plan_code}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'plan_entitlements',
            )
          end

          # @deprecated The API no longer serves this route. Use {#destroy_value}.
          def destroy_privilege(code, privilege_code, options = {})
            warn('[DEPRECATION] `destroy_privilege` is deprecated. Use `destroy_value` instead.')
            destroy_value(code, privilege_code, options)
          end
        end
      end
    end
  end
end
