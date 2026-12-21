# typed: strong

module Telnyx
  module Models
    class VoiceSampleData < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::VoiceSampleData, Telnyx::Internal::AnyHash)
        end

      # Unique identifier for the voice sample.
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # Timestamp when the voice sample was created.
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # Duration of the stored audio in seconds (at most 60).
      sig { returns(T.nilable(Float)) }
      attr_reader :duration_s

      sig { params(duration_s: Float).void }
      attr_writer :duration_s

      # ISO 639-1 language code of the voice sample.
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # Name of the voice sample.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Identifies the resource type.
      sig do
        returns(T.nilable(Telnyx::VoiceSampleData::RecordType::TaggedSymbol))
      end
      attr_reader :record_type

      sig do
        params(record_type: Telnyx::VoiceSampleData::RecordType::OrSymbol).void
      end
      attr_writer :record_type

      # User-supplied transcript of the full sample, if any.
      sig { returns(T.nilable(String)) }
      attr_accessor :ref_text

      # Stored audio size in bytes.
      sig { returns(T.nilable(Integer)) }
      attr_reader :size

      sig { params(size: Integer).void }
      attr_writer :size

      # How the sample was created: `upload` for an uploaded recording, or `clone` when
      # rebuilt from a voice clone's stored copy (often only 10 seconds).
      sig { returns(T.nilable(Telnyx::VoiceSampleData::Source::TaggedSymbol)) }
      attr_reader :source

      sig { params(source: Telnyx::VoiceSampleData::Source::OrSymbol).void }
      attr_writer :source

      # Timestamp when the voice sample was last updated.
      sig { returns(T.nilable(Time)) }
      attr_reader :updated_at

      sig { params(updated_at: Time).void }
      attr_writer :updated_at

      # A reusable reference recording for voice cloning.
      sig do
        params(
          id: String,
          created_at: Time,
          duration_s: Float,
          language: String,
          name: String,
          record_type: Telnyx::VoiceSampleData::RecordType::OrSymbol,
          ref_text: T.nilable(String),
          size: Integer,
          source: Telnyx::VoiceSampleData::Source::OrSymbol,
          updated_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique identifier for the voice sample.
        id: nil,
        # Timestamp when the voice sample was created.
        created_at: nil,
        # Duration of the stored audio in seconds (at most 60).
        duration_s: nil,
        # ISO 639-1 language code of the voice sample.
        language: nil,
        # Name of the voice sample.
        name: nil,
        # Identifies the resource type.
        record_type: nil,
        # User-supplied transcript of the full sample, if any.
        ref_text: nil,
        # Stored audio size in bytes.
        size: nil,
        # How the sample was created: `upload` for an uploaded recording, or `clone` when
        # rebuilt from a voice clone's stored copy (often only 10 seconds).
        source: nil,
        # Timestamp when the voice sample was last updated.
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            duration_s: Float,
            language: String,
            name: String,
            record_type: Telnyx::VoiceSampleData::RecordType::TaggedSymbol,
            ref_text: T.nilable(String),
            size: Integer,
            source: Telnyx::VoiceSampleData::Source::TaggedSymbol,
            updated_at: Time
          }
        )
      end
      def to_hash
      end

      # Identifies the resource type.
      module RecordType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::VoiceSampleData::RecordType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        VOICE_SAMPLE =
          T.let(
            :voice_sample,
            Telnyx::VoiceSampleData::RecordType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::VoiceSampleData::RecordType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # How the sample was created: `upload` for an uploaded recording, or `clone` when
      # rebuilt from a voice clone's stored copy (often only 10 seconds).
      module Source
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::VoiceSampleData::Source) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        UPLOAD = T.let(:upload, Telnyx::VoiceSampleData::Source::TaggedSymbol)
        CLONE = T.let(:clone, Telnyx::VoiceSampleData::Source::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::VoiceSampleData::Source::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
