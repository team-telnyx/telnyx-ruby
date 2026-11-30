# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::DNSServers#create
    class DNSServerCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute name
      #   A name for the DNS server. The name cannot contain only whitespace.
      #
      #   @return [String]
      required :name, String

      # @!attribute network_id
      #   The ID of the Network that owns the DNS server.
      #
      #   @return [String]
      required :network_id, String

      # @!attribute region_code
      #   The region in which to create the DNS server. The region must support DNS
      #   servers and be available to the account.
      #
      #   @return [String]
      required :region_code, String

      # @!attribute forward_zones
      #   Zones whose queries go to resolvers on the Network. These zones cannot overlap
      #   each other, served zones, or `private.telnyxcompute.com`. Zones and forward
      #   zones together can contain at most 19 names. Forward-zone resolvers must accept
      #   DNS over TCP port 53.
      #
      #   @return [Array<Telnyx::Models::DNSForwardZone>, nil]
      optional :forward_zones, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::DNSForwardZone] }

      # @!attribute forwarders
      #   Up to three IPv4 resolvers reachable through the Network for names outside the
      #   served and forwarded zones. An omitted or empty list uses public upstream
      #   resolvers instead. Loopback, unspecified, multicast, link-local, and DNS server
      #   addresses in `172.27.240.0/21` are not allowed.
      #
      #   @return [Array<String>, nil]
      optional :forwarders, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute zones
      #   Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #   Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
      #   overlap the built-in zone or a forward zone. Zones and forward zones together
      #   can contain at most 19 names.
      #
      #   @return [Array<String>, nil]
      optional :zones, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(name:, network_id:, region_code:, forward_zones: nil, forwarders: nil, zones: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::DNSServerCreateParams} for more details.
      #
      #   @param name [String] A name for the DNS server. The name cannot contain only whitespace.
      #
      #   @param network_id [String] The ID of the Network that owns the DNS server.
      #
      #   @param region_code [String] The region in which to create the DNS server. The region must support DNS server
      #
      #   @param forward_zones [Array<Telnyx::Models::DNSForwardZone>] Zones whose queries go to resolvers on the Network. These zones cannot overlap e
      #
      #   @param forwarders [Array<String>] Up to three IPv4 resolvers reachable through the Network for names outside the s
      #
      #   @param zones [Array<String>] Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
