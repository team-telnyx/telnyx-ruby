# frozen_string_literal: true

module Telnyx
  module Resources
    # DNS servers resolve private names and forward queries through a Network.
    class DNSServers
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::DNSServerCreateParams} for more details.
      #
      # Creates a DNS server on a Network and queues deployment. Every server serves
      # `private.telnyxcompute.com` plus its additional zones. Names outside served and
      # forwarded zones go to the configured forwarders, or to public resolvers when
      # forwarders are empty. Poll the server until its status is `provisioned` before
      # use.
      #
      # @overload create(name:, network_id:, region_code:, forward_zones: nil, forwarders: nil, zones: nil, request_options: {})
      #
      # @param name [String] A name for the DNS server. The name cannot contain only whitespace.
      #
      # @param network_id [String] The ID of the Network that owns the DNS server.
      #
      # @param region_code [String] The region in which to create the DNS server. The region must support DNS server
      #
      # @param forward_zones [Array<Telnyx::Models::DNSForwardZone>] Zones whose queries go to resolvers on the Network. These zones cannot overlap e
      #
      # @param forwarders [Array<String>] Up to three IPv4 resolvers reachable through the Network for names outside the s
      #
      # @param zones [Array<String>] Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::DNSServerCreateResponse]
      #
      # @see Telnyx::Models::DNSServerCreateParams
      def create(params)
        parsed, options = Telnyx::DNSServerCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "dns_servers",
          body: parsed,
          model: Telnyx::Models::DNSServerCreateResponse,
          options: options
        )
      end

      # Returns the DNS server configuration, address, and deployment status. A server
      # outside the account returns HTTP 404.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::DNSServerRetrieveResponse]
      #
      # @see Telnyx::Models::DNSServerRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["dns_servers/%1$s", id],
          model: Telnyx::Models::DNSServerRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::DNSServerUpdateParams} for more details.
      #
      # Updates the name, zones, forwarders, or forward zones and queues deployment.
      # Each supplied list replaces the stored list. Send an empty object `{}` to retry
      # a failed deployment with the stored configuration. Updates require status
      # `provisioned` or `failed`. The Network and region cannot change.
      #
      # @overload update(id, forward_zones: nil, forwarders: nil, name: nil, zones: nil, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param forward_zones [Array<Telnyx::Models::DNSForwardZone>] Zones whose queries go to resolvers on the Network. These zones cannot overlap e
      #
      # @param forwarders [Array<String>] Up to three IPv4 resolvers reachable through the Network for names outside the s
      #
      # @param name [String] A name for the DNS server. The name cannot contain only whitespace.
      #
      # @param zones [Array<String>] Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::DNSServerUpdateResponse]
      #
      # @see Telnyx::Models::DNSServerUpdateParams
      def update(id, params = {})
        parsed, options = Telnyx::DNSServerUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["dns_servers/%1$s", id],
          body: parsed,
          model: Telnyx::Models::DNSServerUpdateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::DNSServerListParams} for more details.
      #
      # Returns a paginated list of DNS servers on the account. Filter by Network to
      # find its resolvers.
      #
      # @overload list(filter: nil, page_number: nil, page_size: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::DNSServerListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[network_id]
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::DNSServer>]
      #
      # @see Telnyx::Models::DNSServerListParams
      def list(params = {})
        parsed, options = Telnyx::DNSServerListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "dns_servers",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::DNSServer,
          options: options
        )
      end

      # Queues removal and returns the server with status `deleting`. The record
      # disappears after removal completes. Deletion returns HTTP 409 if the server
      # address is a Tailscale router's only advertised route. Add another route or
      # delete that router first.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::DNSServerDeleteResponse]
      #
      # @see Telnyx::Models::DNSServerDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["dns_servers/%1$s", id],
          model: Telnyx::Models::DNSServerDeleteResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
