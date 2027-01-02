# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::WireguardPeers#retrieve
    class WireguardPeerRetrieveResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::NetappsWireguardPeer, nil]
      optional :data, -> { Telnyx::NetappsWireguardPeer }

      # @!method initialize(data: nil)
      #   @param data [Telnyx::Models::NetappsWireguardPeer]
    end
  end
end
