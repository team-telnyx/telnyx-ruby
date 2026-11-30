# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens#retrieve
        class IamServiceAccountTokenResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountToken]
          required :data, -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountToken }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountToken]
        end
      end
    end
  end
end
