# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingSessions#retrieve_recordings
    class MeetingSessionRetrieveRecordingsResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   Temporary download URLs for recordings held by the Meeting service, including
      #   Zoom and existing Google Meet and Teams recordings. Empty for customer Storage
      #   exports; use recording_export instead. Choose the download method from these
      #   fields rather than the platform alone.
      #
      #   @return [Array<Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data>]
      required :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data] }

      # @!attribute recording_export
      #   Customer Storage recording reference. Pending is not downloadable; exported
      #   means upload was verified; failed is terminal. Download with ordinary Storage
      #   authorization. No presigned URL is returned.
      #
      #   @return [Telnyx::Models::MeetingSessionRecordingExport, nil]
      optional :recording_export, -> { Telnyx::MeetingSessionRecordingExport }, nil?: true

      # @!attribute retention
      #   Automatic deletion state. Present only for sessions created with
      #   recording_retention.
      #
      #   @return [Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention, nil]
      optional :retention, -> { Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention }

      # @!method initialize(data:, recording_export: nil, retention: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MeetingSessionRetrieveRecordingsResponse} for more details.
      #
      #   @param data [Array<Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data>] Temporary download URLs for recordings held by the Meeting service, including Zo
      #
      #   @param recording_export [Telnyx::Models::MeetingSessionRecordingExport, nil] Customer Storage recording reference. Pending is not downloadable; exported mean
      #
      #   @param retention [Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention] Automatic deletion state. Present only for sessions created with recording_reten

      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute expires_at
        #
        #   @return [Time, nil]
        required :expires_at, Time, nil?: true

        # @!attribute type
        #
        #   @return [String]
        required :type, String

        # @!attribute url
        #
        #   @return [String]
        required :url, String

        # @!method initialize(expires_at:, type:, url:)
        #   @param expires_at [Time, nil]
        #   @param type [String]
        #   @param url [String]
      end

      # @see Telnyx::Models::MeetingSessionRetrieveRecordingsResponse#retention
      class Retention < Telnyx::Internal::Type::BaseModel
        # @!attribute delete_after
        #   When the recording becomes due for deletion. Null for an hours policy until the
        #   session has ended.
        #
        #   @return [Time, nil]
        required :delete_after, Time, nil?: true

        # @!attribute deleted_at
        #   When the recording was deleted, or null.
        #
        #   @return [Time, nil]
        required :deleted_at, Time, nil?: true

        # @!attribute status
        #   scheduled: deletion is pending. deleted: the recording was deleted, or was
        #   already gone. skipped: the session produced no recording. failed: deletion was
        #   abandoned after retries; see failure_reason.
        #
        #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status]
        required :status, enum: -> { Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status }

        # @!attribute failure_reason
        #   Why deletion was abandoned. Present when status is failed. Uses the same values
        #   as the recording.deletion_failed event.
        #
        #   @return [String, nil]
        optional :failure_reason, String

        # @!method initialize(delete_after:, deleted_at:, status:, failure_reason: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention} for more
        #   details.
        #
        #   Automatic deletion state. Present only for sessions created with
        #   recording_retention.
        #
        #   @param delete_after [Time, nil] When the recording becomes due for deletion. Null for an hours policy until the
        #
        #   @param deleted_at [Time, nil] When the recording was deleted, or null.
        #
        #   @param status [Symbol, Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status] scheduled: deletion is pending. deleted: the recording was deleted, or was alrea
        #
        #   @param failure_reason [String] Why deletion was abandoned. Present when status is failed. Uses the same values

        # scheduled: deletion is pending. deleted: the recording was deleted, or was
        # already gone. skipped: the session produced no recording. failed: deletion was
        # abandoned after retries; see failure_reason.
        #
        # @see Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention#status
        module Status
          extend Telnyx::Internal::Type::Enum

          SCHEDULED = :scheduled
          DELETED = :deleted
          SKIPPED = :skipped
          FAILED = :failed

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
