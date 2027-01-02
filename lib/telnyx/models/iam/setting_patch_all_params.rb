# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Settings#patch_all
      class SettingPatchAllParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute enabled
        #   `true` enables IAM for the organization, and `false` disables it.
        #
        #   @return [Boolean, nil]
        optional :enabled, Telnyx::Internal::Type::Boolean

        # @!attribute service_account_token_rules
        #
        #   @return [Telnyx::Models::Iam::IamServiceAccountTokenRules, nil]
        optional :service_account_token_rules, -> { Telnyx::Iam::IamServiceAccountTokenRules }

        # @!attribute v2_api_key_rules
        #
        #   @return [Telnyx::Models::Iam::IamV2APIKeyRules, nil]
        optional :v2_api_key_rules, -> { Telnyx::Iam::IamV2APIKeyRules }

        # @!method initialize(enabled: nil, service_account_token_rules: nil, v2_api_key_rules: nil, request_options: {})
        #   @param enabled [Boolean] `true` enables IAM for the organization, and `false` disables it.
        #
        #   @param service_account_token_rules [Telnyx::Models::Iam::IamServiceAccountTokenRules]
        #
        #   @param v2_api_key_rules [Telnyx::Models::Iam::IamV2APIKeyRules]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
