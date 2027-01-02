# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      class IamSettings < Telnyx::Internal::Type::BaseModel
        # @!attribute enabled
        #   Whether IAM is enabled, so that granted roles decide what the organization's
        #   users and service accounts may do.
        #
        #   @return [Boolean]
        required :enabled, Telnyx::Internal::Type::Boolean

        # @!attribute organization_id
        #   The organization the settings belong to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamSettings::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamSettings::RecordType }

        # @!attribute service_account_token_rules
        #
        #   @return [Telnyx::Models::Iam::IamServiceAccountTokenRules]
        required :service_account_token_rules, -> { Telnyx::Iam::IamServiceAccountTokenRules }

        # @!attribute updated_at
        #   When the settings were last changed. `null` until they are first changed.
        #
        #   @return [Time, nil]
        required :updated_at, Time, nil?: true

        # @!attribute v2_api_key_rules
        #
        #   @return [Telnyx::Models::Iam::IamV2APIKeyRules]
        required :v2_api_key_rules, -> { Telnyx::Iam::IamV2APIKeyRules }

        # @!method initialize(enabled:, organization_id:, record_type:, service_account_token_rules:, updated_at:, v2_api_key_rules:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamSettings} for more details.
        #
        #   @param enabled [Boolean] Whether IAM is enabled, so that granted roles decide what the organization's use
        #
        #   @param organization_id [String] The organization the settings belong to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamSettings::RecordType] Identifies the type of the resource.
        #
        #   @param service_account_token_rules [Telnyx::Models::Iam::IamServiceAccountTokenRules]
        #
        #   @param updated_at [Time, nil] When the settings were last changed. `null` until they are first changed.
        #
        #   @param v2_api_key_rules [Telnyx::Models::Iam::IamV2APIKeyRules]

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamSettings#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          IAM_SETTINGS = :iam_settings

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamSettings = Iam::IamSettings
  end
end
