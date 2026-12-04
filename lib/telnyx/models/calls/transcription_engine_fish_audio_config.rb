# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class TranscriptionEngineFishAudioConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute keyterms
        #   Key terms to boost during recognition, such as product names or acronyms. At
        #   most 12 terms of at most 32 bytes each (UTF-8); more terms, or a longer term,
        #   return 422.
        #
        #   @return [Array<String>, nil]
        optional :keyterms, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute language
        #   The language of the audio to be transcribed: `auto` (the default, also applied
        #   when `language` is omitted) or one of `ar`, `cs`, `da`, `de`, `el`, `en`, `es`,
        #   `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`,
        #   `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`. A regional tag is reduced
        #   to its base code (`en-US` becomes `en`, `es-ES` becomes `es`), and `fil` or
        #   `fil-PH` becomes `tl`. Any other value returns 422. Fish Audio detects the
        #   language of each turn and takes no language hint, so a code does not change
        #   recognition.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute transcription_engine
        #   Engine identifier for Fish Audio transcription service
        #
        #   @return [Symbol, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine, nil]
        optional :transcription_engine,
                 enum: -> { Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine }

        # @!attribute transcription_model
        #   The model to use for transcription. `fish/transcribe-stream-2` is a
        #   vendor-hosted streaming model that delivers transcripts per turn of speech.
        #
        #   @return [Symbol, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel, nil]
        optional :transcription_model,
                 enum: -> { Telnyx::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel }

        # @!method initialize(keyterms: nil, language: nil, transcription_engine: nil, transcription_model: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig} for more details.
        #
        #   @param keyterms [Array<String>] Key terms to boost during recognition, such as product names or acronyms. At mos
        #
        #   @param language [String] The language of the audio to be transcribed: `auto` (the default, also applied w
        #
        #   @param transcription_engine [Symbol, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig::TranscriptionEngine] Engine identifier for Fish Audio transcription service
        #
        #   @param transcription_model [Symbol, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig::TranscriptionModel] The model to use for transcription. `fish/transcribe-stream-2` is a vendor-hoste

        # Engine identifier for Fish Audio transcription service
        #
        # @see Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig#transcription_engine
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          FISH_AUDIO = :FishAudio

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The model to use for transcription. `fish/transcribe-stream-2` is a
        # vendor-hosted streaming model that delivers transcripts per turn of speech.
        #
        # @see Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig#transcription_model
        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          FISH_TRANSCRIBE_STREAM_2 = :"fish/transcribe-stream-2"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
