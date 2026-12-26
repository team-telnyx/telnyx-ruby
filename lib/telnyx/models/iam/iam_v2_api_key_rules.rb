# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      class IamV2APIKeyRules < Telnyx::Internal::Type::BaseModel
        # @!attribute max_lifetime_days
        #   Maximum lifetime in days from creation. Null clears the cap; omission preserves
        #   it. Requires an explicit expires_at when enforced.
        #
        #   @return [Integer, nil]
        optional :max_lifetime_days, Integer, nil?: true

        # @!attribute require_scope
        #   Require an explicit scope when using an API key, including on IAM-exempt
        #   requests.
        #
        #   @return [Boolean, nil]
        optional :require_scope, Telnyx::Internal::Type::Boolean

        # @!method initialize(max_lifetime_days: nil, require_scope: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamV2APIKeyRules} for more details.
        #
        #   @param max_lifetime_days [Integer, nil] Maximum lifetime in days from creation. Null clears the cap; omission preserves
        #
        #   @param require_scope [Boolean] Require an explicit scope when using an API key, including on IAM-exempt request
      end
    end

    IamV2APIKeyRules = Iam::IamV2APIKeyRules
  end
end
