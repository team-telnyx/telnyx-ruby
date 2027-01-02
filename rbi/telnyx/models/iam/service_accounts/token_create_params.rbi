# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class TokenCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::TokenCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          # The token's name, unique among the service account's tokens.
          sig { returns(String) }
          attr_accessor :name

          # When the token expires, in the future. Leave it out for a token that never
          # expires. When IAM lifetime enforcement applies, creation requires an explicit
          # expiry within service_account_token_rules.max_lifetime_days from creation.
          # Existing tokens are not rewritten.
          sig { returns(T.nilable(Time)) }
          attr_accessor :expires_at

          # Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          sig do
            params(
              id: String,
              name: String,
              expires_at: T.nilable(Time),
              tags: T::Array[String],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # The token's name, unique among the service account's tokens.
            name:,
            # When the token expires, in the future. Leave it out for a token that never
            # expires. When IAM lifetime enforcement applies, creation requires an explicit
            # expiry within service_account_token_rules.max_lifetime_days from creation.
            # Existing tokens are not rewritten.
            expires_at: nil,
            # Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
            tags: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                id: String,
                name: String,
                expires_at: T.nilable(Time),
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
