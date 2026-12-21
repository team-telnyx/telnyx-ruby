# frozen_string_literal: true

module Telnyx
  module Models
    class WireguardPeer < Telnyx::Models::Record
      # @!attribute wireguard_interface_id
      #   The id of the wireguard interface associated with the peer.
      #
      #   @return [String, nil]
      optional :wireguard_interface_id, String

      # @!method initialize(wireguard_interface_id: nil)
      #   @param wireguard_interface_id [String] The id of the wireguard interface associated with the peer.
    end
  end
end
