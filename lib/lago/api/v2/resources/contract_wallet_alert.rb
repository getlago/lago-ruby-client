# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class ContractWalletAlert < Base
          # GET /contracts/{contract_external_id}/wallets/{wallet_code}/alerts
          def get_all(options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts',
              query: options,
            )
          end

          # POST /contracts/{contract_external_id}/wallets/{wallet_code}/alerts
          def create(params, options = {})
            request(
              'POST',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
            )
          end

          # GET /contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}
          def get(code, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PUT /contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PATCH /contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/alerts/{code}',
              query: options,
              result_key: 'alert',
              code:,
            )
          end
        end
      end
    end
  end
end
