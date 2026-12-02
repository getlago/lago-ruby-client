# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Lago::Api::V2::Client do
  let(:client) { described_class.new(api_key: 'test-key') }

  describe '#base_api_url' do
    it 'defaults to the US v2 endpoint' do
      expect(client.base_api_url.to_s).to eq('https://api.getlago.com/api/v2/')
    end

    it 'supports the EU endpoint' do
      eu_client = described_class.new(api_url: 'https://api.eu.getlago.com')
      expect(eu_client.base_api_url.to_s).to eq('https://api.eu.getlago.com/api/v2/')
    end

    it 'supports custom HTTP endpoints and path prefixes' do
      local_client = described_class.new(api_url: 'http://localhost:3000/lago/')
      expect(local_client.base_api_url.to_s).to eq('http://localhost:3000/lago/api/v2/')
    end
  end

  it 'keeps the v1 client on its existing endpoint' do
    expect(Lago::Api::Client.new.base_api_url.to_s).to eq('https://api.getlago.com/api/v1/')
  end
end
