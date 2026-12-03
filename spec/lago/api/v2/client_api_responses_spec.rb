# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Client do
  let(:client) { described_class.new(api_key: 'test-key', retry_on_rate_limit: false) }

  {
    'contract' => [:post, '/contracts', 'contract'],
    'current_usage' => [:get, '/contracts/contract-123/current_usage', 'current_usage'],
    'webhook_endpoints' => [:get, '/webhook_endpoints', nil],
    'credit_purchase_invoice' => [:get, '/invoices/invoice-1', 'invoice'],
  }.each do |name, (method, path, root)|
    it "reads the independent #{name} response fixture" do
      body = JSON.parse(File.read(File.join(__dir__, '../../../fixtures/api/v2/responses', "#{name}.json")))
      stub_request(method, "https://api.getlago.com/api/v2#{path}")
        .to_return(status: 200, body: body.to_json)
      result = case name
               when 'contract'
                 client.contracts.create(
                   external_id: 'contract-123',
                   external_customer_id: 'customer-123',
                   code: 'annual',
                 )
               when 'current_usage'
                 client.contracts.current_usage('contract-123')
               when 'webhook_endpoints'
                 client.webhook_endpoints.get_all
               when 'credit_purchase_invoice'
                 client.invoices.get('invoice-1')
      end
      expected = JSON.parse((root ? body.fetch(root) : body).to_json, object_class: OpenStruct)
      expect(result).to eq(expected)
    end
  end
end
