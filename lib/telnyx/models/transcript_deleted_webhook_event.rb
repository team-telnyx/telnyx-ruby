# frozen_string_literal: true

module Telnyx
  module Models
    class TranscriptDeletedWebhookEvent < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #   Unique event id; deduplicate deliveries on it.
      #
      #   @return [String]
      required :id, String

      # @!attribute data
      #
      #   @return [Telnyx::Models::TranscriptDeletedWebhookEvent::Data]
      required :data, -> { Telnyx::TranscriptDeletedWebhookEvent::Data }

      # @!attribute event
      #   Event type.
      #
      #   @return [Symbol, Telnyx::Models::TranscriptDeletedWebhookEvent::Event]
      required :event, enum: -> { Telnyx::TranscriptDeletedWebhookEvent::Event }

      # @!attribute occurred_at
      #   When the event occurred.
      #
      #   @return [Time]
      required :occurred_at, Time

      # @!attribute version
      #   Envelope version.
      #
      #   @return [String]
      required :version, String

      # @!method initialize(id:, data:, event:, occurred_at:, version:)
      #   @param id [String] Unique event id; deduplicate deliveries on it.
      #
      #   @param data [Telnyx::Models::TranscriptDeletedWebhookEvent::Data]
      #
      #   @param event [Symbol, Telnyx::Models::TranscriptDeletedWebhookEvent::Event] Event type.
      #
      #   @param occurred_at [Time] When the event occurred.
      #
      #   @param version [String] Envelope version.

      # @see Telnyx::Models::TranscriptDeletedWebhookEvent#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute deleted_at
        #   When the transcript was deleted.
        #
        #   @return [Time]
        required :deleted_at, Time

        # @!attribute segment_count
        #   Transcript segments removed.
        #
        #   @return [Integer]
        required :segment_count, Integer

        # @!attribute session_id
        #
        #   @return [String]
        required :session_id, String

        # @!method initialize(deleted_at:, segment_count:, session_id:)
        #   @param deleted_at [Time] When the transcript was deleted.
        #
        #   @param segment_count [Integer] Transcript segments removed.
        #
        #   @param session_id [String]
      end

      # Event type.
      #
      # @see Telnyx::Models::TranscriptDeletedWebhookEvent#event
      module Event
        extend Telnyx::Internal::Type::Enum

        TRANSCRIPT_DELETED = :"transcript.deleted"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
