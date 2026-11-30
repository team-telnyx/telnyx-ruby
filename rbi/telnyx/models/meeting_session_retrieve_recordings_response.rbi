# typed: strong

module Telnyx
  module Models
    class MeetingSessionRetrieveRecordingsResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse,
            Telnyx::Internal::AnyHash
          )
        end

      # Temporary download URLs for recordings held by the Meeting service, including
      # Zoom and existing Google Meet and Teams recordings. Empty for customer Storage
      # exports; use recording_export instead. Choose the download method from these
      # fields rather than the platform alone.
      sig do
        returns(
          T::Array[
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data
          ]
        )
      end
      attr_accessor :data

      # Customer Storage recording reference. Pending is not downloadable; exported
      # means upload was verified; failed is terminal. Download with ordinary Storage
      # authorization. No presigned URL is returned.
      sig { returns(T.nilable(Telnyx::MeetingSessionRecordingExport)) }
      attr_reader :recording_export

      sig do
        params(
          recording_export:
            T.nilable(Telnyx::MeetingSessionRecordingExport::OrHash)
        ).void
      end
      attr_writer :recording_export

      # Automatic deletion state. Present only for sessions created with
      # recording_retention.
      sig do
        returns(
          T.nilable(
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention
          )
        )
      end
      attr_reader :retention

      sig do
        params(
          retention:
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::OrHash
        ).void
      end
      attr_writer :retention

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data::OrHash
            ],
          recording_export:
            T.nilable(Telnyx::MeetingSessionRecordingExport::OrHash),
          retention:
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Temporary download URLs for recordings held by the Meeting service, including
        # Zoom and existing Google Meet and Teams recordings. Empty for customer Storage
        # exports; use recording_export instead. Choose the download method from these
        # fields rather than the platform alone.
        data:,
        # Customer Storage recording reference. Pending is not downloadable; exported
        # means upload was verified; failed is terminal. Download with ordinary Storage
        # authorization. No presigned URL is returned.
        recording_export: nil,
        # Automatic deletion state. Present only for sessions created with
        # recording_retention.
        retention: nil
      )
      end

      sig do
        override.returns(
          {
            data:
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data
              ],
            recording_export: T.nilable(Telnyx::MeetingSessionRecordingExport),
            retention:
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(Time)) }
        attr_accessor :expires_at

        sig { returns(String) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :url

        sig do
          params(
            expires_at: T.nilable(Time),
            type: String,
            url: String
          ).returns(T.attached_class)
        end
        def self.new(expires_at:, type:, url:)
        end

        sig do
          override.returns(
            { expires_at: T.nilable(Time), type: String, url: String }
          )
        end
        def to_hash
        end
      end

      class Retention < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention,
              Telnyx::Internal::AnyHash
            )
          end

        # When the recording becomes due for deletion. Null for an hours policy until the
        # session has ended.
        sig { returns(T.nilable(Time)) }
        attr_accessor :delete_after

        # When the recording was deleted, or null.
        sig { returns(T.nilable(Time)) }
        attr_accessor :deleted_at

        # scheduled: deletion is pending. deleted: the recording was deleted, or was
        # already gone. skipped: the session produced no recording. failed: deletion was
        # abandoned after retries; see failure_reason.
        sig do
          returns(
            Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # Why deletion was abandoned. Present when status is failed. Uses the same values
        # as the recording.deletion_failed event.
        sig { returns(T.nilable(String)) }
        attr_reader :failure_reason

        sig { params(failure_reason: String).void }
        attr_writer :failure_reason

        # Automatic deletion state. Present only for sessions created with
        # recording_retention.
        sig do
          params(
            delete_after: T.nilable(Time),
            deleted_at: T.nilable(Time),
            status:
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::OrSymbol,
            failure_reason: String
          ).returns(T.attached_class)
        end
        def self.new(
          # When the recording becomes due for deletion. Null for an hours policy until the
          # session has ended.
          delete_after:,
          # When the recording was deleted, or null.
          deleted_at:,
          # scheduled: deletion is pending. deleted: the recording was deleted, or was
          # already gone. skipped: the session produced no recording. failed: deletion was
          # abandoned after retries; see failure_reason.
          status:,
          # Why deletion was abandoned. Present when status is failed. Uses the same values
          # as the recording.deletion_failed event.
          failure_reason: nil
        )
        end

        sig do
          override.returns(
            {
              delete_after: T.nilable(Time),
              deleted_at: T.nilable(Time),
              status:
                Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol,
              failure_reason: String
            }
          )
        end
        def to_hash
        end

        # scheduled: deletion is pending. deleted: the recording was deleted, or was
        # already gone. skipped: the session produced no recording. failed: deletion was
        # abandoned after retries; see failure_reason.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SCHEDULED =
            T.let(
              :scheduled,
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
            )
          DELETED =
            T.let(
              :deleted,
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
            )
          SKIPPED =
            T.let(
              :skipped,
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveRecordingsResponse::Retention::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
