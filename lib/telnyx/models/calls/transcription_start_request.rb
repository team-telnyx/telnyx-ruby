# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class TranscriptionStartRequest < Telnyx::Internal::Type::BaseModel
        # @!attribute client_state
        #   Use this field to add state to every subsequent webhook. It must be a valid
        #   Base-64 encoded string.
        #
        #   @return [String, nil]
        optional :client_state, String

        # @!attribute command_id
        #   Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #   the same `command_id` for the same `call_control_id`.
        #
        #   @return [String, nil]
        optional :command_id, String

        # @!attribute transcription_engine
        #   Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        #   `Telnyx` are supported for backward compatibility. Any other name is the unique
        #   name of a community-registered STT engine, called with the key in
        #   `transcription_engine_config.api_key_ref` — see
        #   [Community STT engines](/docs/voice/stt/community-engines).
        #
        #   @return [Symbol, String, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine, nil]
        optional :transcription_engine,
                 union: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine }

        # @!attribute transcription_engine_config
        #   Engine-specific settings. For a built-in engine, the object matching
        #   `transcription_engine`. For a community engine, its settings: the required
        #   `api_key_ref`, and an optional `transcription_model`, `language` and
        #   `interim_results`.
        #
        #   @return [Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig, nil]
        optional :transcription_engine_config,
                 union: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig }

        # @!attribute transcription_tracks
        #   Indicates which leg of the call will be transcribed. Use `inbound` for the leg
        #   that requested the transcription, `outbound` for the other leg, and `both` for
        #   both legs of the call. Will default to `inbound`.
        #
        #   @return [String, nil]
        optional :transcription_tracks, String

        # @!method initialize(client_state: nil, command_id: nil, transcription_engine: nil, transcription_engine_config: nil, transcription_tracks: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::TranscriptionStartRequest} for more details.
        #
        #   @param client_state [String] Use this field to add state to every subsequent webhook. It must be a valid Base
        #
        #   @param command_id [String] Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #
        #   @param transcription_engine [Symbol, String, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine] Engine to use for speech recognition. Legacy values `A` - `Google`, `B` - `Telny
        #
        #   @param transcription_engine_config [Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig] Engine-specific settings. For a built-in engine, the object matching `transcript
        #
        #   @param transcription_tracks [String] Indicates which leg of the call will be transcribed. Use `inbound` for the leg t

        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. Any other name is the unique
        # name of a community-registered STT engine, called with the key in
        # `transcription_engine_config.api_key_ref` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        #
        # @see Telnyx::Models::Calls::TranscriptionStartRequest#transcription_engine
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Union

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::GOOGLE }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::TELNYX }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::DEEPGRAM }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::AZURE }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::X_AI }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::ASSEMBLY_AI }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::SPEECHMATICS }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::SONIOX }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::PARAKEET }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::HUMAIN }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::RESON8 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::COHERE }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::A }

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::B }

          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol, String) }
          end

          # @!group

          GOOGLE = :Google
          TELNYX = :Telnyx
          DEEPGRAM = :Deepgram
          AZURE = :Azure
          X_AI = :xAI
          ASSEMBLY_AI = :AssemblyAI
          SPEECHMATICS = :Speechmatics
          SONIOX = :Soniox
          PARAKEET = :Parakeet
          HUMAIN = :Humain
          RESON8 = :Reson8
          COHERE = :Cohere
          A = :A
          B = :B

          # @!endgroup
        end

        # Engine-specific settings. For a built-in engine, the object matching
        # `transcription_engine`. For a community engine, its settings: the required
        # `api_key_ref`, and an optional `transcription_model`, `language` and
        # `interim_results`.
        #
        # @see Telnyx::Models::Calls::TranscriptionStartRequest#transcription_engine_config
        module TranscriptionEngineConfig
          extend Telnyx::Internal::Type::Union

          variant -> { Telnyx::Calls::TranscriptionEngineGoogleConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineTelnyxConfig }

          variant -> { Telnyx::Calls::DeepgramNova2Config }

          # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary) and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
          variant -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig }

          variant -> { Telnyx::Calls::DeepgramNova3Config }

          # Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
          variant -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig }

          # Deepgram Flux (English), a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
          variant -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig }

          # Deepgram Flux multilingual, a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
          variant -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAzureConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineXaiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAssemblyaiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineSonioxConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineParakeetConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineHumainConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineReson8Config }

          variant -> { Telnyx::Calls::TranscriptionEngineCohereConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineBConfig }

          # Settings for a community STT engine, used with the engine's name in `transcription_engine` (any name that is not a built-in engine). See [Community STT engines](/docs/voice/stt/community-engines).
          variant -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig }

          class DeepgramNova2SpecialtyConfig < Telnyx::Internal::Type::BaseModel
            # @!attribute transcription_engine
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine]
            required :transcription_engine,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine }

            # @!attribute transcription_model
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel]
            required :transcription_model,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel }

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
            #   {Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig}
            #   for more details.
            #
            #   Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
            #   and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
            #
            #   @param transcription_engine [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine]
            #
            #   @param transcription_model [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel]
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

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig#transcription_engine
            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM = :Deepgram

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig#transcription_model
            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM_NOVA_2_MEDICAL = :"deepgram/nova-2-medical"
              DEEPGRAM_NOVA_2_PHONECALL = :"deepgram/nova-2-phonecall"

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class DeepgramNova3MedicalConfig < Telnyx::Internal::Type::BaseModel
            # @!attribute transcription_engine
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine]
            required :transcription_engine,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine }

            # @!attribute transcription_model
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel]
            required :transcription_model,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel }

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

            # @!method initialize(transcription_engine:, transcription_model:, interim_results: nil, keyterms: nil, keywords_boosting: nil, language: nil, smart_format: nil, utterance_end_ms: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig}
            #   for more details.
            #
            #   Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
            #
            #   @param transcription_engine [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine]
            #
            #   @param transcription_model [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel]
            #
            #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
            #
            #   @param keyterms [Array<String>] Keyterm prompting. Up to 100 domain-specific terms or brand names to bias recogn
            #
            #   @param keywords_boosting [Hash{Symbol=>Float}] Keywords and their respective intensifiers (boosting values) to improve transcri
            #
            #   @param language [Symbol, Telnyx::Models::Calls::DeepgramEnglishTranscriptionLanguage] Language to transcribe. Deepgram's medical and phonecall models support English
            #
            #   @param smart_format [Boolean] Enable Deepgram's smart formatting (capitalization, punctuation, and digit norma
            #
            #   @param utterance_end_ms [Integer] Number of milliseconds of silence to consider an utterance ended. Ranges from 0

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig#transcription_engine
            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM = :Deepgram

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig#transcription_model
            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM_NOVA_3_MEDICAL = :"deepgram/nova-3-medical"

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class DeepgramFluxConfig < Telnyx::Internal::Type::BaseModel
            # @!attribute transcription_engine
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine]
            required :transcription_engine,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine }

            # @!attribute transcription_model
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel]
            required :transcription_model,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel }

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
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language, nil]
            optional :language,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language }

            # @!method initialize(transcription_engine:, transcription_model:, interim_results: nil, keyterms: nil, language: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig}
            #   for more details.
            #
            #   Deepgram Flux (English), a conversational speech recognition model with built-in
            #   end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
            #   `keywords_boosting` do not apply to Flux.
            #
            #   @param transcription_engine [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine]
            #
            #   @param transcription_model [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel]
            #
            #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
            #
            #   @param keyterms [Array<String>] Keyterm prompting. Up to 100 domain-specific terms or brand names to bias recogn
            #
            #   @param language [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language] Language to transcribe. `deepgram/flux` supports English only.

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig#transcription_engine
            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM = :Deepgram

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig#transcription_model
            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM_FLUX = :"deepgram/flux"

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Language to transcribe. `deepgram/flux` supports English only.
            #
            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig#language
            module Language
              extend Telnyx::Internal::Type::Enum

              EN = :en

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class DeepgramFluxMultiConfig < Telnyx::Internal::Type::BaseModel
            # @!attribute transcription_engine
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine]
            required :transcription_engine,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine }

            # @!attribute transcription_model
            #
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel]
            required :transcription_model,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel }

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
            #   @return [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language, nil]
            optional :language,
                     enum: -> { Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language }

            # @!method initialize(transcription_engine:, transcription_model:, interim_results: nil, keyterms: nil, language: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig}
            #   for more details.
            #
            #   Deepgram Flux multilingual, a conversational speech recognition model with
            #   built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
            #   `keywords_boosting` do not apply to Flux.
            #
            #   @param transcription_engine [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine]
            #
            #   @param transcription_model [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel]
            #
            #   @param interim_results [Boolean] Whether to send also interim results. If set to false, only final results will b
            #
            #   @param keyterms [Array<String>] Keyterm prompting. Up to 100 domain-specific terms or brand names to bias recogn
            #
            #   @param language [Symbol, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language] Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig#transcription_engine
            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM = :Deepgram

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig#transcription_model
            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              DEEPGRAM_FLUX_MULTI = :"deepgram/flux-multi"

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
            # detect the language.
            #
            # @see Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig#language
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

          class TranscriptionEngineCommunityConfig < Telnyx::Internal::Type::BaseModel
            # @!attribute api_key_ref
            #   The identifier of the
            #   [integration secret](/api-reference/integration-secrets/create-a-secret) in your
            #   organization that holds the key the engine expects. The engine is called with
            #   your own key: Telnyx holds none for it.
            #
            #   @return [String]
            required :api_key_ref, String

            # @!attribute interim_results
            #   Whether to send interim (non-final) transcription results in addition to final
            #   ones.
            #
            #   @return [Boolean, nil]
            optional :interim_results, Telnyx::Internal::Type::Boolean

            # @!attribute language
            #   The language of the audio to be transcribed. Unlike the built-in engines, this
            #   isn't checked against a fixed list: it is passed through to the registered
            #   engine, which accepts the languages its selected model lists. `auto` resolves to
            #   that model's language when it lists only one.
            #
            #   @return [String, nil]
            optional :language, String

            # @!attribute transcription_model
            #   One of the community engine's own models, as listed in its `models`. Without it,
            #   the engine's default model is used.
            #
            #   @return [String, nil]
            optional :transcription_model, String

            # @!method initialize(api_key_ref:, interim_results: nil, language: nil, transcription_model: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig}
            #   for more details.
            #
            #   Settings for a community STT engine, used with the engine's name in
            #   `transcription_engine` (any name that is not a built-in engine). See
            #   [Community STT engines](/docs/voice/stt/community-engines).
            #
            #   @param api_key_ref [String] The identifier of the [integration secret](/api-reference/integration-secrets/cr
            #
            #   @param interim_results [Boolean] Whether to send interim (non-final) transcription results in addition to final o
            #
            #   @param language [String] The language of the audio to be transcribed. Unlike the built-in engines, this i
            #
            #   @param transcription_model [String] One of the community engine's own models, as listed in its `models`. Without it,
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig)]
        end
      end
    end
  end
end
