# typed: strong

module Telnyx
  module Models
    module Iam
      class ServiceAccountCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Iam::ServiceAccountCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        # The service account's name, unique among the organization's service accounts.
        sig { returns(String) }
        attr_accessor :name

        # What the service account is for.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        sig do
          params(
            name: String,
            description: T.nilable(String),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The service account's name, unique among the organization's service accounts.
          name:,
          # What the service account is for.
          description: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              description: T.nilable(String),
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
