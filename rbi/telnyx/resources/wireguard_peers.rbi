# typed: strong

module Telnyx
  module Resources
    # WireGuard Interface operations
    class WireguardPeers
      # Create a new WireGuard Peer. Current limitation of 5 peers per interface can be
      # created.
      sig do
        params(
          body: Telnyx::WireguardPeerCreateParams::Body::OrHash,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::WireguardPeerCreateResponse)
      end
      def create(body:, request_options: {})
      end

      # Returns the details of a single WireGuard peer by its identifier.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::WireguardPeerRetrieveResponse)
      end
      def retrieve(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Updates the specified WireGuard peer and returns the updated peer.
      sig do
        params(
          id: String,
          public_key: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::WireguardPeerUpdateResponse)
      end
      def update(
        # Identifies the resource.
        id,
        # The WireGuard `PublicKey`.<br /><br />If you do not provide a Public Key, a new
        # Public and Private key pair will be generated for you.
        public_key: nil,
        request_options: {}
      )
      end

      # Returns a paginated list of your WireGuard peers, with support for filtering.
      sig do
        params(
          filter: Telnyx::WireguardPeerListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::NetappsWireguardPeer]
        )
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally:
        # filter[wireguard_interface_id]
        filter: nil,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Deletes the specified WireGuard peer from its interface.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::WireguardPeerDeleteResponse)
      end
      def delete(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Retrieve Wireguard config template for Peer
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(String)
      end
      def retrieve_config(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
