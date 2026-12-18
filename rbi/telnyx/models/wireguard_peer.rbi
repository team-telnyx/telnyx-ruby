# typed: strong

module Telnyx
  module Models
    class WireguardPeer < Telnyx::Models::Record
      OrHash =
        T.type_alias { T.any(Telnyx::WireguardPeer, Telnyx::Internal::AnyHash) }

      # The id of the wireguard interface associated with the peer.
      sig { returns(T.nilable(String)) }
      attr_reader :wireguard_interface_id

      sig { params(wireguard_interface_id: String).void }
      attr_writer :wireguard_interface_id

      sig { params(wireguard_interface_id: String).returns(T.attached_class) }
      def self.new(
        # The id of the wireguard interface associated with the peer.
        wireguard_interface_id: nil
      )
      end

      sig do
        override.returns(
          {
            last_seen: String,
            private_key: String,
            wireguard_interface_id: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
