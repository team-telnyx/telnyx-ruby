# typed: strong

module Telnyx
  module Models
    module Iam
      class ServiceAccountUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Iam::ServiceAccountUpdateParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # What the service account is for.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # The service account's name, unique among the organization's service accounts.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            id: String,
            description: T.nilable(String),
            name: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # What the service account is for.
          description: nil,
          # The service account's name, unique among the organization's service accounts.
          name: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              description: T.nilable(String),
              name: String,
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
