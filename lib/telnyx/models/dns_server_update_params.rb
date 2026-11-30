# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::DNSServers#update
    class DNSServerUpdateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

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

      # @!attribute name
      #   A name for the DNS server. The name cannot contain only whitespace.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute zones
      #   Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #   Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
      #   overlap the built-in zone or a forward zone. Zones and forward zones together
      #   can contain at most 19 names.
      #
      #   @return [Array<String>, nil]
      optional :zones, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(id:, forward_zones: nil, forwarders: nil, name: nil, zones: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::DNSServerUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param forward_zones [Array<Telnyx::Models::DNSForwardZone>] Zones whose queries go to resolvers on the Network. These zones cannot overlap e
      #
      #   @param forwarders [Array<String>] Up to three IPv4 resolvers reachable through the Network for names outside the s
      #
      #   @param name [String] A name for the DNS server. The name cannot contain only whitespace.
      #
      #   @param zones [Array<String>] Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
