# typed: strong

module Telnyx
  module Models
    class MeetingBotLoginGroupResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::MeetingBotLoginGroupResponse, Telnyx::Internal::AnyHash)
        end

      sig { returns(Telnyx::MeetingBotLoginGroup) }
      attr_reader :data

      sig { params(data: Telnyx::MeetingBotLoginGroup::OrHash).void }
      attr_writer :data

      sig do
        params(data: Telnyx::MeetingBotLoginGroup::OrHash).returns(
          T.attached_class
        )
      end
      def self.new(data:)
      end

      sig { override.returns({ data: Telnyx::MeetingBotLoginGroup }) }
      def to_hash
      end
    end
  end
end
