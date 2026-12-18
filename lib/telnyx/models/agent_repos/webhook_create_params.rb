# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Webhook#create
      class WebhookCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute secret
        #   The signing secret, 16 to 256 characters.
        #
        #   @return [String]
        required :secret, String

        # @!attribute url
        #   Where events are delivered; an absolute https URL.
        #
        #   @return [String]
        required :url, String

        # @!attribute enabled
        #   Whether delivery is enabled. Defaults to false.
        #
        #   @return [Boolean, nil]
        optional :enabled, Telnyx::Internal::Type::Boolean

        # @!method initialize(secret:, url:, enabled: nil, request_options: {})
        #   @param secret [String] The signing secret, 16 to 256 characters.
        #
        #   @param url [String] Where events are delivered; an absolute https URL.
        #
        #   @param enabled [Boolean] Whether delivery is enabled. Defaults to false.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
