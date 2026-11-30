# typed: strong

module Telnyx
  module Models
    class RecordingDeletionFailedWebhookEvent < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::RecordingDeletionFailedWebhookEvent,
            Telnyx::Internal::AnyHash
          )
        end

      # Unique event id; deduplicate deliveries on it.
      sig { returns(String) }
      attr_accessor :id

      sig { returns(Telnyx::RecordingDeletionFailedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: Telnyx::RecordingDeletionFailedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # Event type.
      sig do
        returns(
          Telnyx::RecordingDeletionFailedWebhookEvent::Event::TaggedSymbol
        )
      end
      attr_accessor :event

      # When the event occurred.
      sig { returns(Time) }
      attr_accessor :occurred_at

      # Envelope version.
      sig { returns(String) }
      attr_accessor :version

      sig do
        params(
          id: String,
          data: Telnyx::RecordingDeletionFailedWebhookEvent::Data::OrHash,
          event: Telnyx::RecordingDeletionFailedWebhookEvent::Event::OrSymbol,
          occurred_at: Time,
          version: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique event id; deduplicate deliveries on it.
        id:,
        data:,
        # Event type.
        event:,
        # When the event occurred.
        occurred_at:,
        # Envelope version.
        version:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            data: Telnyx::RecordingDeletionFailedWebhookEvent::Data,
            event:
              Telnyx::RecordingDeletionFailedWebhookEvent::Event::TaggedSymbol,
            occurred_at: Time,
            version: String
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::RecordingDeletionFailedWebhookEvent::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # When the recording became due for deletion.
        sig { returns(Time) }
        attr_accessor :delete_after

        sig do
          returns(
            Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
          )
        end
        attr_accessor :failure_reason

        sig { returns(Symbol) }
        attr_accessor :reason

        sig { returns(String) }
        attr_accessor :session_id

        sig do
          params(
            delete_after: Time,
            failure_reason:
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::OrSymbol,
            session_id: String,
            reason: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # When the recording became due for deletion.
          delete_after:,
          failure_reason:,
          session_id:,
          reason: :retention
        )
        end

        sig do
          override.returns(
            {
              delete_after: Time,
              failure_reason:
                Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol,
              reason: Symbol,
              session_id: String
            }
          )
        end
        def to_hash
        end

        module FailureReason
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PROVIDER_ERROR_4XX =
            T.let(
              :provider_error_4xx,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          PROVIDER_ERROR_5XX =
            T.let(
              :provider_error_5xx,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          PROVIDER_ERROR_NETWORK =
            T.let(
              :provider_error_network,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          PROVIDER_DELETION_UNSUPPORTED =
            T.let(
              :provider_deletion_unsupported,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          STORAGE_ACCESS_DENIED =
            T.let(
              :storage_access_denied,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          STORAGE_UNAVAILABLE =
            T.let(
              :storage_unavailable,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          STORAGE_NOT_CONFIGURED =
            T.let(
              :storage_not_configured,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          RECORDING_LOOKUP_UNAVAILABLE =
            T.let(
              :recording_lookup_unavailable,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          EXPORT_PENDING =
            T.let(
              :export_pending,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          OBJECT_CHANGED =
            T.let(
              :object_changed,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          UNEXPECTED_OBJECT_KEY =
            T.let(
              :unexpected_object_key,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )
          SERVICE_DESTINATION_UNSUPPORTED =
            T.let(
              :service_destination_unsupported,
              Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::RecordingDeletionFailedWebhookEvent::Data::FailureReason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # Event type.
      module Event
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::RecordingDeletionFailedWebhookEvent::Event)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        RECORDING_DELETION_FAILED =
          T.let(
            :"recording.deletion_failed",
            Telnyx::RecordingDeletionFailedWebhookEvent::Event::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::RecordingDeletionFailedWebhookEvent::Event::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
