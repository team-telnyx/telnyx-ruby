# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class DeepgramFluxConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute transcription_engine
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::TranscriptionEngine]
        required :transcription_engine, enum: -> { Telnyx::Calls::DeepgramFluxConfig::TranscriptionEngine }

        # @!attribute transcription_model
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::TranscriptionModel]
        required :transcription_model, enum: -> { Telnyx::Calls::DeepgramFluxConfig::TranscriptionModel }

        # @!attribute interim_results
        #   Whether to send also interim results. If set to false, only final results will
        #   be sent.
        #
        #   @return [Boolean, nil]
        optional :interim_results, Telnyx::Internal::Type::Boolean

        # @!attribute keyterms
        #   Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
        #   recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
        #   `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
        #   on Nova-2.
        #
        #   @return [Array<String>, nil]
        optional :keyterms, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute language
        #   Language to transcribe. `deepgram/flux` supports English only.
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::Language, nil]
        optional :language, enum: -> { Telnyx::Calls::DeepgramFluxConfig::Language }

        # @!method initialize(transcription_engine:, transcription_model:, interim_results: nil, keyterms: nil, language: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::DeepgramFluxConfig} for more details.
        #
        #   Deepgram Flux (English), a conversational speech recognition model with built-in
        #   end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
        #   `keywords_boosting` do not apply to Flux.
        #
        #   @param transcription_engine [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::TranscriptionEngine]
        #
        #   @param transcription_model [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::TranscriptionModel]
        #
        #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
        #
        #   @param keyterms [Array<String>] Keyterm prompting. Up to 100 domain-specific terms or brand names to bias recogn
        #
        #   @param language [Symbol, Telnyx::Models::Calls::DeepgramFluxConfig::Language] Language to transcribe. `deepgram/flux` supports English only.

        # @see Telnyx::Models::Calls::DeepgramFluxConfig#transcription_engine
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM = :Deepgram

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::Calls::DeepgramFluxConfig#transcription_model
        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM_FLUX = :"deepgram/flux"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Language to transcribe. `deepgram/flux` supports English only.
        #
        # @see Telnyx::Models::Calls::DeepgramFluxConfig#language
        module Language
          extend Telnyx::Internal::Type::Enum

          EN = :en

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
