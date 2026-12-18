# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class ContractEntitlement < Base
          # GET /contracts/{contract_external_id}/entitlements
          def get_all(options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/entitlements',
              query: options,
            )
          end

          # POST /contracts/{contract_external_id}/entitlements
          def create(params, options = {})
            request(
              'POST',
              '/contracts/{contract_external_id}/entitlements',
              params:,
              body_root: 'entitlement',
              query: options,
              result_key: 'contract_entitlement',
            )
          end

          # GET /contracts/{contract_external_id}/entitlements/{code}
          def get(code, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/entitlements/{code}',
              query: options,
              result_key: 'contract_entitlement',
              code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{code}',
              query: options,
              result_key: 'contract_entitlement',
              code:,
            )
          end

          # Sets one privilege value. `params` is `{ value: ... }`.
          # PUT /contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}
          def update_value(params, code, privilege_code, options = {})
            request(
              'PUT',
              '/contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'contract_entitlement',
              code:,
              privilege_code:,
            )
          end

          # PATCH /contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}
          def patch_value(params, code, privilege_code, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'contract_entitlement',
              code:,
              privilege_code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}
          def destroy_value(code, privilege_code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{code}/values/{privilege_code}',
              query: options,
              result_key: 'contract_entitlement',
              code:,
              privilege_code:,
            )
          end

          # @deprecated The API no longer serves this route. Use {#create} and {#update_value}.
          def update(params, options = {})
            warn('[DEPRECATION] `update` is deprecated. The API no longer serves this route.')
            request(
              'PATCH',
              '/contracts/{contract_external_id}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'entitlements',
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
