# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#retrieve_reference
    class VoiceSampleRetrieveReferenceResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   The exact reference audio and transcript a voice clone with this model would
      #   use.
      #
      #   @return [Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data, nil]
      optional :data, -> { Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data }

      # @!method initialize(data: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::VoiceSampleRetrieveReferenceResponse} for more details.
      #
      #   Response envelope for a voice sample reference preview.
      #
      #   @param data [Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data] The exact reference audio and transcript a voice clone with this model would use

      # @see Telnyx::Models::VoiceSampleRetrieveReferenceResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute duration_s
        #   Duration of the cut in seconds.
        #
        #   @return [Float, nil]
        optional :duration_s, Float

        # @!attribute model_id
        #   Target model.
        #
        #   @return [String, nil]
        optional :model_id, String

        # @!attribute provider
        #   Provider of the target model.
        #
        #   @return [String, nil]
        optional :provider, String

        # @!attribute record_type
        #   Identifies the resource type.
        #
        #   @return [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType, nil]
        optional :record_type, enum: -> { Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType }

        # @!attribute ref_text
        #   Transcript the clone would use: the sample's own `ref_text` when the cut keeps
        #   the whole sample, otherwise an automatic transcript of the cut. Empty for models
        #   that do not use a transcript, or when automatic transcription is needed but
        #   unavailable in this region.
        #
        #   @return [String, nil]
        optional :ref_text, String

        # @!attribute voice_sample_id
        #   UUID of the voice sample.
        #
        #   @return [String, nil]
        optional :voice_sample_id, String

        # @!method initialize(duration_s: nil, model_id: nil, provider: nil, record_type: nil, ref_text: nil, voice_sample_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data} for more details.
        #
        #   The exact reference audio and transcript a voice clone with this model would
        #   use.
        #
        #   @param duration_s [Float] Duration of the cut in seconds.
        #
        #   @param model_id [String] Target model.
        #
        #   @param provider [String] Provider of the target model.
        #
        #   @param record_type [Symbol, Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data::RecordType] Identifies the resource type.
        #
        #   @param ref_text [String] Transcript the clone would use: the sample's own `ref_text` when the cut keeps t
        #
        #   @param voice_sample_id [String] UUID of the voice sample.

        # Identifies the resource type.
        #
        # @see Telnyx::Models::VoiceSampleRetrieveReferenceResponse::Data#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          VOICE_SAMPLE_REFERENCE = :voice_sample_reference

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
