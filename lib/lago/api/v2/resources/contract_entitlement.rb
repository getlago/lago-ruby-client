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

          # PATCH /contracts/{contract_external_id}/entitlements
          def update(params, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/entitlements',
              params:,
              body_root: 'entitlements',
              query: options,
              result_key: 'entitlements',
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{code}',
              query: options,
              result_key: 'entitlement',
              code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/entitlements/{code}/privileges/{privilege_code}
          def destroy_privilege(code, privilege_code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/entitlements/{code}/privileges/{privilege_code}',
              query: options,
              result_key: 'entitlement',
              code:,
              privilege_code:,
            )
          end
        end
      end
    end
  end
end
