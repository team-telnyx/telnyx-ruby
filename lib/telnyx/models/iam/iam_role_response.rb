# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Roles#create
      class IamRoleResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamRole]
        required :data, -> { Telnyx::Iam::IamRole }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamRole]
      end
    end

    IamRoleResponse = Iam::IamRoleResponse
  end
end
