# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class ContractWallet < Base
          # GET /contracts/{contract_external_id}/wallets
          def get_all(options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets',
              query: options,
            )
          end

          # POST /contracts/{contract_external_id}/wallets
          def create(params, options = {})
            request(
              'POST',
              '/contracts/{contract_external_id}/wallets',
              params:,
              body_root: 'contract_wallet',
              query: options,
              result_key: 'contract_wallet',
            )
          end

          # GET /contracts/{contract_external_id}/wallets/{code}
          def get(code, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets/{code}',
              query: options,
              result_key: 'contract_wallet',
              code:,
            )
          end

          # PUT /contracts/{contract_external_id}/wallets/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/contracts/{contract_external_id}/wallets/{code}',
              params:,
              body_root: 'contract_wallet',
              query: options,
              result_key: 'contract_wallet',
              code:,
            )
          end

          # PATCH /contracts/{contract_external_id}/wallets/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/wallets/{code}',
              params:,
              body_root: 'contract_wallet',
              query: options,
              result_key: 'contract_wallet',
              code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/wallets/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/wallets/{code}',
              query: options,
              result_key: 'contract_wallet',
              code:,
            )
          end
        end
      end
    end
  end
end
