# typed: strong

module Telnyx
  module Resources
    # DNS servers resolve private names and forward queries through a Network.
    class DNSServers
      # Creates a DNS server on a Network and queues deployment. Every server serves
      # `private.telnyxcompute.com` plus its additional zones. Names outside served and
      # forwarded zones go to the configured forwarders, or to public resolvers when
      # forwarders are empty. Poll the server until its status is `provisioned` before
      # use.
      sig do
        params(
          name: String,
          network_id: String,
          region_code: String,
          forward_zones: T::Array[Telnyx::DNSForwardZone::OrHash],
          forwarders: T::Array[String],
          zones: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::DNSServerCreateResponse)
      end
      def create(
        # A name for the DNS server. The name cannot contain only whitespace.
        name:,
        # The ID of the Network that owns the DNS server.
        network_id:,
        # The region in which to create the DNS server. The region must support DNS
        # servers and be available to the account.
        region_code:,
        # Zones whose queries go to resolvers on the Network. These zones cannot overlap
        # each other, served zones, or `private.telnyxcompute.com`. Zones and forward
        # zones together can contain at most 19 names. Forward-zone resolvers must accept
        # DNS over TCP port 53.
        forward_zones: nil,
        # Up to three IPv4 resolvers reachable through the Network for names outside the
        # served and forwarded zones. An omitted or empty list uses public upstream
        # resolvers instead. Loopback, unspecified, multicast, link-local, and DNS server
        # addresses in `172.27.240.0/21` are not allowed.
        forwarders: nil,
        # Additional zones besides `private.telnyxcompute.com`, which every server serves.
        # Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
        # overlap the built-in zone or a forward zone. Zones and forward zones together
        # can contain at most 19 names.
        zones: nil,
        request_options: {}
      )
      end

      # Returns the DNS server configuration, address, and deployment status. A server
      # outside the account returns HTTP 404.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::DNSServerRetrieveResponse)
      end
      def retrieve(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Updates the name, zones, forwarders, or forward zones and queues deployment.
      # Each supplied list replaces the stored list. Send an empty object `{}` to retry
      # a failed deployment with the stored configuration. Updates require status
      # `provisioned` or `failed`. The Network and region cannot change.
      sig do
        params(
          id: String,
          forward_zones: T::Array[Telnyx::DNSForwardZone::OrHash],
          forwarders: T::Array[String],
          name: String,
          zones: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::DNSServerUpdateResponse)
      end
      def update(
        # Identifies the resource.
        id,
        # Zones whose queries go to resolvers on the Network. These zones cannot overlap
        # each other, served zones, or `private.telnyxcompute.com`. Zones and forward
        # zones together can contain at most 19 names. Forward-zone resolvers must accept
        # DNS over TCP port 53.
        forward_zones: nil,
        # Up to three IPv4 resolvers reachable through the Network for names outside the
        # served and forwarded zones. An omitted or empty list uses public upstream
        # resolvers instead. Loopback, unspecified, multicast, link-local, and DNS server
        # addresses in `172.27.240.0/21` are not allowed.
        forwarders: nil,
        # A name for the DNS server. The name cannot contain only whitespace.
        name: nil,
        # Additional zones besides `private.telnyxcompute.com`, which every server serves.
        # Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
        # overlap the built-in zone or a forward zone. Zones and forward zones together
        # can contain at most 19 names.
        zones: nil,
        request_options: {}
      )
      end

      # Returns a paginated list of DNS servers on the account. Filter by Network to
      # find its resolvers.
      sig do
        params(
          filter: Telnyx::DNSServerListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Internal::DefaultFlatPagination[Telnyx::DNSServer])
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally: filter[network_id]
        filter: nil,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Queues removal and returns the server with status `deleting`. The record
      # disappears after removal completes. Deletion returns HTTP 409 if the server
      # address is a Tailscale router's only advertised route. Add another route or
      # delete that router first.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::DNSServerDeleteResponse)
      end
      def delete(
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
