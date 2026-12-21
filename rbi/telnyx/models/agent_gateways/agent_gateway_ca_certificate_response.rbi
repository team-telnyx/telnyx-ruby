# typed: strong

module Telnyx
  module Models
    AgentGatewayCaCertificateResponse =
      AgentGateways::AgentGatewayCaCertificateResponse

    module AgentGateways
      class AgentGatewayCaCertificateResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentGateways::AgentGatewayCaCertificateResponse,
              Telnyx::Internal::AnyHash
            )
          end

        # A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
        # calls.
        sig { returns(Telnyx::AgentGateways::AgentGatewayCaCertificate) }
        attr_reader :data

        sig do
          params(
            data: Telnyx::AgentGateways::AgentGatewayCaCertificate::OrHash
          ).void
        end
        attr_writer :data

        sig do
          params(
            data: Telnyx::AgentGateways::AgentGatewayCaCertificate::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
          # calls.
          data:
        )
        end

        sig do
          override.returns(
            { data: Telnyx::AgentGateways::AgentGatewayCaCertificate }
          )
        end
        def to_hash
        end
      end
    end
  end
end
