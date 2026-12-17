# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Client do
  let(:client) { described_class.new(api_key: 'test-key', retry_on_rate_limit: false) }

  it 'pages the plan entitlements with the cursor parameters and returns the meta' do
    request = stub_request(:get, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .with(query: { limit: '2', after: 'cursor-1', include_total_count: 'true' })
      .to_return(
        status: 200,
        body: {
          plan_entitlements: [{ lago_id: 'ent-1', feature_code: 'seats', values: [] }],
          meta: { next_cursor: 'cursor-2', prev_cursor: nil, total_count: 3 },
        }.to_json,
      )

    page = client.plan_entitlements('standard').get_all(limit: 2, after: 'cursor-1', include_total_count: true)

    expect(page.plan_entitlements.map(&:feature_code)).to eq(['seats'])
    expect(page.meta.to_h).to eq(next_cursor: 'cursor-2', prev_cursor: nil, total_count: 3)
    expect(request).to have_been_requested.once
  end

  it 'reads the contract entitlements from the contract_entitlements key with the before cursor' do
    request = stub_request(:get, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements')
      .with(query: { contract_code: 'annual', before: 'cursor-2' })
      .to_return(
        status: 200,
        body: {
          contract_entitlements: [{ lago_contract_id: 'c-1', feature_code: 'seats', source: 'plan', values: [] }],
          meta: { next_cursor: nil, prev_cursor: nil },
        }.to_json,
      )

    page = client.contract_entitlements('customer-1').get_all(contract_code: 'annual', before: 'cursor-2')

    expect(page.contract_entitlements.first.source).to eq('plan')
    expect(page.meta.next_cursor).to be_nil
    expect(request).to have_been_requested.once
  end

  it 'raises the API error when a pagination parameter is invalid' do
    stub_request(:get, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .with(query: { page: '2' })
      .to_return(
        status: 400,
        body: {
          code: 'invalid_pagination_parameter',
          details: [{ code: 'not_cursor_paginated', field: 'page', meta: {} }],
        }.to_json,
      )

    expect { client.plan_entitlements('standard').get_all(page: 2) }
      .to raise_error(Lago::Api::V2::HttpError) { |error|
        expect([error.error_code, error.code]).to eq([400, 'invalid_pagination_parameter'])
      }
  end

  it 'grants one feature to a plan with its values' do
    values = [{ privilege_code: 'max', value: 10 }, { privilege_code: 'sso', value: false }]
    request = stub_request(:post, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .with(body: { entitlement: { feature_code: 'seats', values: } }.to_json)
      .to_return(status: 200, body: { plan_entitlement: { feature_code: 'seats' } }.to_json)

    expect(client.plan_entitlements('standard').create(feature_code: 'seats', values:).feature_code).to eq('seats')
    expect(request).to have_been_requested.once
  end

  it 'sends a null contract value to remove the plan value' do
    request = stub_request(:put, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements/seats/values/max')
      .with(query: { contract_code: 'annual' }, body: { value: nil }.to_json)
      .to_return(status: 200, body: { contract_entitlement: { feature_code: 'seats' } }.to_json)

    entitlement = client.contract_entitlements('customer-1').update_value(
      { value: nil },
      'seats',
      'max',
      contract_code: 'annual',
    )

    expect(entitlement.feature_code).to eq('seats')
    expect(request).to have_been_requested.once
  end

  it 'raises the not found error of an unknown contract feature' do
    stub_request(:get, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements/unknown')
      .to_return(
        status: 404,
        body: {
          code: 'resource_not_found',
          details: [{ code: 'not_found', field: 'base', meta: { resource: 'feature' } }],
        }.to_json,
      )

    expect { client.contract_entitlements('customer-1').get('unknown') }
      .to raise_error(Lago::Api::V2::HttpError) { |error|
        expect([error.error_code, error.code]).to eq([404, 'resource_not_found'])
      }
  end

  it 'deprecates destroy_privilege in favor of destroy_value' do
    request = stub_request(:delete, 'https://api.getlago.com/api/v2/plans/standard/entitlements/seats/values/max')
      .to_return(status: 200, body: { plan_entitlement: { feature_code: 'seats' } }.to_json)

    expect { client.plan_entitlements('standard').destroy_privilege('seats', 'max') }
      .to output(/`destroy_privilege` is deprecated/).to_stderr
    expect(request).to have_been_requested.once
  end

  it 'warns that the whole-map entitlement writes are deprecated' do
    stub_request(:post, 'https://api.getlago.com/api/v2/plans/standard/entitlements')
      .to_return(status: 200, body: { plan_entitlements: [] }.to_json)
    stub_request(:patch, 'https://api.getlago.com/api/v2/contracts/customer-1/entitlements')
      .to_return(status: 200, body: { entitlements: [] }.to_json)

    expect { client.plan_entitlements('standard').replace({}) }.to output(/`replace` is deprecated/).to_stderr
    expect { client.contract_entitlements('customer-1').update({}) }.to output(/`update` is deprecated/).to_stderr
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
