# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class DeepgramNova2SpecialtyConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute transcription_engine
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine]
        required :transcription_engine,
                 enum: -> { Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine }

        # @!attribute transcription_model
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel]
        required :transcription_model,
                 enum: -> { Telnyx::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel }

        # @!attribute hints
        #   Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
        #   toward. For weighted biasing, use `keywords_boosting` instead. Supported on
        #   Nova-2 models only (`deepgram/nova-2`, `deepgram/nova-2-medical`,
        #   `deepgram/nova-2-phonecall`); use `keyterms` on Nova-3 and Flux.
        #
        #   @return [Array<String>, nil]
        optional :hints, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute interim_results
        #   Whether to send also interim results. If set to false, only final results will
        #   be sent.
        #
        #   @return [Boolean, nil]
        optional :interim_results, Telnyx::Internal::Type::Boolean

        # @!attribute keywords_boosting
        #   Keywords and their respective intensifiers (boosting values) to improve
        #   transcription accuracy for specific words or phrases. The intensifier should be
        #   a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
        #
        #   @return [Hash{Symbol=>Float}, nil]
        optional :keywords_boosting, Telnyx::Internal::Type::HashOf[Float]

        # @!attribute language
        #   Language to transcribe. Deepgram's medical and phonecall models support English
        #   only.
        #
        #   @return [Symbol, Telnyx::Models::Calls::DeepgramEnglishTranscriptionLanguage, nil]
        optional :language, enum: -> { Telnyx::Calls::DeepgramEnglishTranscriptionLanguage }

        # @!attribute smart_format
        #   Enable Deepgram's smart formatting (capitalization, punctuation, and digit
        #   normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
        #   underlying default of `false` — omit the field to get a smart-formatted
        #   transcript, or set it to `false` to receive the raw lowercase transcript without
        #   punctuation.
        #
        #   @return [Boolean, nil]
        optional :smart_format, Telnyx::Internal::Type::Boolean

        # @!attribute utterance_end_ms
        #   Number of milliseconds of silence to consider an utterance ended. Ranges from 0
        #   to 5000 ms.
        #
        #   @return [Integer, nil]
        optional :utterance_end_ms, Integer

        # @!method initialize(transcription_engine:, transcription_model:, hints: nil, interim_results: nil, keywords_boosting: nil, language: nil, smart_format: nil, utterance_end_ms: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig} for more details.
        #
        #   Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
        #   and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
        #
        #   @param transcription_engine [Symbol, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig::TranscriptionEngine]
        #
        #   @param transcription_model [Symbol, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig::TranscriptionModel]
        #
        #   @param hints [Array<String>] Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
        #
        #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
        #
        #   @param keywords_boosting [Hash{Symbol=>Float}] Keywords and their respective intensifiers (boosting values) to improve transcri
        #
        #   @param language [Symbol, Telnyx::Models::Calls::DeepgramEnglishTranscriptionLanguage] Language to transcribe. Deepgram's medical and phonecall models support English
        #
        #   @param smart_format [Boolean] Enable Deepgram's smart formatting (capitalization, punctuation, and digit norma
        #
        #   @param utterance_end_ms [Integer] Number of milliseconds of silence to consider an utterance ended. Ranges from 0

        # @see Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig#transcription_engine
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM = :Deepgram

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig#transcription_model
        module TranscriptionModel
          extend Telnyx::Internal::Type::Enum

          DEEPGRAM_NOVA_2_MEDICAL = :"deepgram/nova-2-medical"
          DEEPGRAM_NOVA_2_PHONECALL = :"deepgram/nova-2-phonecall"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
