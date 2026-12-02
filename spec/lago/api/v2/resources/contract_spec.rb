# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Resources::Contract do
  let(:client) { Lago::Api::V2::Client.new(api_key: 'test-key') }

  it 'sends draft attributes when creating a contract' do
    params = {
      external_id: 'contract-1',
      code: 'initial',
      external_customer_id: 'customer-1',
      status: 'draft',
      started_at: '2027-01-01T00:00:00Z',
    }
    request = stub_request(:post, 'https://api.getlago.com/api/v2/contracts')
      .with(body: { contract: params }.to_json)
      .to_return(status: 200, body: { contract: params }.to_json)

    contract = client.contracts.create(params)

    expect(contract.status).to eq('draft')
    expect(contract.code).to eq('initial')
    expect(request).to have_been_requested.once
  end

  [nil, 'initial'].each do |code|
    it "preserves the returned contract code #{code.inspect}" do
      request = stub_request(:get, 'https://api.getlago.com/api/v2/contracts/contract-1')
        .to_return(status: 200, body: { contract: { external_id: 'contract-1', code: } }.to_json)

      expect(client.contracts.get('contract-1').to_h).to include(code:)
      expect(request).to have_been_requested.once
    end
  end

  it 'publishes a contract without a request body or query options' do
    request = stub_request(:post, 'https://api.getlago.com/api/v2/contracts/contract-1/publish')
      .with(body: '')
      .to_return(status: 200, body: { contract: { external_id: 'contract-1', status: 'pending' } }.to_json)

    expect(client.contracts.publish('contract-1').status).to eq('pending')
    expect(request).to have_been_requested.once
  end

  it 'encodes the contract identifier and sends the contract code and expansions as query parameters' do
    request = stub_request(:post, 'https://api.getlago.com/api/v2/contracts/acme%2Fus/publish')
      .with(body: '', query: { 'contract_code' => 'default + annual', 'expands' => ['applied_rate_cards'] })
      .to_return(
        status: 200,
        body: {
          contract: {
            external_id: 'acme/us',
            status: 'pending',
            applied_rate_cards: [{ product_code: 'storage', product_filter_code: nil }],
          },
        }.to_json,
      )

    contract = client.contracts.publish('acme/us', contract_code: 'default + annual', expands: ['applied_rate_cards'])

    expect(contract.status).to eq('pending')
    expect(contract.applied_rate_cards.first.product_code).to eq('storage')
    expect(contract.applied_rate_cards.first.to_h).to include(product_filter_code: nil)
    expect(request).to have_been_requested.once
  end
end
