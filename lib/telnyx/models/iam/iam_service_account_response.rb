# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::ServiceAccounts#create
      class IamServiceAccountResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamServiceAccount]
        required :data, -> { Telnyx::Iam::IamServiceAccount }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamServiceAccount]
      end
    end

    IamServiceAccountResponse = Iam::IamServiceAccountResponse
  end
end
