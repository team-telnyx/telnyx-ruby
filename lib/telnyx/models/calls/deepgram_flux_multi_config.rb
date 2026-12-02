# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class DeepgramFluxMultiConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute transcription_engine
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::TranscriptionEngine]
        required :transcription_engine, enum: -> { Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionEngine }

        # @!attribute transcription_model
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::TranscriptionModel]
        required :transcription_model, enum: -> { Telnyx::Calls::DeepgramFluxMultiConfig::TranscriptionModel }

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
        #   Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
        #   detect the language.
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::Language, nil]
        optional :language, enum: -> { Telnyx::Calls::DeepgramFluxMultiConfig::Language }

        # @!method initialize(transcription_engine:, transcription_model:, interim_results: nil, keyterms: nil, language: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::DeepgramFluxMultiConfig} for more details.
        #
        #   Deepgram Flux multilingual, a conversational speech recognition model with
        #   built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
        #   `keywords_boosting` do not apply to Flux.
        #
        #   @param transcription_engine [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::TranscriptionEngine]
        #
        #   @param transcription_model [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::TranscriptionModel]
        #
        #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
        #
        #   @param keyterms [Array<String>] Keyterm prompting. Up to 100 domain-specific terms or brand names to bias recogn
        #
        #   @param language [Symbol, Telnyx::Models::Calls::DeepgramFluxMultiConfig::Language] Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux

        # @see Telnyx::Models::Calls::DeepgramFluxMultiConfig#transcription_engine
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM = :Deepgram

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::Calls::DeepgramFluxMultiConfig#transcription_model
        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM_FLUX_MULTI = :"deepgram/flux-multi"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
        # detect the language.
        #
        # @see Telnyx::Models::Calls::DeepgramFluxMultiConfig#language
        module Language
          extend Telnyx::Internal::Type::Enum

          EN = :en
          ES = :es
          FR = :fr
          DE = :de
          HI = :hi
          RU = :ru
          PT = :pt
          JA = :ja
          IT = :it
          NL = :nl
          AUTO = :auto

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
