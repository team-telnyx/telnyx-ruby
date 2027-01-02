# typed: strong

module Telnyx
  module Models
    class Envelope < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::Envelope, Telnyx::Internal::AnyHash) }

      sig { returns(T.anything) }
      attr_accessor :data

      sig do
        returns(T.nilable(Telnyx::AI::Assistants::Tests::TestSuites::Meta))
      end
      attr_reader :meta

      sig do
        params(
          meta: Telnyx::AI::Assistants::Tests::TestSuites::Meta::OrHash
        ).void
      end
      attr_writer :meta

      sig do
        params(
          data: T.anything,
          meta: Telnyx::AI::Assistants::Tests::TestSuites::Meta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:, meta: nil)
      end

      sig do
        override.returns(
          {
            data: T.anything,
            meta: Telnyx::AI::Assistants::Tests::TestSuites::Meta
          }
        )
      end
      def to_hash
      end
    end
  end
end
