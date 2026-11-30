# typed: strong

module Telnyx
  module Models
    class DNSForwardZone < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::DNSForwardZone, Telnyx::Internal::AnyHash)
        end

      # One to three IPv4 resolvers reachable through the Network. Public addresses are
      # not allowed.
      sig { returns(T::Array[String]) }
      attr_accessor :forwarders

      # The domain to forward, normalized to lowercase without a trailing dot.
      sig { returns(String) }
      attr_accessor :zone

      sig do
        params(forwarders: T::Array[String], zone: String).returns(
          T.attached_class
        )
      end
      def self.new(
        # One to three IPv4 resolvers reachable through the Network. Public addresses are
        # not allowed.
        forwarders:,
        # The domain to forward, normalized to lowercase without a trailing dot.
        zone:
      )
      end

      sig { override.returns({ forwarders: T::Array[String], zone: String }) }
      def to_hash
      end
    end
  end
end
