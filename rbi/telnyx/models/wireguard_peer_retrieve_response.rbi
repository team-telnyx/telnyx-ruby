# typed: strong

module Telnyx
  module Models
    class WireguardPeerRetrieveResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::WireguardPeerRetrieveResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(Telnyx::NetappsWireguardPeer)) }
      attr_reader :data

      sig { params(data: Telnyx::NetappsWireguardPeer::OrHash).void }
      attr_writer :data

      sig do
        params(data: Telnyx::NetappsWireguardPeer::OrHash).returns(
          T.attached_class
        )
      end
      def self.new(data: nil)
      end

      sig { override.returns({ data: Telnyx::NetappsWireguardPeer }) }
      def to_hash
      end
    end
  end
end
