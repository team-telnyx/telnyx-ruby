# typed: strong

module Telnyx
  module Models
    class AgentRepoRetrieveEventsResponse < Telnyx::Models::Envelope
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::AgentRepoRetrieveEventsResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T.attached_class) }
      def self.new
      end

      sig { override.returns({}) }
      def to_hash
      end
    end
  end
end
