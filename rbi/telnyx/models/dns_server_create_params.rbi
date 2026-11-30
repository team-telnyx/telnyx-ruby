# typed: strong

module Telnyx
  module Models
    class DNSServerCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::DNSServerCreateParams, Telnyx::Internal::AnyHash)
        end

      # A name for the DNS server. The name cannot contain only whitespace.
      sig { returns(String) }
      attr_accessor :name

      # The ID of the Network that owns the DNS server.
      sig { returns(String) }
      attr_accessor :network_id

      # The region in which to create the DNS server. The region must support DNS
      # servers and be available to the account.
      sig { returns(String) }
      attr_accessor :region_code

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

      # Additional zones besides `private.telnyxcompute.com`, which every server serves.
      # Names are lowercased without a trailing dot. Zones cannot repeat, nest, or
      # overlap the built-in zone or a forward zone. Zones and forward zones together
      # can contain at most 19 names.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :zones

      sig { params(zones: T::Array[String]).void }
      attr_writer :zones

      sig do
        params(
          name: String,
          network_id: String,
          region_code: String,
          forward_zones: T::Array[Telnyx::DNSForwardZone::OrHash],
          forwarders: T::Array[String],
          zones: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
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

      sig do
        override.returns(
          {
            name: String,
            network_id: String,
            region_code: String,
            forward_zones: T::Array[Telnyx::DNSForwardZone],
            forwarders: T::Array[String],
            zones: T::Array[String],
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
