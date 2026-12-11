# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Client do
  let(:client) { described_class.new(api_key: 'test-key', retry_on_rate_limit: false) }

  it 'grants a feature with its privilege values and preserves boolean values' do
    entitlement = { feature_code: 'analytics', values: [{ privilege_code: 'sso', value: false }] }
    request = stub_request(:post, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .with(body: { entitlement: }.to_json)
      .to_return(status: 200, body: { plan_entitlement: { code: 'analytics' } }.to_json)

    expect(client.plan_entitlements('standard').create(entitlement).code).to eq('analytics')
    expect(request).to have_been_requested.once
  end

  it 'sends contract selectors separately from a privilege value' do
    request = stub_request(:put, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements/analytics/values/seats')
      .with(query: { contract_code: 'annual' }, body: { value: 20 }.to_json)
      .to_return(status: 200, body: { contract_entitlement: { code: 'analytics' } }.to_json)

    result = client.contract_entitlements('customer-1')
      .update_value({ value: 20 }, 'analytics', 'seats', contract_code: 'annual')

    expect(result.code).to eq('analytics')
    expect(request).to have_been_requested.once
  end

  it 'sends a null contract value to remove the plan value' do
    request = stub_request(:patch, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements/analytics/values/seats')
      .with(body: '{"value":null}')
      .to_return(status: 200, body: { contract_entitlement: { code: 'analytics' } }.to_json)

    client.contract_entitlements('customer-1').patch_value({ value: nil }, 'analytics', 'seats')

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
