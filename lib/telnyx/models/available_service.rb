# frozen_string_literal: true

module Telnyx
  module Models
    module AvailableService
      extend Telnyx::Internal::Type::Enum

      CLOUD_VPN = :cloud_vpn
      DNS_SERVER = :dns_server
      NG_PRIVATE_WIRELESS_GATEWAY = :ng_private_wireless_gateway
      PRIVATE_WIRELESS_GATEWAY = :private_wireless_gateway
      PUBLIC_INTERNET_GATEWAY = :public_internet_gateway
      TAILSCALE_SUBNET_ROUTER = :tailscale_subnet_router
      VIRTUAL_CROSS_CONNECT = :virtual_cross_connect
      WIRELESS_PCEF = :wireless_pcef

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
