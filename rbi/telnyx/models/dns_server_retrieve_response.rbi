# typed: strong

module Telnyx
  module Models
    class DNSServerRetrieveResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::DNSServerRetrieveResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(Telnyx::DNSServer)) }
      attr_reader :data

      sig { params(data: Telnyx::DNSServer::OrHash).void }
      attr_writer :data

      sig { params(data: Telnyx::DNSServer::OrHash).returns(T.attached_class) }
      def self.new(data: nil)
      end

      sig { override.returns({ data: Telnyx::DNSServer }) }
      def to_hash
      end
    end
  end
end
