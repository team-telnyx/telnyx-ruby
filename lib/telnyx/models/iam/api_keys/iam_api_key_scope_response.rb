# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module APIKeys
        # @see Telnyx::Resources::Iam::APIKeys::Scopes#create
        class IamAPIKeyScopeResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::APIKeys::IamAPIKeyScope]
          required :data, -> { Telnyx::Iam::APIKeys::IamAPIKeyScope }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::APIKeys::IamAPIKeyScope]
        end
      end
    end
  end
end
