# typed: strong

module Telnyx
  module Models
    class IamExplainResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::Models::IamExplainResponse, Telnyx::Internal::AnyHash)
        end

      sig { returns(Telnyx::IamDecision) }
      attr_reader :data

      sig { params(data: Telnyx::IamDecision::OrHash).void }
      attr_writer :data

      sig do
        params(data: Telnyx::IamDecision::OrHash).returns(T.attached_class)
      end
      def self.new(data:)
      end

      sig { override.returns({ data: Telnyx::IamDecision }) }
      def to_hash
      end
    end
  end
end
