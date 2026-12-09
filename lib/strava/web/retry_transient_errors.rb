# frozen_string_literal: true

module Strava
  module Web
    #
    # Faraday middleware that retries requests that failed because of a transient error.
    #
    # Strava intermittently answers with 502, 503, 504 or the non-standard 597 (a timeout),
    # and connections are sometimes reset. Idempotent GET and HEAD requests and OAuth token
    # requests are retried with exponential backoff. Other requests, such as creating an
    # activity or uploading a file, are never retried because they are not safe to repeat.
    #
    # Retries are controlled by the `max_retries` and `retry_interval` settings. Set
    # `max_retries` to 0 to disable them.
    #
    # This middleware must be placed before {Strava::Web::RaiseResponseError} in the stack
    # and after the request body has been encoded.
    #
    class RetryTransientErrors < ::Faraday::Middleware
      # @return [Array<Integer>] HTTP status codes that are retried
      RETRY_STATUSES = [502, 503, 504, 597].freeze

      # @return [Array<Class>] Exceptions that are retried
      RETRY_EXCEPTIONS = [
        Faraday::ConnectionFailed,
        Faraday::TimeoutError,
        Faraday::SSLError
      ].freeze

      # @return [Array<Symbol>] HTTP methods that are always safe to retry
      IDEMPOTENT_METHODS = %i[get head].freeze

      #
      # @param app [#call] The next middleware
      # @param max_retries [Integer] Maximum number of retries, 0 disables them
      # @param interval [Numeric] Base delay in seconds, doubled with every retry
      #
      def initialize(app, max_retries: 0, interval: 0.5)
        super(app)
        @max_retries = max_retries.to_i
        @interval = interval.to_f
      end

      #
      # Performs the request, retrying it on a transient error.
      #
      # @param env [Faraday::Env] The Faraday request/response environment
      # @return [Faraday::Response]
      #
      def call(env)
        request_body = env[:body]
        retries = 0
        begin
          @app.call(env)
        rescue *RETRY_EXCEPTIONS, Strava::Errors::Fault => e
          raise unless retries < @max_retries && retriable?(env, e)

          sleep(@interval * (2**retries))
          retries += 1
          env[:body] = request_body
          retry
        end
      end

      private

      def retriable?(env, error)
        return false unless IDEMPOTENT_METHODS.include?(env[:method]) || token_request?(env)

        !error.is_a?(Strava::Errors::Fault) || RETRY_STATUSES.include?(error.response[:status])
      end

      def token_request?(env)
        env[:method] == :post && env[:url].path.end_with?('/oauth/token')
      end
    end
  end
end
