# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountToken < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken,
                Telnyx::Internal::AnyHash
              )
            end

          # The token's ID, starting with `SAT`.
          sig { returns(String) }
          attr_accessor :id

          # When the token was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # When the token expires. `null` for a token that never expires. When IAM lifetime
          # enforcement applies, creation requires an explicit expiry within
          # service_account_token_rules.max_lifetime_days from creation. Existing tokens are
          # not rewritten.
          sig { returns(T.nilable(Time)) }
          attr_accessor :expires_at

          # When the token last authenticated a request. `null` until it is used.
          sig { returns(T.nilable(Time)) }
          attr_accessor :last_used_at

          # The token's name, unique among the service account's tokens.
          sig { returns(String) }
          attr_accessor :name

          # Identifies the type of the resource.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType::TaggedSymbol
            )
          end
          attr_accessor :record_type

          # The service account the token belongs to.
          sig { returns(String) }
          attr_accessor :service_account_id

          # `inactive` once the token is deactivated, and `expired` once its `expires_at`
          # has passed.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Labels for grouping and filtering tokens.
          sig { returns(T::Array[String]) }
          attr_accessor :tags

          # When the token was last changed.
          sig { returns(Time) }
          attr_accessor :updated_at

          sig do
            params(
              id: String,
              created_at: Time,
              expires_at: T.nilable(Time),
              last_used_at: T.nilable(Time),
              name: String,
              record_type:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType::OrSymbol,
              service_account_id: String,
              status:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::OrSymbol,
              tags: T::Array[String],
              updated_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The token's ID, starting with `SAT`.
            id:,
            # When the token was created.
            created_at:,
            # When the token expires. `null` for a token that never expires. When IAM lifetime
            # enforcement applies, creation requires an explicit expiry within
            # service_account_token_rules.max_lifetime_days from creation. Existing tokens are
            # not rewritten.
            expires_at:,
            # When the token last authenticated a request. `null` until it is used.
            last_used_at:,
            # The token's name, unique among the service account's tokens.
            name:,
            # Identifies the type of the resource.
            record_type:,
            # The service account the token belongs to.
            service_account_id:,
            # `inactive` once the token is deactivated, and `expired` once its `expires_at`
            # has passed.
            status:,
            # Labels for grouping and filtering tokens.
            tags:,
            # When the token was last changed.
            updated_at:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                expires_at: T.nilable(Time),
                last_used_at: T.nilable(Time),
                name: String,
                record_type:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType::TaggedSymbol,
                service_account_id: String,
                status:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol,
                tags: T::Array[String],
                updated_at: Time
              }
            )
          end
          def to_hash
          end

          # Identifies the type of the resource.
          module RecordType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SERVICE_ACCOUNT_TOKEN =
              T.let(
                :service_account_token,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # `inactive` once the token is deactivated, and `expired` once its `expires_at`
          # has passed.
          module Status
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACTIVE =
              T.let(
                :active,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol
              )
            INACTIVE =
              T.let(
                :inactive,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
