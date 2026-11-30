# frozen_string_literal: true

module Telnyx
  module Models
    class RecordingDeletionFailedWebhookEvent < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #   Unique event id; deduplicate deliveries on it.
      #
      #   @return [String]
      required :id, String

      # @!attribute data
      #
      #   @return [Telnyx::Models::RecordingDeletionFailedWebhookEvent::Data]
      required :data, -> { Telnyx::RecordingDeletionFailedWebhookEvent::Data }

      # @!attribute event
      #   Event type.
      #
      #   @return [Symbol, Telnyx::Models::RecordingDeletionFailedWebhookEvent::Event]
      required :event, enum: -> { Telnyx::RecordingDeletionFailedWebhookEvent::Event }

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
      #   @param data [Telnyx::Models::RecordingDeletionFailedWebhookEvent::Data]
      #
      #   @param event [Symbol, Telnyx::Models::RecordingDeletionFailedWebhookEvent::Event] Event type.
      #
      #   @param occurred_at [Time] When the event occurred.
      #
      #   @param version [String] Envelope version.

      # @see Telnyx::Models::RecordingDeletionFailedWebhookEvent#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute delete_after
        #   When the recording became due for deletion.
        #
        #   @return [Time]
        required :delete_after, Time

        # @!attribute failure_reason
        #
        #   @return [Symbol, Telnyx::Models::RecordingDeletionFailedWebhookEvent::Data::FailureReason]
        required :failure_reason, enum: -> { Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason }

        # @!attribute reason
        #
        #   @return [Symbol, :retention]
        required :reason, const: :retention

        # @!attribute session_id
        #
        #   @return [String]
        required :session_id, String

        # @!method initialize(delete_after:, failure_reason:, session_id:, reason: :retention)
        #   @param delete_after [Time] When the recording became due for deletion.
        #
        #   @param failure_reason [Symbol, Telnyx::Models::RecordingDeletionFailedWebhookEvent::Data::FailureReason]
        #
        #   @param session_id [String]
        #
        #   @param reason [Symbol, :retention]

        # @see Telnyx::Models::RecordingDeletionFailedWebhookEvent::Data#failure_reason
        module FailureReason
          extend Telnyx::Internal::Type::Enum

          PROVIDER_ERROR_4XX = :provider_error_4xx
          PROVIDER_ERROR_5XX = :provider_error_5xx
          PROVIDER_ERROR_NETWORK = :provider_error_network
          PROVIDER_DELETION_UNSUPPORTED = :provider_deletion_unsupported
          STORAGE_ACCESS_DENIED = :storage_access_denied
          STORAGE_UNAVAILABLE = :storage_unavailable
          STORAGE_NOT_CONFIGURED = :storage_not_configured
          RECORDING_LOOKUP_UNAVAILABLE = :recording_lookup_unavailable
          EXPORT_PENDING = :export_pending
          OBJECT_CHANGED = :object_changed
          UNEXPECTED_OBJECT_KEY = :unexpected_object_key
          SERVICE_DESTINATION_UNSUPPORTED = :service_destination_unsupported

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # Event type.
      #
      # @see Telnyx::Models::RecordingDeletionFailedWebhookEvent#event
      module Event
        extend Telnyx::Internal::Type::Enum

        RECORDING_DELETION_FAILED = :"recording.deletion_failed"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
