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

          # GET /contracts/{contract_external_id}/entitlements/{feature_code}
          def get(feature_code, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/entitlements/{feature_code}',
              query: options,
              result_key: 'contract_entitlement',
              feature_code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{feature_code}
          def destroy(feature_code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{feature_code}',
              query: options,
              result_key: 'contract_entitlement',
              feature_code:,
            )
          end

          # PUT /contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}
          def update_value(params, feature_code, privilege_code, options = {})
            request(
              'PUT',
              '/contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'contract_entitlement',
              feature_code:,
              privilege_code:,
            )
          end

          # PATCH /contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}
          def patch_value(params, feature_code, privilege_code, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}',
              params:,
              query: options,
              result_key: 'contract_entitlement',
              feature_code:,
              privilege_code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}
          def destroy_value(feature_code, privilege_code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{feature_code}/values/{privilege_code}',
              query: options,
              result_key: 'contract_entitlement',
              feature_code:,
              privilege_code:,
            )
          end
        end
      end
    end
  end
end
