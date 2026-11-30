# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class TokenUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::TokenUpdateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :token_id

          # The token's name, unique among the service account's tokens.
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          sig do
            params(
              id: String,
              token_id: String,
              name: String,
              tags: T::Array[String],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            token_id:,
            # The token's name, unique among the service account's tokens.
            name: nil,
            # Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
            tags: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                id: String,
                token_id: String,
                name: String,
                tags: T::Array[String],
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
end
