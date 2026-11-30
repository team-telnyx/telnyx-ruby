# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::DNSServers#list
    class DNSServer < Telnyx::Internal::Type::BaseModel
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

      # @!attribute network_id
      #   The ID of the Network that owns the DNS server.
      #
      #   @return [String, nil]
      optional :network_id, String

      # @!attribute region_code
      #   The region in which to create the DNS server. The region must support DNS
      #   servers and be available to the account.
      #
      #   @return [String, nil]
      optional :region_code, String

      # @!attribute zones
      #   Additional zones besides `private.telnyxcompute.com`, which every server serves.
      #   Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
      #   overlap the built-in zone or a forward zone. Zones and forward zones together
      #   can contain at most 19 names.
      #
      #   @return [Array<String>, nil]
      optional :zones, Telnyx::Internal::Type::ArrayOf[String]

      response_only do
        # @!attribute id
        #   The ID of the DNS server.
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute address
        #   The IPv4 address that hosts on the Network query. Assigned at creation and
        #   unchanged for the lifetime of the server.
        #
        #   @return [String, nil]
        optional :address, String

        # @!attribute created_at
        #   The ISO 8601 timestamp when the DNS server was created.
        #
        #   @return [Time, nil]
        optional :created_at, Time

        # @!attribute record_type
        #   The resource type.
        #
        #   @return [Symbol, Telnyx::Models::DNSServer::RecordType, nil]
        optional :record_type, enum: -> { Telnyx::DNSServer::RecordType }

        # @!attribute status
        #   `provisioning`: deployment is queued or running. `provisioned`: the server
        #   serves the current configuration. `failed`: deployment failed. `deleting`:
        #   removal is queued or running. If deployment fails, send
        #   `PATCH /dns_servers/{id}` with `{}` to retry.
        #
        #   @return [Symbol, Telnyx::Models::DNSServer::Status, nil]
        optional :status, enum: -> { Telnyx::DNSServer::Status }

        # @!attribute updated_at
        #   The ISO 8601 timestamp when the DNS server was last updated.
        #
        #   @return [Time, nil]
        optional :updated_at, Time
      end

      # @!method initialize(id: nil, address: nil, created_at: nil, forward_zones: nil, forwarders: nil, name: nil, network_id: nil, record_type: nil, region_code: nil, status: nil, updated_at: nil, zones: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::DNSServer} for more details.
      #
      #   @param id [String] The ID of the DNS server.
      #
      #   @param address [String] The IPv4 address that hosts on the Network query. Assigned at creation and uncha
      #
      #   @param created_at [Time] The ISO 8601 timestamp when the DNS server was created.
      #
      #   @param forward_zones [Array<Telnyx::Models::DNSForwardZone>] Zones whose queries go to resolvers on the Network. These zones cannot overlap e
      #
      #   @param forwarders [Array<String>] Up to three IPv4 resolvers reachable through the Network for names outside the s
      #
      #   @param name [String] A name for the DNS server. The name cannot contain only whitespace.
      #
      #   @param network_id [String] The ID of the Network that owns the DNS server.
      #
      #   @param record_type [Symbol, Telnyx::Models::DNSServer::RecordType] The resource type.
      #
      #   @param region_code [String] The region in which to create the DNS server. The region must support DNS server
      #
      #   @param status [Symbol, Telnyx::Models::DNSServer::Status] `provisioning`: deployment is queued or running. `provisioned`: the server serve
      #
      #   @param updated_at [Time] The ISO 8601 timestamp when the DNS server was last updated.
      #
      #   @param zones [Array<String>] Additional zones besides `private.telnyxcompute.com`, which every server serves.

      # The resource type.
      #
      # @see Telnyx::Models::DNSServer#record_type
      module RecordType
        extend Telnyx::Internal::Type::Enum

        DNS_SERVER = :dns_server

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # `provisioning`: deployment is queued or running. `provisioned`: the server
      # serves the current configuration. `failed`: deployment failed. `deleting`:
      # removal is queued or running. If deployment fails, send
      # `PATCH /dns_servers/{id}` with `{}` to retry.
      #
      # @see Telnyx::Models::DNSServer#status
      module Status
        extend Telnyx::Internal::Type::Enum

        PROVISIONING = :provisioning
        PROVISIONED = :provisioned
        FAILED = :failed
        DELETING = :deleting

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
