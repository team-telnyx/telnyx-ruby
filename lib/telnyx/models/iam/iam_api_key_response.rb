# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::APIKeys#delete
      class IamAPIKeyResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamAPIKey]
        required :data, -> { Telnyx::Iam::IamAPIKey }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamAPIKey]
      end
    end

    IamAPIKeyResponse = Iam::IamAPIKeyResponse
  end
end
