# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class ContractWalletTransaction < Base
          # GET /contracts/{contract_external_id}/wallets/{wallet_code}/transactions
          def get_all(options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/transactions',
              query: options,
            )
          end

          # GET /contracts/{contract_external_id}/wallets/{wallet_code}/transactions/{id}
          def get(id, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/wallets/{wallet_code}/transactions/{id}',
              query: options,
              result_key: 'wallet_transaction',
              id:,
            )
          end
        end
      end
    end
  end
end
