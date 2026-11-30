# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        # @see Telnyx::Resources::Iam::Roles::Statements#create
        class IamRoleStatementResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::Roles::IamRoleStatement]
          required :data, -> { Telnyx::Iam::Roles::IamRoleStatement }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::Roles::IamRoleStatement]
        end
      end
    end
  end
end
