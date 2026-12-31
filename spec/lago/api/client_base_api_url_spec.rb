# frozen_string_literal: true

require 'spec_helper'

# With an api_url path prefix, endpoints that are not under the resource's own collection path (invoice
# actions, metadata, webhook key...) must be sent below the configured
# `api_url`, such as a reverse proxy mounted at /lago/.
RSpec.describe Lago::Api::Client, '#base_api_url' do
  let(:client) { described_class.new(api_key: 'key', api_url: 'https://lago.example.com/lago/') }
  let(:prefix) { 'https://lago.example.com/lago/api/v1' }

  it 'keeps the prefix for invoice actions' do
    stub = stub_request(:put, "#{prefix}/invoices/inv_1/finalize")
      .to_return(body: { invoice: { lago_id: 'inv_1' } }.to_json, status: 200)

    client.invoices.finalize('inv_1')

    expect(stub).to have_been_requested
  end

  it 'keeps the prefix for credit note actions' do
    stub = stub_request(:post, "#{prefix}/credit_notes/cn_1/download")
      .to_return(body: { credit_note: { lago_id: 'cn_1' } }.to_json, status: 200)

    client.credit_notes.download('cn_1')

    expect(stub).to have_been_requested
  end

  it 'keeps the prefix for wallet metadata' do
    stub = stub_request(:delete, "#{prefix}/wallets/w_1/metadata")
      .to_return(body: { metadata: {} }.to_json, status: 200)

    client.wallets.delete_all_metadata('w_1')

    expect(stub).to have_been_requested
  end

  it 'keeps the prefix when fetching the webhook public key' do
    key = OpenSSL::PKey::RSA.new(2048).public_key
    stub = stub_request(:get, "#{prefix}/webhooks/json_public_key")
      .to_return(body: { webhook: { public_key: Base64.encode64(key.to_s) } }.to_json, status: 200)

    client.webhooks.public_key

    expect(stub).to have_been_requested
  end

  it 'keeps the prefix for nested customer resources' do
    stub = stub_request(:put, "#{prefix}/customers/cus_1/payment_methods/pm_1/set_as_default")
      .to_return(body: { payment_method: { lago_id: 'pm_1' } }.to_json, status: 200)

    client.customer_payment_methods('cus_1').set_as_default('pm_1')

    expect(stub).to have_been_requested
  end
end
