# typed: strong

module Telnyx
  module Models
    module Calls
      class TranscriptionStartRequest < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::TranscriptionStartRequest,
              Telnyx::Internal::AnyHash
            )
          end

        # Use this field to add state to every subsequent webhook. It must be a valid
        # Base-64 encoded string.
        sig { returns(T.nilable(String)) }
        attr_reader :client_state

        sig { params(client_state: String).void }
        attr_writer :client_state

        # Use this field to avoid duplicate commands. Telnyx will ignore any command with
        # the same `command_id` for the same `call_control_id`.
        sig { returns(T.nilable(String)) }
        attr_reader :command_id

        sig { params(command_id: String).void }
        attr_writer :command_id

        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. Any other name is the unique
        # name of a community-registered STT engine, called with the key in
        # `transcription_engine_config.api_key_ref` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::OrSymbol,
                String
              )
            )
          )
        end
        attr_reader :transcription_engine

        sig do
          params(
            transcription_engine:
              T.any(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::OrSymbol,
                String
              )
          ).void
        end
        attr_writer :transcription_engine

        # Engine-specific settings. For a built-in engine, the object matching
        # `transcription_engine`. For a community engine, its settings: the required
        # `api_key_ref`, and an optional `transcription_model`, `language` and
        # `interim_results`.
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::Calls::TranscriptionEngineGoogleConfig,
                Telnyx::Calls::TranscriptionEngineTelnyxConfig,
                Telnyx::Calls::DeepgramNova2Config,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig,
                Telnyx::Calls::DeepgramNova3Config,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig,
                Telnyx::Calls::TranscriptionEngineAzureConfig,
                Telnyx::Calls::TranscriptionEngineXaiConfig,
                Telnyx::Calls::TranscriptionEngineAssemblyaiConfig,
                Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig,
                Telnyx::Calls::TranscriptionEngineSonioxConfig,
                Telnyx::Calls::TranscriptionEngineParakeetConfig,
                Telnyx::Calls::TranscriptionEngineHumainConfig,
                Telnyx::Calls::TranscriptionEngineReson8Config,
                Telnyx::Calls::TranscriptionEngineCohereConfig,
                Telnyx::Calls::TranscriptionEngineAConfig,
                Telnyx::Calls::TranscriptionEngineBConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig
              )
            )
          )
        end
        attr_reader :transcription_engine_config

        sig do
          params(
            transcription_engine_config:
              T.any(
                Telnyx::Calls::TranscriptionEngineGoogleConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineTelnyxConfig::OrHash,
                Telnyx::Calls::DeepgramNova2Config::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::OrHash,
                Telnyx::Calls::DeepgramNova3Config::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAzureConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineXaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAssemblyaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSonioxConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineParakeetConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineHumainConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineReson8Config::OrHash,
                Telnyx::Calls::TranscriptionEngineCohereConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineBConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig::OrHash
              )
          ).void
        end
        attr_writer :transcription_engine_config

        # Indicates which leg of the call will be transcribed. Use `inbound` for the leg
        # that requested the transcription, `outbound` for the other leg, and `both` for
        # both legs of the call. Will default to `inbound`.
        sig { returns(T.nilable(String)) }
        attr_reader :transcription_tracks

        sig { params(transcription_tracks: String).void }
        attr_writer :transcription_tracks

        sig do
          params(
            client_state: String,
            command_id: String,
            transcription_engine:
              T.any(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::OrSymbol,
                String
              ),
            transcription_engine_config:
              T.any(
                Telnyx::Calls::TranscriptionEngineGoogleConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineTelnyxConfig::OrHash,
                Telnyx::Calls::DeepgramNova2Config::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::OrHash,
                Telnyx::Calls::DeepgramNova3Config::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAzureConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineXaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAssemblyaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSonioxConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineParakeetConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineHumainConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineReson8Config::OrHash,
                Telnyx::Calls::TranscriptionEngineCohereConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineBConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig::OrHash
              ),
            transcription_tracks: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
          # `Telnyx` are supported for backward compatibility. Any other name is the unique
          # name of a community-registered STT engine, called with the key in
          # `transcription_engine_config.api_key_ref` — see
          # [Community STT engines](/docs/voice/stt/community-engines).
          transcription_engine: nil,
          # Engine-specific settings. For a built-in engine, the object matching
          # `transcription_engine`. For a community engine, its settings: the required
          # `api_key_ref`, and an optional `transcription_model`, `language` and
          # `interim_results`.
          transcription_engine_config: nil,
          # Indicates which leg of the call will be transcribed. Use `inbound` for the leg
          # that requested the transcription, `outbound` for the other leg, and `both` for
          # both legs of the call. Will default to `inbound`.
          transcription_tracks: nil
        )
        end

        sig do
          override.returns(
            {
              client_state: String,
              command_id: String,
              transcription_engine:
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::OrSymbol,
                  String
                ),
              transcription_engine_config:
                T.any(
                  Telnyx::Calls::TranscriptionEngineGoogleConfig,
                  Telnyx::Calls::TranscriptionEngineTelnyxConfig,
                  Telnyx::Calls::DeepgramNova2Config,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig,
                  Telnyx::Calls::DeepgramNova3Config,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig,
                  Telnyx::Calls::TranscriptionEngineAzureConfig,
                  Telnyx::Calls::TranscriptionEngineXaiConfig,
                  Telnyx::Calls::TranscriptionEngineAssemblyaiConfig,
                  Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig,
                  Telnyx::Calls::TranscriptionEngineSonioxConfig,
                  Telnyx::Calls::TranscriptionEngineParakeetConfig,
                  Telnyx::Calls::TranscriptionEngineHumainConfig,
                  Telnyx::Calls::TranscriptionEngineReson8Config,
                  Telnyx::Calls::TranscriptionEngineCohereConfig,
                  Telnyx::Calls::TranscriptionEngineAConfig,
                  Telnyx::Calls::TranscriptionEngineBConfig,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig
                ),
              transcription_tracks: String
            }
          )
        end
        def to_hash
        end

        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. Any other name is the unique
        # name of a community-registered STT engine, called with the key in
        # `transcription_engine_config.api_key_ref` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol,
                String
              )
            end

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::Variants
              ]
            )
          end
          def self.variants
          end

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          GOOGLE =
            T.let(
              :Google,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          TELNYX =
            T.let(
              :Telnyx,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          AZURE =
            T.let(
              :Azure,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          X_AI =
            T.let(
              :xAI,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          ASSEMBLY_AI =
            T.let(
              :AssemblyAI,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          SPEECHMATICS =
            T.let(
              :Speechmatics,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          SONIOX =
            T.let(
              :Soniox,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          PARAKEET =
            T.let(
              :Parakeet,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          HUMAIN =
            T.let(
              :Humain,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          RESON8 =
            T.let(
              :Reson8,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          COHERE =
            T.let(
              :Cohere,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          A =
            T.let(
              :A,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
          B =
            T.let(
              :B,
              Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::TaggedSymbol
            )
        end

        # Engine-specific settings. For a built-in engine, the object matching
        # `transcription_engine`. For a community engine, its settings: the required
        # `api_key_ref`, and an optional `transcription_model`, `language` and
        # `interim_results`.
        module TranscriptionEngineConfig
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Calls::TranscriptionEngineGoogleConfig,
                Telnyx::Calls::TranscriptionEngineTelnyxConfig,
                Telnyx::Calls::DeepgramNova2Config,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig,
                Telnyx::Calls::DeepgramNova3Config,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig,
                Telnyx::Calls::TranscriptionEngineAzureConfig,
                Telnyx::Calls::TranscriptionEngineXaiConfig,
                Telnyx::Calls::TranscriptionEngineAssemblyaiConfig,
                Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig,
                Telnyx::Calls::TranscriptionEngineSonioxConfig,
                Telnyx::Calls::TranscriptionEngineParakeetConfig,
                Telnyx::Calls::TranscriptionEngineHumainConfig,
                Telnyx::Calls::TranscriptionEngineReson8Config,
                Telnyx::Calls::TranscriptionEngineCohereConfig,
                Telnyx::Calls::TranscriptionEngineAConfig,
                Telnyx::Calls::TranscriptionEngineBConfig,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig
              )
            end

          class DeepgramNova2SpecialtyConfig < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig,
                  Telnyx::Internal::AnyHash
                )
              end

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol
              )
            end
            attr_accessor :transcription_engine

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol
              )
            end
            attr_accessor :transcription_model

            # Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
            # toward. For weighted biasing, use `keywords_boosting` instead. Supported on
            # Nova-2 models only (`deepgram/nova-2`, `deepgram/nova-2-medical`,
            # `deepgram/nova-2-phonecall`); use `keyterms` on Nova-3 and Flux.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :hints

            sig { params(hints: T::Array[String]).void }
            attr_writer :hints

            # Whether to send also interim results. If set to false, only final results will
            # be sent.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :interim_results

            sig { params(interim_results: T::Boolean).void }
            attr_writer :interim_results

            # Keywords and their respective intensifiers (boosting values) to improve
            # transcription accuracy for specific words or phrases. The intensifier should be
            # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
            sig { returns(T.nilable(T::Hash[Symbol, Float])) }
            attr_reader :keywords_boosting

            sig { params(keywords_boosting: T::Hash[Symbol, Float]).void }
            attr_writer :keywords_boosting

            # Language to transcribe. Deepgram's medical and phonecall models support English
            # only.
            sig do
              returns(
                T.nilable(
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
                )
              )
            end
            attr_reader :language

            sig do
              params(
                language:
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
              ).void
            end
            attr_writer :language

            # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
            # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
            # underlying default of `false` — omit the field to get a smart-formatted
            # transcript, or set it to `false` to receive the raw lowercase transcript without
            # punctuation.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :smart_format

            sig { params(smart_format: T::Boolean).void }
            attr_writer :smart_format

            # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
            # to 5000 ms.
            sig { returns(T.nilable(Integer)) }
            attr_reader :utterance_end_ms

            sig { params(utterance_end_ms: Integer).void }
            attr_writer :utterance_end_ms

            # Deepgram Nova-2 specialty models: `deepgram/nova-2-medical` (medical vocabulary)
            # and `deepgram/nova-2-phonecall` (low-bandwidth phone audio). English only.
            sig do
              params(
                transcription_engine:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol,
                transcription_model:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol,
                hints: T::Array[String],
                interim_results: T::Boolean,
                keywords_boosting: T::Hash[Symbol, Float],
                language:
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
                smart_format: T::Boolean,
                utterance_end_ms: Integer
              ).returns(T.attached_class)
            end
            def self.new(
              transcription_engine:,
              transcription_model:,
              # Nova-2 keyword biasing without intensifiers. Up to 100 terms to bias recognition
              # toward. For weighted biasing, use `keywords_boosting` instead. Supported on
              # Nova-2 models only (`deepgram/nova-2`, `deepgram/nova-2-medical`,
              # `deepgram/nova-2-phonecall`); use `keyterms` on Nova-3 and Flux.
              hints: nil,
              # Whether to send also interim results. If set to false, only final results will
              # be sent.
              interim_results: nil,
              # Keywords and their respective intensifiers (boosting values) to improve
              # transcription accuracy for specific words or phrases. The intensifier should be
              # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
              keywords_boosting: nil,
              # Language to transcribe. Deepgram's medical and phonecall models support English
              # only.
              language: nil,
              # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
              # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
              # underlying default of `false` — omit the field to get a smart-formatted
              # transcript, or set it to `false` to receive the raw lowercase transcript without
              # punctuation.
              smart_format: nil,
              # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
              # to 5000 ms.
              utterance_end_ms: nil
            )
            end

            sig do
              override.returns(
                {
                  transcription_engine:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine::OrSymbol,
                  transcription_model:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::OrSymbol,
                  hints: T::Array[String],
                  interim_results: T::Boolean,
                  keywords_boosting: T::Hash[Symbol, Float],
                  language:
                    Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
                  smart_format: T::Boolean,
                  utterance_end_ms: Integer
                }
              )
            end
            def to_hash
            end

            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM =
                T.let(
                  :Deepgram,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionEngine::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM_NOVA_2_MEDICAL =
                T.let(
                  :"deepgram/nova-2-medical",
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
                )
              DEEPGRAM_NOVA_2_PHONECALL =
                T.let(
                  :"deepgram/nova-2-phonecall",
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova2SpecialtyConfig::TranscriptionModel::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class DeepgramNova3MedicalConfig < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig,
                  Telnyx::Internal::AnyHash
                )
              end

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol
              )
            end
            attr_accessor :transcription_engine

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol
              )
            end
            attr_accessor :transcription_model

            # Whether to send also interim results. If set to false, only final results will
            # be sent.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :interim_results

            sig { params(interim_results: T::Boolean).void }
            attr_writer :interim_results

            # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
            # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
            # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
            # on Nova-2.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :keyterms

            sig { params(keyterms: T::Array[String]).void }
            attr_writer :keyterms

            # Keywords and their respective intensifiers (boosting values) to improve
            # transcription accuracy for specific words or phrases. The intensifier should be
            # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
            sig { returns(T.nilable(T::Hash[Symbol, Float])) }
            attr_reader :keywords_boosting

            sig { params(keywords_boosting: T::Hash[Symbol, Float]).void }
            attr_writer :keywords_boosting

            # Language to transcribe. Deepgram's medical and phonecall models support English
            # only.
            sig do
              returns(
                T.nilable(
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
                )
              )
            end
            attr_reader :language

            sig do
              params(
                language:
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol
              ).void
            end
            attr_writer :language

            # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
            # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
            # underlying default of `false` — omit the field to get a smart-formatted
            # transcript, or set it to `false` to receive the raw lowercase transcript without
            # punctuation.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :smart_format

            sig { params(smart_format: T::Boolean).void }
            attr_writer :smart_format

            # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
            # to 5000 ms.
            sig { returns(T.nilable(Integer)) }
            attr_reader :utterance_end_ms

            sig { params(utterance_end_ms: Integer).void }
            attr_writer :utterance_end_ms

            # Deepgram Nova-3 medical model, tuned for medical vocabulary. English only.
            sig do
              params(
                transcription_engine:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol,
                transcription_model:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol,
                interim_results: T::Boolean,
                keyterms: T::Array[String],
                keywords_boosting: T::Hash[Symbol, Float],
                language:
                  Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
                smart_format: T::Boolean,
                utterance_end_ms: Integer
              ).returns(T.attached_class)
            end
            def self.new(
              transcription_engine:,
              transcription_model:,
              # Whether to send also interim results. If set to false, only final results will
              # be sent.
              interim_results: nil,
              # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
              # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
              # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
              # on Nova-2.
              keyterms: nil,
              # Keywords and their respective intensifiers (boosting values) to improve
              # transcription accuracy for specific words or phrases. The intensifier should be
              # a numeric value. Example: `{"snuffleupagus": 5, "systrom": 2, "krieger": 1}`.
              keywords_boosting: nil,
              # Language to transcribe. Deepgram's medical and phonecall models support English
              # only.
              language: nil,
              # Enable Deepgram's smart formatting (capitalization, punctuation, and digit
              # normalization). Note: Telnyx defaults this to `true`, overriding Deepgram's
              # underlying default of `false` — omit the field to get a smart-formatted
              # transcript, or set it to `false` to receive the raw lowercase transcript without
              # punctuation.
              smart_format: nil,
              # Number of milliseconds of silence to consider an utterance ended. Ranges from 0
              # to 5000 ms.
              utterance_end_ms: nil
            )
            end

            sig do
              override.returns(
                {
                  transcription_engine:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine::OrSymbol,
                  transcription_model:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel::OrSymbol,
                  interim_results: T::Boolean,
                  keyterms: T::Array[String],
                  keywords_boosting: T::Hash[Symbol, Float],
                  language:
                    Telnyx::Calls::DeepgramEnglishTranscriptionLanguage::OrSymbol,
                  smart_format: T::Boolean,
                  utterance_end_ms: Integer
                }
              )
            end
            def to_hash
            end

            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM =
                T.let(
                  :Deepgram,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionEngine::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM_NOVA_3_MEDICAL =
                T.let(
                  :"deepgram/nova-3-medical",
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramNova3MedicalConfig::TranscriptionModel::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class DeepgramFluxConfig < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig,
                  Telnyx::Internal::AnyHash
                )
              end

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine::OrSymbol
              )
            end
            attr_accessor :transcription_engine

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel::OrSymbol
              )
            end
            attr_accessor :transcription_model

            # Whether to send also interim results. If set to false, only final results will
            # be sent.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :interim_results

            sig { params(interim_results: T::Boolean).void }
            attr_writer :interim_results

            # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
            # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
            # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
            # on Nova-2.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :keyterms

            sig { params(keyterms: T::Array[String]).void }
            attr_writer :keyterms

            # Language to transcribe. `deepgram/flux` supports English only.
            sig do
              returns(
                T.nilable(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::OrSymbol
                )
              )
            end
            attr_reader :language

            sig do
              params(
                language:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::OrSymbol
              ).void
            end
            attr_writer :language

            # Deepgram Flux (English), a conversational speech recognition model with built-in
            # end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
            # `keywords_boosting` do not apply to Flux.
            sig do
              params(
                transcription_engine:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine::OrSymbol,
                transcription_model:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel::OrSymbol,
                interim_results: T::Boolean,
                keyterms: T::Array[String],
                language:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              transcription_engine:,
              transcription_model:,
              # Whether to send also interim results. If set to false, only final results will
              # be sent.
              interim_results: nil,
              # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
              # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
              # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
              # on Nova-2.
              keyterms: nil,
              # Language to transcribe. `deepgram/flux` supports English only.
              language: nil
            )
            end

            sig do
              override.returns(
                {
                  transcription_engine:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine::OrSymbol,
                  transcription_model:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel::OrSymbol,
                  interim_results: T::Boolean,
                  keyterms: T::Array[String],
                  language:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::OrSymbol
                }
              )
            end
            def to_hash
            end

            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM =
                T.let(
                  :Deepgram,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionEngine::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM_FLUX =
                T.let(
                  :"deepgram/flux",
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::TranscriptionModel::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Language to transcribe. `deepgram/flux` supports English only.
            module Language
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              EN =
                T.let(
                  :en,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxConfig::Language::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class DeepgramFluxMultiConfig < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig,
                  Telnyx::Internal::AnyHash
                )
              end

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol
              )
            end
            attr_accessor :transcription_engine

            sig do
              returns(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol
              )
            end
            attr_accessor :transcription_model

            # Whether to send also interim results. If set to false, only final results will
            # be sent.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :interim_results

            sig { params(interim_results: T::Boolean).void }
            attr_writer :interim_results

            # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
            # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
            # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
            # on Nova-2.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :keyterms

            sig { params(keyterms: T::Array[String]).void }
            attr_writer :keyterms

            # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
            # detect the language.
            sig do
              returns(
                T.nilable(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::OrSymbol
                )
              )
            end
            attr_reader :language

            sig do
              params(
                language:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::OrSymbol
              ).void
            end
            attr_writer :language

            # Deepgram Flux multilingual, a conversational speech recognition model with
            # built-in end-of-turn detection. `smart_format`, `utterance_end_ms`, `hints` and
            # `keywords_boosting` do not apply to Flux.
            sig do
              params(
                transcription_engine:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol,
                transcription_model:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol,
                interim_results: T::Boolean,
                keyterms: T::Array[String],
                language:
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              transcription_engine:,
              transcription_model:,
              # Whether to send also interim results. If set to false, only final results will
              # be sent.
              interim_results: nil,
              # Keyterm prompting. Up to 100 domain-specific terms or brand names to bias
              # recognition toward. Supported on Nova-3 and Flux models (`deepgram/nova-3`,
              # `deepgram/nova-3-medical`, `deepgram/flux`, `deepgram/flux-multi`); use `hints`
              # on Nova-2.
              keyterms: nil,
              # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
              # detect the language.
              language: nil
            )
            end

            sig do
              override.returns(
                {
                  transcription_engine:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine::OrSymbol,
                  transcription_model:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel::OrSymbol,
                  interim_results: T::Boolean,
                  keyterms: T::Array[String],
                  language:
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::OrSymbol
                }
              )
            end
            def to_hash
            end

            module TranscriptionEngine
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM =
                T.let(
                  :Deepgram,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionEngine::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module TranscriptionModel
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DEEPGRAM_FLUX_MULTI =
                T.let(
                  :"deepgram/flux-multi",
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::TranscriptionModel::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Language to transcribe. Flux-multi uses the language as a hint; `auto` lets Flux
            # detect the language.
            module Language
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              EN =
                T.let(
                  :en,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              ES =
                T.let(
                  :es,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              FR =
                T.let(
                  :fr,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              DE =
                T.let(
                  :de,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              HI =
                T.let(
                  :hi,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              RU =
                T.let(
                  :ru,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              PT =
                T.let(
                  :pt,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              JA =
                T.let(
                  :ja,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              IT =
                T.let(
                  :it,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              NL =
                T.let(
                  :nl,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )
              AUTO =
                T.let(
                  :auto,
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::DeepgramFluxMultiConfig::Language::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class TranscriptionEngineCommunityConfig < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineCommunityConfig,
                  Telnyx::Internal::AnyHash
                )
              end

            # The identifier of the
            # [integration secret](/api-reference/integration-secrets/create-a-secret) in your
            # organization that holds the key the engine expects. The engine is called with
            # your own key: Telnyx holds none for it.
            sig { returns(String) }
            attr_accessor :api_key_ref

            # Whether to send interim (non-final) transcription results in addition to final
            # ones.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :interim_results

            sig { params(interim_results: T::Boolean).void }
            attr_writer :interim_results

            # The language of the audio to be transcribed. Unlike the built-in engines, this
            # isn't checked against a fixed list: it is passed through to the registered
            # engine, which accepts the languages its selected model lists. `auto` resolves to
            # that model's language when it lists only one.
            sig { returns(T.nilable(String)) }
            attr_reader :language

            sig { params(language: String).void }
            attr_writer :language

            # One of the community engine's own models, as listed in its `models`. Without it,
            # the engine's default model is used.
            sig { returns(T.nilable(String)) }
            attr_reader :transcription_model

            sig { params(transcription_model: String).void }
            attr_writer :transcription_model

            # Settings for a community STT engine, used with the engine's name in
            # `transcription_engine` (any name that is not a built-in engine). See
            # [Community STT engines](/docs/voice/stt/community-engines).
            sig do
              params(
                api_key_ref: String,
                interim_results: T::Boolean,
                language: String,
                transcription_model: String
              ).returns(T.attached_class)
            end
            def self.new(
              # The identifier of the
              # [integration secret](/api-reference/integration-secrets/create-a-secret) in your
              # organization that holds the key the engine expects. The engine is called with
              # your own key: Telnyx holds none for it.
              api_key_ref:,
              # Whether to send interim (non-final) transcription results in addition to final
              # ones.
              interim_results: nil,
              # The language of the audio to be transcribed. Unlike the built-in engines, this
              # isn't checked against a fixed list: it is passed through to the registered
              # engine, which accepts the languages its selected model lists. `auto` resolves to
              # that model's language when it lists only one.
              language: nil,
              # One of the community engine's own models, as listed in its `models`. Without it,
              # the engine's default model is used.
              transcription_model: nil
            )
            end

            sig do
              override.returns(
                {
                  api_key_ref: String,
                  interim_results: T::Boolean,
                  language: String,
                  transcription_model: String
                }
              )
            end
            def to_hash
            end
          end

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::Variants
              ]
            )
          end
          def self.variants
          end
        end
      end
    end
  end
end
