# typed: strong

module Telnyx
  module Models
    module Networks
      class DefaultGatewayRetrieveResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::Networks::DefaultGatewayRetrieveResponse,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(Telnyx::Networks::NetworksDefaultGateway)) }
        attr_reader :data

        sig do
          params(data: Telnyx::Networks::NetworksDefaultGateway::OrHash).void
        end
        attr_writer :data

        sig do
          params(
            data: Telnyx::Networks::NetworksDefaultGateway::OrHash
          ).returns(T.attached_class)
        end
        def self.new(data: nil)
        end

        sig do
          override.returns({ data: Telnyx::Networks::NetworksDefaultGateway })
        end
        def to_hash
        end
      end
    end
  end
end
