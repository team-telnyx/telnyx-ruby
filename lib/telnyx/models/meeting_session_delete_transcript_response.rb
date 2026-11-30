# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingSessions#delete_transcript
    class MeetingSessionDeleteTranscriptResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data]
      required :data, -> { Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data }

      # @!method initialize(data:)
      #   @param data [Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data]

      # @see Telnyx::Models::MeetingSessionDeleteTranscriptResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute deleted
        #   Always true: the session has no stored transcript after this call.
        #
        #   @return [Boolean, true]
        required :deleted, const: true

        # @!attribute meeting_session_id
        #   The account-scoped Meeting Session identifier.
        #
        #   @return [String]
        required :meeting_session_id, String

        # @!attribute segments_deleted
        #   Transcript segments removed by this call. 0 when the transcript was already
        #   deleted or the bot never joined.
        #
        #   @return [Integer]
        required :segments_deleted, Integer

        # @!attribute transcript_deleted_at
        #   When the transcript was deleted. A repeated call returns the original time.
        #
        #   @return [Time]
        required :transcript_deleted_at, Time

        # @!method initialize(meeting_session_id:, segments_deleted:, transcript_deleted_at:, deleted: true)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingSessionDeleteTranscriptResponse::Data} for more details.
        #
        #   @param meeting_session_id [String] The account-scoped Meeting Session identifier.
        #
        #   @param segments_deleted [Integer] Transcript segments removed by this call. 0 when the transcript was already dele
        #
        #   @param transcript_deleted_at [Time] When the transcript was deleted. A repeated call returns the original time.
        #
        #   @param deleted [Boolean, true] Always true: the session has no stored transcript after this call.
      end
    end
  end
end
