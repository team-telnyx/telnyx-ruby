# typed: strong

module Telnyx
  module Models
    class MeetingSessionDeleteTranscriptResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::MeetingSessionDeleteTranscriptResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data)
      end
      attr_reader :data

      sig do
        params(
          data:
            Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data:
            Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data:)
      end

      sig do
        override.returns(
          { data: Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Always true: the session has no stored transcript after this call.
        sig { returns(T::Boolean) }
        attr_accessor :deleted

        # The account-scoped Meeting Session identifier.
        sig { returns(String) }
        attr_accessor :meeting_session_id

        # Transcript segments removed by this call. 0 when the transcript was already
        # deleted or the bot never joined.
        sig { returns(Integer) }
        attr_accessor :segments_deleted

        # When the transcript was deleted. A repeated call returns the original time.
        sig { returns(Time) }
        attr_accessor :transcript_deleted_at

        sig do
          params(
            meeting_session_id: String,
            segments_deleted: Integer,
            transcript_deleted_at: Time,
            deleted: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # The account-scoped Meeting Session identifier.
          meeting_session_id:,
          # Transcript segments removed by this call. 0 when the transcript was already
          # deleted or the bot never joined.
          segments_deleted:,
          # When the transcript was deleted. A repeated call returns the original time.
          transcript_deleted_at:,
          # Always true: the session has no stored transcript after this call.
          deleted: true
        )
        end

        sig do
          override.returns(
            {
              deleted: T::Boolean,
              meeting_session_id: String,
              segments_deleted: Integer,
              transcript_deleted_at: Time
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
