# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Resources::Base do
  let(:client) { Lago::Api::V2::Client.new(api_key: 'test-key') }
  let(:resource_class) do
    Class.new(described_class) do
      def perform(method, path, **options)
        request(method, path, **options)
      end
    end
  end
  let(:resource) { resource_class.new(client) }

  it 'encodes customer identifiers as a single path segment' do
    request = stub_request(:get, 'https://api.getlago.com/api/v2/customers/acme%2Fus%20%2B%3F%23%25')
      .to_return(status: 200, body: { customer: { external_id: 'acme/us +?#%' } }.to_json)

    result = resource.perform('GET', '/customers/{external_id}', external_id: 'acme/us +?#%', result_key: 'customer')

    expect(result.external_id).to eq('acme/us +?#%')
    expect(request).to have_been_requested.once
  end

  it 'encodes each parent and child identifier in nested resources' do
    request = stub_request(
      :patch,
      'https://api.getlago.com/api/v2/contracts/acme%2Fus/applied_rate_cards/card%20one/rate_phases/phase%2F1',
    ).with(body: { rate_phase: { duration: nil } }.to_json)
      .to_return(status: 200, body: { rate_phase: { duration: nil } }.to_json)

    result = resource_class.new(client, contract_external_id: 'acme/us', applied_rate_card_code: 'card one').perform(
      'PATCH',
      '/contracts/{contract_external_id}/applied_rate_cards/{applied_rate_card_code}/rate_phases/{code}',
      code: 'phase/1',
      params: { duration: nil },
      body_root: 'rate_phase',
      result_key: 'rate_phase',
    )

    expect(result.duration).to be_nil
    expect(request).to have_been_requested.once
  end

  it 'rejects missing or empty identifiers before sending a request' do
    expect { resource.perform('GET', '/customers/{external_id}', external_id: nil) }.to raise_error(ArgumentError)
    expect { resource.perform('DELETE', '/taxes/{code}', code: '') }.to raise_error(ArgumentError)
    nested_resource = resource_class.new(client, product_code: nil)
    expect { nested_resource.perform('GET', '/products/{product_code}/filters') }.to raise_error(ArgumentError)
  end

  it 'preserves false, null, empty arrays, and empty objects in update bodies' do
    params = { description: nil, invoice_grace_period: 0, finalize_zero_amount_invoice: false, metadata: [], extra: {} }
    request = stub_request(:patch, 'https://api.getlago.com/api/v2/customers/acme')
      .with(body: { customer: params }.to_json)
      .to_return(status: 200, body: { customer: { external_id: 'acme', description: nil } }.to_json)

    resource.perform('PATCH', '/customers/{external_id}', external_id: 'acme', params:, body_root: 'customer')

    expect(params).not_to have_key(:name)
    expect(request).to have_been_requested.once
  end

  it 'supports string keys and keeps the input hash unchanged' do
    params = { 'name' => 'Acme', 'description' => nil }.freeze
    request = stub_request(:put, 'https://api.getlago.com/api/v2/products/storage')
      .with(body: { product: params }.to_json)
      .to_return(status: 200, body: { product: { code: 'storage' } }.to_json)

    result = resource.perform(
      'PUT',
      '/products/{code}',
      code: 'storage',
      params:,
      body_root: 'product',
      result_key: 'product',
    )

    expect(result.code).to eq('storage')
    expect(request).to have_been_requested.once
  end

  it 'encodes repeated arrays, metadata filters, false values, and opaque cursors' do
    options = {
      after: 'eyJpZCI6IisvPSJ9',
      limit: 2,
      include_total_count: false,
      has_customer_type: false,
      metadata: { reference: '', team: 'a&b' },
      'currencies[]' => %w[EUR USD],
      countries: %w[FR US],
      search_term: nil,
    }
    request = stub_request(:get, 'https://api.getlago.com/api/v2/customers').with(
      query: {
        'after' => 'eyJpZCI6IisvPSJ9',
        'limit' => '2',
        'include_total_count' => 'false',
        'has_customer_type' => 'false',
        'metadata[reference]' => '',
        'metadata[team]' => 'a&b',
        'currencies' => %w[EUR USD],
        'countries' => %w[FR US],
      },
    ).to_return(status: 200, body: { customers: [], meta: { next_cursor: nil, prev_cursor: nil } }.to_json)

    page = resource.perform('GET', '/customers', query: options)

    expect(page.customers).to eq([])
    expect(page.meta.to_h).to eq(next_cursor: nil, prev_cursor: nil)
    expect(request).to have_been_requested.once
  end

  it 'returns count metadata only when it is present in the response' do
    stub_request(:get, 'https://api.getlago.com/api/v2/taxes?include_total_count=true')
      .to_return(
        status: 200,
        body: {
          taxes: [],
          meta: { next_cursor: nil, prev_cursor: nil, total_count: 42, total_count_estimated: true },
        }.to_json,
      )

    page = resource.perform('GET', '/taxes', query: { include_total_count: true })

    expect(page.meta.total_count).to eq(42)
    expect(page.meta.total_count_estimated).to be(true)
  end

  it 'preserves expanded relationships, decimal strings, and timestamp precision' do
    timestamp = '2026-11-13T12:34:56.123456Z'
    request = stub_request(:get, 'https://api.getlago.com/api/v2/invoices/invoice-1')
      .with(query: { 'expands' => %w[customer fees] })
      .to_return(
        status: 200,
        body: {
          invoice: {
            lago_id: 'invoice-1',
            created_at: timestamp,
            deleted_at: nil,
            customer: { external_id: 'acme' },
            fees: [{ precise_amount: '12.34567890123456789' }],
          },
        }.to_json,
      )

    invoice = resource.perform(
      'GET',
      '/invoices/{lago_id}',
      lago_id: 'invoice-1',
      query: { expands: %w[customer fees] },
      result_key: 'invoice',
    )

    expect(invoice.created_at).to eq(timestamp)
    expect(invoice.customer.external_id).to eq('acme')
    expect(invoice.fees.first.precise_amount).to eq('12.34567890123456789')
    expect(invoice.to_h).not_to have_key(:payments)
    expect(request).to have_been_requested.once
  end

  it 'retains the envelope for collections that have no pagination' do
    stub_request(:get, 'https://api.getlago.com/api/v2/rate_cards/storage/rates')
      .to_return(status: 200, body: { rates: [{ code: 'base' }] }.to_json)

    result = resource_class.new(client, rate_card_code: 'storage').perform('GET', '/rate_cards/{rate_card_code}/rates')

    expect(result.rates.first.code).to eq('base')
    expect(result.to_h).not_to have_key(:meta)
  end

  it 'wraps batch events once and returns the event array' do
    events = [
      {
        transaction_id: 'tx-1',
        code: 'storage',
        external_contract_id: 'contract-1',
        properties: { gb: '1.25' },
      },
    ]
    request = stub_request(:post, 'https://api.getlago.com/api/v2/events/batch')
      .with(body: { events: }.to_json)
      .to_return(status: 200, body: { events: [{ transaction_id: 'tx-1' }] }.to_json)

    result = resource.perform('POST', '/events/batch', params: events, body_root: 'events', result_key: 'events')

    expect(result.first.transaction_id).to eq('tx-1')
    expect(request).to have_been_requested.once
  end

  it 'keeps the payment method selection inside the retry payment body' do
    request = stub_request(:post, 'https://api.getlago.com/api/v2/invoices/invoice-1/retry_payment')
      .with(body: { payment_method: { payment_method_id: 'pm-1' } }.to_json)
      .to_return(status: 200, body: '')

    result = resource.perform(
      'POST',
      '/invoices/{lago_id}/retry_payment',
      lago_id: 'invoice-1',
      params: { payment_method: { payment_method_id: 'pm-1' } },
    )

    expect(result).to be_nil
    expect(request).to have_been_requested.once
  end

  it 'supports empty metadata and nullable metadata responses' do
    request = stub_request(:post, 'https://api.getlago.com/api/v2/credit_notes/cn-1/metadata')
      .with(body: { metadata: {} }.to_json)
      .to_return(status: 200, body: { metadata: nil }.to_json)

    result = resource.perform(
      'POST',
      '/credit_notes/{lago_id}/metadata',
      lago_id: 'cn-1',
      params: {},
      body_root: 'metadata',
      result_key: 'metadata',
    )

    expect(result).to be_nil
    expect(request).to have_been_requested.once
  end

  it 'encodes metadata keys as path segments' do
    request = stub_request(:delete, 'https://api.getlago.com/api/v2/credit_notes/cn-1/metadata/team%2Fname')
      .to_return(status: 200, body: { metadata: { reference: 'ok' } }.to_json)

    result = resource.perform(
      'DELETE',
      '/credit_notes/{lago_id}/metadata/{key}',
      lago_id: 'cn-1',
      key: 'team/name',
      result_key: 'metadata',
    )

    expect(result.reference).to eq('ok')
    expect(request).to have_been_requested.once
  end
end
