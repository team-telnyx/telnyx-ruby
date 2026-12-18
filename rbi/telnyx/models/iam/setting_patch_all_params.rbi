# typed: strong

module Telnyx
  module Models
    module Iam
      class SettingPatchAllParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::SettingPatchAllParams, Telnyx::Internal::AnyHash)
          end

        # `true` enables IAM for the organization, and `false` disables it.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :enabled

        sig { params(enabled: T::Boolean).void }
        attr_writer :enabled

        sig { returns(T.nilable(Telnyx::Iam::IamServiceAccountTokenRules)) }
        attr_reader :service_account_token_rules

        sig do
          params(
            service_account_token_rules:
              Telnyx::Iam::IamServiceAccountTokenRules::OrHash
          ).void
        end
        attr_writer :service_account_token_rules

        sig { returns(T.nilable(Telnyx::Iam::IamV2APIKeyRules)) }
        attr_reader :v2_api_key_rules

        sig do
          params(v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules::OrHash).void
        end
        attr_writer :v2_api_key_rules

        sig do
          params(
            enabled: T::Boolean,
            service_account_token_rules:
              Telnyx::Iam::IamServiceAccountTokenRules::OrHash,
            v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # `true` enables IAM for the organization, and `false` disables it.
          enabled: nil,
          service_account_token_rules: nil,
          v2_api_key_rules: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              enabled: T::Boolean,
              service_account_token_rules:
                Telnyx::Iam::IamServiceAccountTokenRules,
              v2_api_key_rules: Telnyx::Iam::IamV2APIKeyRules,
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
