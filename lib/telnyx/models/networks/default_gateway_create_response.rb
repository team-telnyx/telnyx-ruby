# frozen_string_literal: true

module Telnyx
  module Models
    module Networks
      # @see Telnyx::Resources::Networks::DefaultGateway#create
      class DefaultGatewayCreateResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::Networks::NetworksDefaultGateway, nil]
        optional :data, -> { Telnyx::Networks::NetworksDefaultGateway }

        # @!method initialize(data: nil)
        #   @param data [Telnyx::Models::Networks::NetworksDefaultGateway]
      end
    end
  end
end
