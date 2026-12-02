# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Settings#list
      class IamSettingsResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Iam::IamSettings]
        required :data, -> { Telnyx::Iam::IamSettings }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::Iam::IamSettings]
      end
    end

    IamSettingsResponse = Iam::IamSettingsResponse
  end
end
