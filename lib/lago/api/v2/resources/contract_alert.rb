# frozen_string_literal: true

require 'lago/api/v2/resources/base'

module Lago
  module Api
    module V2
      module Resources
        class ContractAlert < Base
          # GET /contracts/{contract_external_id}/alerts
          def get_all(options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/alerts',
              query: options,
            )
          end

          # POST /contracts/{contract_external_id}/alerts
          def create(params, options = {})
            request(
              'POST',
              '/contracts/{contract_external_id}/alerts',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
            )
          end

          # GET /contracts/{contract_external_id}/alerts/{code}
          def get(code, options = {})
            request(
              'GET',
              '/contracts/{contract_external_id}/alerts/{code}',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PUT /contracts/{contract_external_id}/alerts/{code}
          def update(params, code, options = {})
            request(
              'PUT',
              '/contracts/{contract_external_id}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # PATCH /contracts/{contract_external_id}/alerts/{code}
          def patch(params, code, options = {})
            request(
              'PATCH',
              '/contracts/{contract_external_id}/alerts/{code}',
              params:,
              body_root: 'alert',
              query: options,
              result_key: 'alert',
              code:,
            )
          end

          # DELETE /contracts/{contract_external_id}/alerts/{code}
          def destroy(code, options = {})
            request(
              'DELETE',
              '/contracts/{contract_external_id}/alerts/{code}',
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
