# frozen_string_literal: true

module Telnyx
  module Models
    class DNSForwardZone < Telnyx::Internal::Type::BaseModel
      # @!attribute forwarders
      #   One to three IPv4 resolvers reachable through the Network. Public addresses are
      #   not allowed.
      #
      #   @return [Array<String>]
      required :forwarders, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute zone
      #   The domain to forward, normalized to lowercase without a trailing dot.
      #
      #   @return [String]
      required :zone, String

      # @!method initialize(forwarders:, zone:)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::DNSForwardZone} for more details.
      #
      #   @param forwarders [Array<String>] One to three IPv4 resolvers reachable through the Network. Public addresses are
      #
      #   @param zone [String] The domain to forward, normalized to lowercase without a trailing dot.
    end
  end
end
