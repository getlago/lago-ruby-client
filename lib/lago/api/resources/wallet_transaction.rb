# frozen_string_literal: true

require 'lago/api/resources/base'

module Lago
  module Api
    module Resources
      class WalletTransaction < Base
        def api_resource
          'wallet_transactions'
        end

        def root_name
          'wallet_transactions'
        end

        def get_all(wallet_id, options = {})
          path = api_path("wallets/#{wallet_id}/wallet_transactions")
          response = connection.get_all(options, path)

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def payment_url(wallet_transaction_id)
          path = api_path("wallet_transactions/#{wallet_transaction_id}/payment_url")
          response = connection.post({}, path)['wallet_transaction_payment_details']

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def consumptions(wallet_transaction_id, options = {})
          path = api_path("wallet_transactions/#{wallet_transaction_id}/consumptions")
          response = connection.get_all(options, path)

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def fundings(wallet_transaction_id, options = {})
          path = api_path("wallet_transactions/#{wallet_transaction_id}/fundings")
          response = connection.get_all(options, path)

          JSON.parse(response.to_json, object_class: OpenStruct)
        end

        def whitelist_params(params)
          result = params.compact.slice(
            :wallet_id,
            :name,
            :paid_credits,
            :granted_credits,
            :voided_credits,
            :voided_transaction_id,
            :priority,
            :invoice_requires_successful_payment,
            :ignore_paid_top_up_limits,
            :purchase_order_number,
            :metadata,
          )

          payment_method_params = whitelist_payment_method_params(params[:payment_method])
          result[:payment_method] = payment_method_params if payment_method_params

          invoice_custom_section = whitelist_invoice_custom_section_params(params[:invoice_custom_section])
          result[:invoice_custom_section] = invoice_custom_section if invoice_custom_section

          { 'wallet_transaction' => result }
        end

        private

        def whitelist_payment_method_params(payment_method_param)
          payment_method_param&.slice(:payment_method_type, :payment_method_id)
        end

        def whitelist_invoice_custom_section_params(invoice_custom_section_param)
          invoice_custom_section_param&.slice(:skip_invoice_custom_sections, :invoice_custom_section_codes)
        end
      end
    end
  end
end
