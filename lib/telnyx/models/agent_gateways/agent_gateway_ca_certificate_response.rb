# frozen_string_literal: true

module Telnyx
  module Models
    module AgentGateways
      # @see Telnyx::Resources::AgentGateways::CaCertificates#create
      class AgentGatewayCaCertificateResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #   A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
        #   calls.
        #
        #   @return [Telnyx::Models::AgentGateways::AgentGatewayCaCertificate]
        required :data, -> { Telnyx::AgentGateways::AgentGatewayCaCertificate }

        # @!method initialize(data:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AgentGateways::AgentGatewayCaCertificateResponse} for more
        #   details.
        #
        #   @param data [Telnyx::Models::AgentGateways::AgentGatewayCaCertificate] A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
      end
    end

    AgentGatewayCaCertificateResponse = AgentGateways::AgentGatewayCaCertificateResponse
  end
end
