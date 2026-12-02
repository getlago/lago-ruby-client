# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Resources::WebhookEndpoint do
  let(:client) { Lago::Api::V2::Client.new(api_key: 'test-key') }
  let(:params) { { webhook_url: 'https://example.com/webhooks/lago', signature_algo: 'standard_webhooks' } }
  let(:endpoint) do
    params.merge(lago_id: 'endpoint-1', signing_keys: [{ lago_id: 'key-1', secret_key: 'whsec_test' }])
  end

  [
    [:create, :post, '/webhook_endpoints'],
    [:update, :put, '/webhook_endpoints/endpoint-1'],
    [:patch, :patch, '/webhook_endpoints/endpoint-1'],
  ].each do |action, method, path|
    it "returns expanded signing keys when calling #{action}" do
      request = stub_request(method, "https://api.getlago.com/api/v2#{path}")
        .with(body: { webhook_endpoint: params }.to_json, query: { 'expands' => ['signing_keys'] })
        .to_return(status: 200, body: { webhook_endpoint: endpoint }.to_json)
      arguments = [params]
      arguments << 'endpoint-1' unless action == :create

      result = client.webhook_endpoints.public_send(action, *arguments, expands: ['signing_keys'])

      expect(result.signature_algo).to eq('standard_webhooks')
      expect(result.signing_keys.first.secret_key).to eq('whsec_test')
      expect(request).to have_been_requested.once
    end

    it "preserves the #{action} signature without query options" do
      request = stub_request(method, "https://api.getlago.com/api/v2#{path}")
        .with(body: { webhook_endpoint: params }.to_json, query: {})
        .to_return(status: 200, body: { webhook_endpoint: params.merge(lago_id: 'endpoint-1') }.to_json)
      arguments = [params]
      arguments << 'endpoint-1' unless action == :create

      result = client.webhook_endpoints.public_send(action, *arguments)

      expect(result.lago_id).to eq('endpoint-1')
      expect(result.to_h).not_to have_key(:signing_keys)
      expect(request).to have_been_requested.once
    end
  end
end
