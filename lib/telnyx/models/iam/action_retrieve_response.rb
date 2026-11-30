# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Actions#retrieve
      class ActionRetrieveResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamAction]
        required :data, -> { Telnyx::Iam::IamAction }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamAction]
      end
    end
  end
end
