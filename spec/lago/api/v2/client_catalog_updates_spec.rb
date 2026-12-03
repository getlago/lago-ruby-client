# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Client do
  let(:client) { described_class.new(api_key: 'test-key', retry_on_rate_limit: false) }

  it 'wraps entitlement replacements once and preserves boolean values' do
    values = { analytics: { seats: 10, sso: false } }
    request = stub_request(:post, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .with(body: { entitlements: values }.to_json)
      .to_return(status: 200, body: { plan_entitlements: [] }.to_json)

    expect(client.plan_entitlements('standard').replace(values)).to eq([])
    expect(request).to have_been_requested.once
  end

  it 'sends contract selectors separately from entitlement values' do
    values = { analytics: { seats: 10 } }
    request = stub_request(:patch, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements')
      .with(query: { contract_code: 'annual' }, body: { entitlements: values }.to_json)
      .to_return(status: 200, body: { entitlements: [] }.to_json)

    expect(client.contract_entitlements('customer-1').update(values, contract_code: 'annual')).to eq([])
    expect(request).to have_been_requested.once
  end

  it 'returns all privileges without requiring pagination metadata' do
    stub_request(:get, 'https://api.getlago.com/api/v2/features/analytics/privileges')
      .to_return(status: 200, body: { privileges: [{ code: 'seats', value_type: 'integer' }] }.to_json)

    privileges = client.feature_privileges('analytics').get_all
    expect(privileges.privileges.first.code).to eq('seats')
    expect(privileges.meta).to be_nil
  end

  it 'preserves wallet selectors, null metadata and spending priority' do
    attributes = { code: 'prepaid', currency: 'USD', priority: 1, metadata: nil, applies_to: { include: [] } }
    request = stub_request(:post, 'https://api.getlago.com/api/v2/contracts/customer-1/wallets')
      .with(query: { contract_code: 'annual' }, body: { contract_wallet: attributes }.to_json)
      .to_return(status: 200, body: { contract_wallet: { code: 'prepaid', balance_cents: 0 } }.to_json)

    wallet = client.contract_wallets('customer-1').create(attributes, contract_code: 'annual')
    expect(wallet.balance_cents).to eq(0)
    expect(request).to have_been_requested.once
  end
end
