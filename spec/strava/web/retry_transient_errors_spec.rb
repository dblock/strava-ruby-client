# frozen_string_literal: true

require 'spec_helper'

describe Strava::Web::RetryTransientErrors do
  let(:api_client) { Strava::Api::Client.new(access_token: 'token', max_retries: 2, retry_interval: 0) }
  let(:oauth_client) { Strava::OAuth::Client.new(client_id: 'id', client_secret: 'secret', max_retries: 2, retry_interval: 0) }
  let(:athlete_url) { 'https://www.strava.com/api/v3/athlete' }
  let(:athlete) { { id: 1, firstname: 'Jane' }.to_json }
  let(:json) { { 'Content-Type' => 'application/json' } }

  [597, 503, 502, 504].each do |status|
    it "retries a GET that fails with #{status}" do
      stub_request(:get, athlete_url)
        .to_return({ status: status, body: { message: 'Fault' }.to_json, headers: json })
        .then.to_return(status: 200, body: athlete, headers: json)
      expect(api_client.athlete.id).to eq 1
      expect(a_request(:get, athlete_url)).to have_been_made.twice
    end
  end

  it 'retries a connection failure' do
    stub_request(:get, athlete_url).to_raise(Faraday::ConnectionFailed.new('SSL reset')).then.to_return(status: 200, body: athlete, headers: json)
    expect(api_client.athlete.id).to eq 1
    expect(a_request(:get, athlete_url)).to have_been_made.twice
  end

  it 'raises the last error after max_retries' do
    stub_request(:get, athlete_url).to_return(status: 597, body: { message: 'Fault' }.to_json, headers: json)
    expect { api_client.athlete }.to raise_error(Strava::Errors::Fault) { |e| expect(e.response[:status]).to eq 597 }
    expect(a_request(:get, athlete_url)).to have_been_made.times(3)
  end

  it 'does not retry when max_retries is 0' do
    client = Strava::Api::Client.new(access_token: 'token', max_retries: 0)
    stub_request(:get, athlete_url).to_return(status: 503, body: { message: 'Fault' }.to_json, headers: json)
    expect { client.athlete }.to raise_error(Strava::Errors::Fault)
    expect(a_request(:get, athlete_url)).to have_been_made.once
  end

  it 'does not retry client errors' do
    stub_request(:get, athlete_url).to_return(status: 401, body: { message: 'Authorization Error' }.to_json, headers: json)
    expect { api_client.athlete }.to raise_error(Strava::Errors::Fault)
    expect(a_request(:get, athlete_url)).to have_been_made.once
  end

  it 'does not retry a 404' do
    stub_request(:get, athlete_url).to_return(status: 404, body: { message: 'Record Not Found' }.to_json, headers: json)
    expect { api_client.athlete }.to raise_error(Faraday::ResourceNotFound)
    expect(a_request(:get, athlete_url)).to have_been_made.once
  end

  it 'does not retry a POST to the API' do
    stub_request(:post, 'https://www.strava.com/api/v3/activities').to_return(status: 503, body: { message: 'Fault' }.to_json, headers: json)
    expect { api_client.create_activity(name: 'Run', type: 'Run', start_date_local: Time.now, elapsed_time: 60) }.to raise_error(Strava::Errors::Fault)
    expect(a_request(:post, 'https://www.strava.com/api/v3/activities')).to have_been_made.once
  end

  it 'retries a token request with the same body' do
    url = 'https://www.strava.com/oauth/token'
    stub_request(:post, url)
      .to_return({ status: 597, body: { message: 'Fault' }.to_json, headers: json })
      .then.to_return(status: 200, body: { access_token: 'a', refresh_token: 'r', expires_at: 1, expires_in: 1 }.to_json, headers: json)
    expect(oauth_client.oauth_token(refresh_token: 'r', grant_type: 'refresh_token').access_token).to eq 'a'
    expect(a_request(:post, url).with(body: hash_including('refresh_token' => 'r'))).to have_been_made.twice
  end
end
