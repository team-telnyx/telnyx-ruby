# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      class IamServiceAccountTokenRules < Telnyx::Internal::Type::BaseModel
        # @!attribute max_lifetime_days
        #   Maximum lifetime in days from creation. Null clears the cap; omission preserves
        #   it. Requires an explicit expires_at when enforced.
        #
        #   @return [Integer, nil]
        optional :max_lifetime_days, Integer, nil?: true

        # @!method initialize(max_lifetime_days: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamServiceAccountTokenRules} for more details.
        #
        #   @param max_lifetime_days [Integer, nil] Maximum lifetime in days from creation. Null clears the cap; omission preserves
      end
    end

    IamServiceAccountTokenRules = Iam::IamServiceAccountTokenRules
  end
end
