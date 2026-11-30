# typed: strong

module Telnyx
  module Models
    IamAPIKey = Iam::IamAPIKey

    module Iam
      class IamAPIKey < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamAPIKey, Telnyx::Internal::AnyHash)
          end

        # The API key's ID, starting with `KEY`. It is the part of the key before the `_`.
        sig { returns(String) }
        attr_accessor :id

        # When the key was created.
        sig { returns(Time) }
        attr_accessor :created_at

        # When the key expires. `null` for a key that never expires.
        sig { returns(T.nilable(Time)) }
        attr_accessor :expires_at

        # When the key last authenticated a request. `null` until it is used.
        sig { returns(T.nilable(Time)) }
        attr_accessor :last_used_at

        # The organization the key belongs to.
        sig { returns(String) }
        attr_accessor :organization_id

        # Identifies the type of the resource.
        sig { returns(Telnyx::Iam::IamAPIKey::RecordType::TaggedSymbol) }
        attr_accessor :record_type

        # The key's status.
        sig { returns(Telnyx::Iam::IamAPIKey::Status::TaggedSymbol) }
        attr_accessor :status

        # Labels the key's user set on it.
        sig { returns(T::Array[String]) }
        attr_accessor :tags

        # When the key was last changed.
        sig { returns(Time) }
        attr_accessor :updated_at

        # The user the key belongs to.
        sig { returns(String) }
        attr_accessor :user_id

        sig do
          params(
            id: String,
            created_at: Time,
            expires_at: T.nilable(Time),
            last_used_at: T.nilable(Time),
            organization_id: String,
            record_type: Telnyx::Iam::IamAPIKey::RecordType::OrSymbol,
            status: Telnyx::Iam::IamAPIKey::Status::OrSymbol,
            tags: T::Array[String],
            updated_at: Time,
            user_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The API key's ID, starting with `KEY`. It is the part of the key before the `_`.
          id:,
          # When the key was created.
          created_at:,
          # When the key expires. `null` for a key that never expires.
          expires_at:,
          # When the key last authenticated a request. `null` until it is used.
          last_used_at:,
          # The organization the key belongs to.
          organization_id:,
          # Identifies the type of the resource.
          record_type:,
          # The key's status.
          status:,
          # Labels the key's user set on it.
          tags:,
          # When the key was last changed.
          updated_at:,
          # The user the key belongs to.
          user_id:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              expires_at: T.nilable(Time),
              last_used_at: T.nilable(Time),
              organization_id: String,
              record_type: Telnyx::Iam::IamAPIKey::RecordType::TaggedSymbol,
              status: Telnyx::Iam::IamAPIKey::Status::TaggedSymbol,
              tags: T::Array[String],
              updated_at: Time,
              user_id: String
            }
          )
        end
        def to_hash
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamAPIKey::RecordType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          API_KEY =
            T.let(:api_key, Telnyx::Iam::IamAPIKey::RecordType::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamAPIKey::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # The key's status.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamAPIKey::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE = T.let(:active, Telnyx::Iam::IamAPIKey::Status::TaggedSymbol)
          INACTIVE =
            T.let(:inactive, Telnyx::Iam::IamAPIKey::Status::TaggedSymbol)
          EXPIRED =
            T.let(:expired, Telnyx::Iam::IamAPIKey::Status::TaggedSymbol)
          DELETED =
            T.let(:deleted, Telnyx::Iam::IamAPIKey::Status::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamAPIKey::Status::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
