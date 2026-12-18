# typed: strong

module Telnyx
  module Models
    module AgentRepos
      class WebhookCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentRepos::WebhookCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        # The signing secret, 16 to 256 characters.
        sig { returns(String) }
        attr_accessor :secret

        # Where events are delivered; an absolute https URL.
        sig { returns(String) }
        attr_accessor :url

        # Whether delivery is enabled. Defaults to false.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :enabled

        sig { params(enabled: T::Boolean).void }
        attr_writer :enabled

        sig do
          params(
            secret: String,
            url: String,
            enabled: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The signing secret, 16 to 256 characters.
          secret:,
          # Where events are delivered; an absolute https URL.
          url:,
          # Whether delivery is enabled. Defaults to false.
          enabled: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              secret: String,
              url: String,
              enabled: T::Boolean,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
