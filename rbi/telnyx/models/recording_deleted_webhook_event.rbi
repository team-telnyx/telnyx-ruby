# typed: strong

module Telnyx
  module Models
    class RecordingDeletedWebhookEvent < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::RecordingDeletedWebhookEvent, Telnyx::Internal::AnyHash)
        end

      # Unique event id; deduplicate deliveries on it.
      sig { returns(String) }
      attr_accessor :id

      sig { returns(Telnyx::RecordingDeletedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(data: Telnyx::RecordingDeletedWebhookEvent::Data::OrHash).void
      end
      attr_writer :data

      # Event type.
      sig { returns(Telnyx::RecordingDeletedWebhookEvent::Event::TaggedSymbol) }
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
          data: Telnyx::RecordingDeletedWebhookEvent::Data::OrHash,
          event: Telnyx::RecordingDeletedWebhookEvent::Event::OrSymbol,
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
            data: Telnyx::RecordingDeletedWebhookEvent::Data,
            event: Telnyx::RecordingDeletedWebhookEvent::Event::TaggedSymbol,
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
              Telnyx::RecordingDeletedWebhookEvent::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # When the recording became due for deletion.
        sig { returns(Time) }
        attr_accessor :delete_after

        # When the deletion completed.
        sig { returns(Time) }
        attr_accessor :deleted_at

        sig { returns(Symbol) }
        attr_accessor :reason

        sig { returns(String) }
        attr_accessor :session_id

        sig do
          params(
            delete_after: Time,
            deleted_at: Time,
            session_id: String,
            reason: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # When the recording became due for deletion.
          delete_after:,
          # When the deletion completed.
          deleted_at:,
          session_id:,
          reason: :retention
        )
        end

        sig do
          override.returns(
            {
              delete_after: Time,
              deleted_at: Time,
              reason: Symbol,
              session_id: String
            }
          )
        end
        def to_hash
        end
      end

      # Event type.
      module Event
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::RecordingDeletedWebhookEvent::Event)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        RECORDING_DELETED =
          T.let(
            :"recording.deleted",
            Telnyx::RecordingDeletedWebhookEvent::Event::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::RecordingDeletedWebhookEvent::Event::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
