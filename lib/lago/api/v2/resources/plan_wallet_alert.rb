# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class PlanWalletAlert < Base
          # GET /plans/{plan_code}/wallets/{wallet_code}/alerts
          def get_all(options = {})
            request(
              'GET',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts',
              query: options,
            )
          end

          # POST /plans/{plan_code}/wallets/{wallet_code}/alerts
          def create(params, options = {})
            request(
              'POST',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
            )
          end

          # GET /plans/{plan_code}/wallets/{wallet_code}/alerts/{code}
          def get(code, options = {})
            request(
              'GET',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts/{code}',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PUT /plans/{plan_code}/wallets/{wallet_code}/alerts/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PATCH /plans/{plan_code}/wallets/{wallet_code}/alerts/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # DELETE /plans/{plan_code}/wallets/{wallet_code}/alerts/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/plans/{plan_code}/wallets/{wallet_code}/alerts/{code}',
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
