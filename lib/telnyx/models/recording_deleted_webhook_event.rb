# frozen_string_literal: true

module Telnyx
  module Models
    class RecordingDeletedWebhookEvent < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #   Unique event id; deduplicate deliveries on it.
      #
      #   @return [String]
      required :id, String

      # @!attribute data
      #
      #   @return [Telnyx::Models::RecordingDeletedWebhookEvent::Data]
      required :data, -> { Telnyx::RecordingDeletedWebhookEvent::Data }

      # @!attribute event
      #   Event type.
      #
      #   @return [Symbol, Telnyx::Models::RecordingDeletedWebhookEvent::Event]
      required :event, enum: -> { Telnyx::RecordingDeletedWebhookEvent::Event }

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
      #   @param data [Telnyx::Models::RecordingDeletedWebhookEvent::Data]
      #
      #   @param event [Symbol, Telnyx::Models::RecordingDeletedWebhookEvent::Event] Event type.
      #
      #   @param occurred_at [Time] When the event occurred.
      #
      #   @param version [String] Envelope version.

      # @see Telnyx::Models::RecordingDeletedWebhookEvent#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute delete_after
        #   When the recording became due for deletion.
        #
        #   @return [Time]
        required :delete_after, Time

        # @!attribute deleted_at
        #   When the deletion completed.
        #
        #   @return [Time]
        required :deleted_at, Time

        # @!attribute reason
        #
        #   @return [Symbol, :retention]
        required :reason, const: :retention

        # @!attribute session_id
        #
        #   @return [String]
        required :session_id, String

        # @!method initialize(delete_after:, deleted_at:, session_id:, reason: :retention)
        #   @param delete_after [Time] When the recording became due for deletion.
        #
        #   @param deleted_at [Time] When the deletion completed.
        #
        #   @param session_id [String]
        #
        #   @param reason [Symbol, :retention]
      end

      # Event type.
      #
      # @see Telnyx::Models::RecordingDeletedWebhookEvent#event
      module Event
        extend Telnyx::Internal::Type::Enum

        RECORDING_DELETED = :"recording.deleted"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
