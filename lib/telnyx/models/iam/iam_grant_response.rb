# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Grants#create
      class IamGrantResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamGrant]
        required :data, -> { Telnyx::Iam::IamGrant }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamGrant]
      end
    end

    IamGrantResponse = Iam::IamGrantResponse
  end
end
