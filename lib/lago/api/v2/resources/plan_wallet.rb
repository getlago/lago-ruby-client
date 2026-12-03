# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class PlanWallet < Base
          # GET /plans/{plan_code}/wallets
          def get_all(options = {})
            request(
              'GET',
              '/plans/{plan_code}/wallets',
              query: options,
            )
          end

          # POST /plans/{plan_code}/wallets
          def create(params, options = {})
            request(
              'POST',
              '/plans/{plan_code}/wallets',
              params:,
              body_root: 'plan_wallet',
              query: options,
              result_key: 'plan_wallet',
            )
          end

          # GET /plans/{plan_code}/wallets/{code}
          def get(code, options = {})
            request(
              'GET',
              '/plans/{plan_code}/wallets/{code}',
              query: options,
              result_key: 'plan_wallet',
              code:,
            )
          end

          # PUT /plans/{plan_code}/wallets/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/plans/{plan_code}/wallets/{code}',
              params:,
              body_root: 'plan_wallet',
              query: options,
              result_key: 'plan_wallet',
              code:,
            )
          end

          # PATCH /plans/{plan_code}/wallets/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/plans/{plan_code}/wallets/{code}',
              params:,
              body_root: 'plan_wallet',
              query: options,
              result_key: 'plan_wallet',
              code:,
            )
          end

          # DELETE /plans/{plan_code}/wallets/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/wallets/{code}',
              query: options,
              result_key: 'plan_wallet',
              code:,
            )
          end
        end
      end
    end
  end
end
