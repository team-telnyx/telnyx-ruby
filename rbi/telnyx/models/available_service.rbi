# typed: strong

module Telnyx
  module Models
    module AvailableService
      extend Telnyx::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, Telnyx::AvailableService) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      CLOUD_VPN = T.let(:cloud_vpn, Telnyx::AvailableService::TaggedSymbol)
      DNS_SERVER = T.let(:dns_server, Telnyx::AvailableService::TaggedSymbol)
      NG_PRIVATE_WIRELESS_GATEWAY =
        T.let(
          :ng_private_wireless_gateway,
          Telnyx::AvailableService::TaggedSymbol
        )
      PRIVATE_WIRELESS_GATEWAY =
        T.let(:private_wireless_gateway, Telnyx::AvailableService::TaggedSymbol)
      PUBLIC_INTERNET_GATEWAY =
        T.let(:public_internet_gateway, Telnyx::AvailableService::TaggedSymbol)
      TAILSCALE_SUBNET_ROUTER =
        T.let(:tailscale_subnet_router, Telnyx::AvailableService::TaggedSymbol)
      VIRTUAL_CROSS_CONNECT =
        T.let(:virtual_cross_connect, Telnyx::AvailableService::TaggedSymbol)
      WIRELESS_PCEF =
        T.let(:wireless_pcef, Telnyx::AvailableService::TaggedSymbol)

      sig { override.returns(T::Array[Telnyx::AvailableService::TaggedSymbol]) }
      def self.values
      end
    end
  end
end
