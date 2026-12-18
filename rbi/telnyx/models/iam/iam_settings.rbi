# typed: strong

module Telnyx
  module Models
    IamSettings = Iam::IamSettings

    module Iam
      class IamSettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamSettings, Telnyx::Internal::AnyHash)
          end

        # Whether IAM is enabled, so that granted roles decide what the organization's
        # users and service accounts may do.
        sig { returns(T::Boolean) }
        attr_accessor :enabled

        # The organization the settings belong to.
        sig { returns(String) }
        attr_accessor :organization_id

        # Identifies the type of the resource.
        sig { returns(Telnyx::Iam::IamSettings::RecordType::TaggedSymbol) }
        attr_accessor :record_type

        sig { returns(Telnyx::Iam::IamServiceAccountTokenRules) }
        attr_reader :service_account_token_rules

        sig do
          params(
            service_account_token_rules:
              Telnyx::Iam::IamServiceAccountTokenRules::OrHash
          ).void
        end
        attr_writer :service_account_token_rules

        # When the settings were last changed. `null` until they are first changed.
        sig { returns(T.nilable(Time)) }
        attr_accessor :updated_at

        sig { returns(Telnyx::Iam::IamV2APIKeyRules) }
        attr_reader :v2_api_key_rules

        sig do
          params(v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules::OrHash).void
        end
        attr_writer :v2_api_key_rules

        sig do
          params(
            enabled: T::Boolean,
            organization_id: String,
            record_type: Telnyx::Iam::IamSettings::RecordType::OrSymbol,
            service_account_token_rules:
              Telnyx::Iam::IamServiceAccountTokenRules::OrHash,
            updated_at: T.nilable(Time),
            v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Whether IAM is enabled, so that granted roles decide what the organization's
          # users and service accounts may do.
          enabled:,
          # The organization the settings belong to.
          organization_id:,
          # Identifies the type of the resource.
          record_type:,
          service_account_token_rules:,
          # When the settings were last changed. `null` until they are first changed.
          updated_at:,
          v2_api_key_rules:
        )
        end

        sig do
          override.returns(
            {
              enabled: T::Boolean,
              organization_id: String,
              record_type: Telnyx::Iam::IamSettings::RecordType::TaggedSymbol,
              service_account_token_rules:
                Telnyx::Iam::IamServiceAccountTokenRules,
              updated_at: T.nilable(Time),
              v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules
            }
          )
        end
        def to_hash
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamSettings::RecordType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IAM_SETTINGS =
            T.let(
              :iam_settings,
              Telnyx::Iam::IamSettings::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamSettings::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
