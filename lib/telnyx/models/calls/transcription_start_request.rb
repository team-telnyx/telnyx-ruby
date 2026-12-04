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
        #   @return [Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::DeepgramFluxConfig, Telnyx::Models::Calls::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionEngineCommunityConfig, nil]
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
        #   @param transcription_engine_config [Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::DeepgramFluxConfig, Telnyx::Models::Calls::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionEngineCommunityConfig] Engine-specific settings. For a built-in engine, the object matching `transcript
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

          variant const: -> { Telnyx::Models::Calls::TranscriptionStartRequest::TranscriptionEngine::FISH_AUDIO }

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
          FISH_AUDIO = :FishAudio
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
          variant -> { Telnyx::Calls::DeepgramNova2SpecialtyConfig }

          variant -> { Telnyx::Calls::DeepgramNova3Config }

          # Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
          variant -> { Telnyx::Calls::DeepgramNova3MedicalConfig }

          # Deepgram Flux (English), a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
          variant -> { Telnyx::Calls::DeepgramFluxConfig }

          # Deepgram Flux multilingual, a conversational speech recognition model with built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and `keywords_boosting` do not apply to Flux.
          variant -> { Telnyx::Calls::DeepgramFluxMultiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAzureConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineXaiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAssemblyaiConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineSonioxConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineParakeetConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineHumainConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineReson8Config }

          variant -> { Telnyx::Calls::TranscriptionEngineFishAudioConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineCohereConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineAConfig }

          variant -> { Telnyx::Calls::TranscriptionEngineBConfig }

          # Settings for a community STT engine, used with the engine's name in `transcription_engine` (any name that is not a built-in engine). See [Community STT engines](/docs/voice/stt/community-engines).
          variant -> { Telnyx::Calls::TranscriptionEngineCommunityConfig }

          # @!method self.variants
          #   @return [Array(Telnyx::Models::Calls::TranscriptionEngineGoogleConfig, Telnyx::Models::Calls::TranscriptionEngineTelnyxConfig, Telnyx::Models::Calls::DeepgramNova2Config, Telnyx::Models::Calls::DeepgramNova2SpecialtyConfig, Telnyx::Models::Calls::DeepgramNova3Config, Telnyx::Models::Calls::DeepgramNova3MedicalConfig, Telnyx::Models::Calls::DeepgramFluxConfig, Telnyx::Models::Calls::DeepgramFluxMultiConfig, Telnyx::Models::Calls::TranscriptionEngineAzureConfig, Telnyx::Models::Calls::TranscriptionEngineXaiConfig, Telnyx::Models::Calls::TranscriptionEngineAssemblyaiConfig, Telnyx::Models::Calls::TranscriptionEngineSpeechmaticsConfig, Telnyx::Models::Calls::TranscriptionEngineSonioxConfig, Telnyx::Models::Calls::TranscriptionEngineParakeetConfig, Telnyx::Models::Calls::TranscriptionEngineHumainConfig, Telnyx::Models::Calls::TranscriptionEngineReson8Config, Telnyx::Models::Calls::TranscriptionEngineFishAudioConfig, Telnyx::Models::Calls::TranscriptionEngineCohereConfig, Telnyx::Models::Calls::TranscriptionEngineAConfig, Telnyx::Models::Calls::TranscriptionEngineBConfig, Telnyx::Models::Calls::TranscriptionEngineCommunityConfig)]
        end
      end
    end
  end
end
