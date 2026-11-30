# typed: strong

module Telnyx
  module Models
    class IamSimulateResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::Models::IamSimulateResponse, Telnyx::Internal::AnyHash)
        end

      # One decision per request, in the order of the requests.
      sig { returns(T::Array[Telnyx::IamDecision]) }
      attr_accessor :data

      sig do
        params(data: T::Array[Telnyx::IamDecision::OrHash]).returns(
          T.attached_class
        )
      end
      def self.new(
        # One decision per request, in the order of the requests.
        data:
      )
      end

      sig { override.returns({ data: T::Array[Telnyx::IamDecision] }) }
      def to_hash
      end
    end
  end
end
