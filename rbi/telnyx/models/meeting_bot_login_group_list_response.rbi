# typed: strong

module Telnyx
  module Models
    class MeetingBotLoginGroupListResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::MeetingBotLoginGroupListResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig { returns(T::Array[Telnyx::MeetingBotLoginGroup]) }
      attr_accessor :data

      sig do
        params(data: T::Array[Telnyx::MeetingBotLoginGroup::OrHash]).returns(
          T.attached_class
        )
      end
      def self.new(data:)
      end

      sig { override.returns({ data: T::Array[Telnyx::MeetingBotLoginGroup] }) }
      def to_hash
      end
    end
  end
end
