# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#list
    class VoiceSampleData < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #   Unique identifier for the voice sample.
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute created_at
      #   Timestamp when the voice sample was created.
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute duration_s
      #   Duration of the stored audio in seconds (at most 60).
      #
      #   @return [Float, nil]
      optional :duration_s, Float

      # @!attribute language
      #   ISO 639-1 language code of the voice sample.
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute name
      #   Name of the voice sample.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute record_type
      #   Identifies the resource type.
      #
      #   @return [Symbol, Telnyx::Models::VoiceSampleData::RecordType, nil]
      optional :record_type, enum: -> { Telnyx::VoiceSampleData::RecordType }

      # @!attribute ref_text
      #   User-supplied transcript of the full sample, if any.
      #
      #   @return [String, nil]
      optional :ref_text, String, nil?: true

      # @!attribute size
      #   Stored audio size in bytes.
      #
      #   @return [Integer, nil]
      optional :size, Integer

      # @!attribute source
      #   How the sample was created: `upload` for an uploaded recording, or `clone` when
      #   rebuilt from a voice clone's stored copy (often only 10 seconds).
      #
      #   @return [Symbol, Telnyx::Models::VoiceSampleData::Source, nil]
      optional :source, enum: -> { Telnyx::VoiceSampleData::Source }

      # @!attribute updated_at
      #   Timestamp when the voice sample was last updated.
      #
      #   @return [Time, nil]
      optional :updated_at, Time

      # @!method initialize(id: nil, created_at: nil, duration_s: nil, language: nil, name: nil, record_type: nil, ref_text: nil, size: nil, source: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceSampleData} for more details.
      #
      #   A reusable reference recording for voice cloning.
      #
      #   @param id [String] Unique identifier for the voice sample.
      #
      #   @param created_at [Time] Timestamp when the voice sample was created.
      #
      #   @param duration_s [Float] Duration of the stored audio in seconds (at most 60).
      #
      #   @param language [String] ISO 639-1 language code of the voice sample.
      #
      #   @param name [String] Name of the voice sample.
      #
      #   @param record_type [Symbol, Telnyx::Models::VoiceSampleData::RecordType] Identifies the resource type.
      #
      #   @param ref_text [String, nil] User-supplied transcript of the full sample, if any.
      #
      #   @param size [Integer] Stored audio size in bytes.
      #
      #   @param source [Symbol, Telnyx::Models::VoiceSampleData::Source] How the sample was created: `upload` for an uploaded recording, or `clone` when
      #
      #   @param updated_at [Time] Timestamp when the voice sample was last updated.

      # Identifies the resource type.
      #
      # @see Telnyx::Models::VoiceSampleData#record_type
      module RecordType
        extend Telnyx::Internal::Type::Enum

        VOICE_SAMPLE = :voice_sample

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # How the sample was created: `upload` for an uploaded recording, or `clone` when
      # rebuilt from a voice clone's stored copy (often only 10 seconds).
      #
      # @see Telnyx::Models::VoiceSampleData#source
      module Source
        extend Telnyx::Internal::Type::Enum

        UPLOAD = :upload
        CLONE = :clone

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
