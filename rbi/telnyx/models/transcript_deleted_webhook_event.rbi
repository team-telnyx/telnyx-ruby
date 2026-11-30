# typed: strong

module Telnyx
  module Models
    class TranscriptDeletedWebhookEvent < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::TranscriptDeletedWebhookEvent,
            Telnyx::Internal::AnyHash
          )
        end

      # Unique event id; deduplicate deliveries on it.
      sig { returns(String) }
      attr_accessor :id

      sig { returns(Telnyx::TranscriptDeletedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(data: Telnyx::TranscriptDeletedWebhookEvent::Data::OrHash).void
      end
      attr_writer :data

      # Event type.
      sig do
        returns(Telnyx::TranscriptDeletedWebhookEvent::Event::TaggedSymbol)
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
          data: Telnyx::TranscriptDeletedWebhookEvent::Data::OrHash,
          event: Telnyx::TranscriptDeletedWebhookEvent::Event::OrSymbol,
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
            data: Telnyx::TranscriptDeletedWebhookEvent::Data,
            event: Telnyx::TranscriptDeletedWebhookEvent::Event::TaggedSymbol,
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
              Telnyx::TranscriptDeletedWebhookEvent::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # When the transcript was deleted.
        sig { returns(Time) }
        attr_accessor :deleted_at

        # Transcript segments removed.
        sig { returns(Integer) }
        attr_accessor :segment_count

        sig { returns(String) }
        attr_accessor :session_id

        sig do
          params(
            deleted_at: Time,
            segment_count: Integer,
            session_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # When the transcript was deleted.
          deleted_at:,
          # Transcript segments removed.
          segment_count:,
          session_id:
        )
        end

        sig do
          override.returns(
            { deleted_at: Time, segment_count: Integer, session_id: String }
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
            T.all(Symbol, Telnyx::TranscriptDeletedWebhookEvent::Event)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TRANSCRIPT_DELETED =
          T.let(
            :"transcript.deleted",
            Telnyx::TranscriptDeletedWebhookEvent::Event::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::TranscriptDeletedWebhookEvent::Event::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
