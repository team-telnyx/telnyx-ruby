# typed: strong

module Telnyx
  module Models
    class DNSServer < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::DNSServer, Telnyx::Internal::AnyHash) }

      # Zones whose queries go to resolvers on the Network. These zones cannot overlap
      # each other, served zones, or `private.telnyxcompute.com`. Zones and forward
      # zones together can contain at most 19 names. Forward-zone resolvers must accept
      # DNS over TCP port 53.
      sig { returns(T.nilable(T::Array[Telnyx::DNSForwardZone])) }
      attr_reader :forward_zones

      sig do
        params(forward_zones: T::Array[Telnyx::DNSForwardZone::OrHash]).void
      end
      attr_writer :forward_zones

      # Up to three IPv4 resolvers reachable through the Network for names outside the
      # served and forwarded zones. An omitted or empty list uses public upstream
      # resolvers instead. Loopback, unspecified, multicast, link-local, and DNS server
      # addresses in `172.27.240.0/21` are not allowed.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :forwarders

      sig { params(forwarders: T::Array[String]).void }
      attr_writer :forwarders

      # A name for the DNS server. The name cannot contain only whitespace.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # The ID of the Network that owns the DNS server.
      sig { returns(T.nilable(String)) }
      attr_reader :network_id

      sig { params(network_id: String).void }
      attr_writer :network_id

      # The region in which to create the DNS server. The region must support DNS
      # servers and be available to the account.
      sig { returns(T.nilable(String)) }
      attr_reader :region_code

      sig { params(region_code: String).void }
      attr_writer :region_code

      # Additional zones besides `private.telnyxcompute.com`, which every server serves.
      # Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
      # overlap the built-in zone or a forward zone. Zones and forward zones together
      # can contain at most 19 names.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :zones

      sig { params(zones: T::Array[String]).void }
      attr_writer :zones

      # The ID of the DNS server.
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # The IPv4 address that hosts on the Network query. Assigned at creation and
      # unchanged for the lifetime of the server.
      sig { returns(T.nilable(String)) }
      attr_reader :address

      sig { params(address: String).void }
      attr_writer :address

      # The ISO 8601 timestamp when the DNS server was created.
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # The resource type.
      sig { returns(T.nilable(Telnyx::DNSServer::RecordType::TaggedSymbol)) }
      attr_reader :record_type

      sig { params(record_type: Telnyx::DNSServer::RecordType::OrSymbol).void }
      attr_writer :record_type

      # `provisioning`: deployment is queued or running. `provisioned`: the server
      # serves the current configuration. `failed`: deployment failed. `deleting`:
      # removal is queued or running. If deployment fails, send
      # `PATCH /dns_servers/{id}` with `{}` to retry.
      sig { returns(T.nilable(Telnyx::DNSServer::Status::TaggedSymbol)) }
      attr_reader :status

      sig { params(status: Telnyx::DNSServer::Status::OrSymbol).void }
      attr_writer :status

      # The ISO 8601 timestamp when the DNS server was last updated.
      sig { returns(T.nilable(Time)) }
      attr_reader :updated_at

      sig { params(updated_at: Time).void }
      attr_writer :updated_at

      sig do
        params(
          id: String,
          address: String,
          created_at: Time,
          forward_zones: T::Array[Telnyx::DNSForwardZone::OrHash],
          forwarders: T::Array[String],
          name: String,
          network_id: String,
          record_type: Telnyx::DNSServer::RecordType::OrSymbol,
          region_code: String,
          status: Telnyx::DNSServer::Status::OrSymbol,
          updated_at: Time,
          zones: T::Array[String]
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the DNS server.
        id: nil,
        # The IPv4 address that hosts on the Network query. Assigned at creation and
        # unchanged for the lifetime of the server.
        address: nil,
        # The ISO 8601 timestamp when the DNS server was created.
        created_at: nil,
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
        # The ID of the Network that owns the DNS server.
        network_id: nil,
        # The resource type.
        record_type: nil,
        # The region in which to create the DNS server. The region must support DNS
        # servers and be available to the account.
        region_code: nil,
        # `provisioning`: deployment is queued or running. `provisioned`: the server
        # serves the current configuration. `failed`: deployment failed. `deleting`:
        # removal is queued or running. If deployment fails, send
        # `PATCH /dns_servers/{id}` with `{}` to retry.
        status: nil,
        # The ISO 8601 timestamp when the DNS server was last updated.
        updated_at: nil,
        # Additional zones besides `private.telnyxcompute.com`, which every server serves.
        # Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
        # overlap the built-in zone or a forward zone. Zones and forward zones together
        # can contain at most 19 names.
        zones: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            address: String,
            created_at: Time,
            forward_zones: T::Array[Telnyx::DNSForwardZone],
            forwarders: T::Array[String],
            name: String,
            network_id: String,
            record_type: Telnyx::DNSServer::RecordType::TaggedSymbol,
            region_code: String,
            status: Telnyx::DNSServer::Status::TaggedSymbol,
            updated_at: Time,
            zones: T::Array[String]
          }
        )
      end
      def to_hash
      end

      # The resource type.
      module RecordType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::DNSServer::RecordType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DNS_SERVER =
          T.let(:dns_server, Telnyx::DNSServer::RecordType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::DNSServer::RecordType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # `provisioning`: deployment is queued or running. `provisioned`: the server
      # serves the current configuration. `failed`: deployment failed. `deleting`:
      # removal is queued or running. If deployment fails, send
      # `PATCH /dns_servers/{id}` with `{}` to retry.
      module Status
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Telnyx::DNSServer::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PROVISIONING =
          T.let(:provisioning, Telnyx::DNSServer::Status::TaggedSymbol)
        PROVISIONED =
          T.let(:provisioned, Telnyx::DNSServer::Status::TaggedSymbol)
        FAILED = T.let(:failed, Telnyx::DNSServer::Status::TaggedSymbol)
        DELETING = T.let(:deleting, Telnyx::DNSServer::Status::TaggedSymbol)

        sig do
          override.returns(T::Array[Telnyx::DNSServer::Status::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
