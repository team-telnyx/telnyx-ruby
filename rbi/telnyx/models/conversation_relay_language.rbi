# typed: strong

module Telnyx
  module Models
    class ConversationRelayLanguage < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::ConversationRelayLanguage, Telnyx::Internal::AnyHash)
        end

      # BCP 47 language tag for this language configuration.
      sig { returns(String) }
      attr_accessor :language

      # Conversation Relay speech model. Prefer
      # `transcription_engine_config.transcription_model` when configuring
      # speech-to-text.
      sig { returns(T.nilable(String)) }
      attr_reader :speech_model

      sig { params(speech_model: String).void }
      attr_writer :speech_model

      # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      # `Telnyx` are supported for backward compatibility. When provided in a
      # Conversation Relay language entry, Telnyx derives `transcription_provider` and
      # `speech_model` for that language. Any other name is the unique name of a
      # community-registered STT engine: its key goes in
      # `transcription_engine_config.api_key_ref` and its model, if any, in
      # `transcription_engine_config.transcription_model` — see
      # [Community STT engines](/docs/voice/stt/community-engines).
      sig do
        returns(
          T.nilable(
            T.any(
              Telnyx::ConversationRelayLanguage::TranscriptionEngine::OrSymbol,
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
              Telnyx::ConversationRelayLanguage::TranscriptionEngine::OrSymbol,
              String
            )
        ).void
      end
      attr_writer :transcription_engine

      # Engine-specific transcription settings for Conversation Relay. This accepts the
      # same provider-specific options used by the Call Transcription Start command,
      # such as `transcription_model`, without requiring the engine discriminator to be
      # repeated inside this object. With Deepgram Flux (`deepgram/flux`),
      # `interim_results`, `eot_threshold` and `eager_eot_threshold` control the interim
      # prompts and the `eagerEndOfTurn` and `turnResumed` frames sent to your WebSocket
      # server.
      sig do
        returns(
          T.nilable(Telnyx::Calls::ConversationRelayTranscriptionEngineConfig)
        )
      end
      attr_reader :transcription_engine_config

      sig do
        params(
          transcription_engine_config:
            Telnyx::Calls::ConversationRelayTranscriptionEngineConfig::OrHash
        ).void
      end
      attr_writer :transcription_engine_config

      # Conversation Relay transcription provider name. Prefer `transcription_engine`
      # when configuring speech-to-text.
      sig { returns(T.nilable(String)) }
      attr_reader :transcription_provider

      sig { params(transcription_provider: String).void }
      attr_writer :transcription_provider

      # Text-to-speech provider for this language. If omitted and `voice` is provided,
      # Telnyx derives the provider from the voice identifier.
      sig { returns(T.nilable(String)) }
      attr_reader :tts_provider

      sig { params(tts_provider: String).void }
      attr_writer :tts_provider

      # Voice identifier for this language.
      sig { returns(T.nilable(String)) }
      attr_reader :voice

      sig { params(voice: String).void }
      attr_writer :voice

      # The settings associated with the voice selected. `background_audio` replaces the
      # session's background audio while this language is active; a language without one
      # uses the top-level `voice_settings.background_audio`.
      sig do
        returns(
          T.nilable(
            T.any(
              Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings
            )
          )
        )
      end
      attr_reader :voice_settings

      sig do
        params(
          voice_settings:
            T.any(
              Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings::OrHash
            )
        ).void
      end
      attr_writer :voice_settings

      sig do
        params(
          language: String,
          speech_model: String,
          transcription_engine:
            T.any(
              Telnyx::ConversationRelayLanguage::TranscriptionEngine::OrSymbol,
              String
            ),
          transcription_engine_config:
            Telnyx::Calls::ConversationRelayTranscriptionEngineConfig::OrHash,
          transcription_provider: String,
          tts_provider: String,
          voice: String,
          voice_settings:
            T.any(
              Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings::OrHash,
              Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings::OrHash
            )
        ).returns(T.attached_class)
      end
      def self.new(
        # BCP 47 language tag for this language configuration.
        language:,
        # Conversation Relay speech model. Prefer
        # `transcription_engine_config.transcription_model` when configuring
        # speech-to-text.
        speech_model: nil,
        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. When provided in a
        # Conversation Relay language entry, Telnyx derives `transcription_provider` and
        # `speech_model` for that language. Any other name is the unique name of a
        # community-registered STT engine: its key goes in
        # `transcription_engine_config.api_key_ref` and its model, if any, in
        # `transcription_engine_config.transcription_model` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        transcription_engine: nil,
        # Engine-specific transcription settings for Conversation Relay. This accepts the
        # same provider-specific options used by the Call Transcription Start command,
        # such as `transcription_model`, without requiring the engine discriminator to be
        # repeated inside this object. With Deepgram Flux (`deepgram/flux`),
        # `interim_results`, `eot_threshold` and `eager_eot_threshold` control the interim
        # prompts and the `eagerEndOfTurn` and `turnResumed` frames sent to your WebSocket
        # server.
        transcription_engine_config: nil,
        # Conversation Relay transcription provider name. Prefer `transcription_engine`
        # when configuring speech-to-text.
        transcription_provider: nil,
        # Text-to-speech provider for this language. If omitted and `voice` is provided,
        # Telnyx derives the provider from the voice identifier.
        tts_provider: nil,
        # Voice identifier for this language.
        voice: nil,
        # The settings associated with the voice selected. `background_audio` replaces the
        # session's background audio while this language is active; a language without one
        # uses the top-level `voice_settings.background_audio`.
        voice_settings: nil
      )
      end

      sig do
        override.returns(
          {
            language: String,
            speech_model: String,
            transcription_engine:
              T.any(
                Telnyx::ConversationRelayLanguage::TranscriptionEngine::OrSymbol,
                String
              ),
            transcription_engine_config:
              Telnyx::Calls::ConversationRelayTranscriptionEngineConfig,
            transcription_provider: String,
            tts_provider: String,
            voice: String,
            voice_settings:
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings,
                Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings
              )
          }
        )
      end
      def to_hash
      end

      # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      # `Telnyx` are supported for backward compatibility. When provided in a
      # Conversation Relay language entry, Telnyx derives `transcription_provider` and
      # `speech_model` for that language. Any other name is the unique name of a
      # community-registered STT engine: its key goes in
      # `transcription_engine_config.api_key_ref` and its model, if any, in
      # `transcription_engine_config.transcription_model` — see
      # [Community STT engines](/docs/voice/stt/community-engines).
      module TranscriptionEngine
        extend Telnyx::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol,
              String
            )
          end

        sig do
          override.returns(
            T::Array[
              Telnyx::ConversationRelayLanguage::TranscriptionEngine::Variants
            ]
          )
        end
        def self.variants
        end

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Telnyx::ConversationRelayLanguage::TranscriptionEngine
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        GOOGLE =
          T.let(
            :Google,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        TELNYX =
          T.let(
            :Telnyx,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        DEEPGRAM =
          T.let(
            :Deepgram,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        AZURE =
          T.let(
            :Azure,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        X_AI =
          T.let(
            :xAI,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        ASSEMBLY_AI =
          T.let(
            :AssemblyAI,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        SPEECHMATICS =
          T.let(
            :Speechmatics,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        SONIOX =
          T.let(
            :Soniox,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        A =
          T.let(
            :A,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
        B =
          T.let(
            :B,
            Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol
          )
      end

      # The settings associated with the voice selected. `background_audio` replaces the
      # session's background audio while this language is active; a language without one
      # uses the top-level `voice_settings.background_audio`.
      module VoiceSettings
        extend Telnyx::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings,
              Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings
            )
          end

        class ElevenLabsVoiceSettings < Telnyx::Models::Calls::ElevenLabsVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class TelnyxVoiceSettings < Telnyx::Models::Calls::TelnyxVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class AwsVoiceSettings < Telnyx::Models::Calls::AwsVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class MinimaxVoiceSettings < Telnyx::Models::MinimaxVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class AzureVoiceSettings < Telnyx::Models::AzureVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class ResembleVoiceSettings < Telnyx::Models::ResembleVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class InworldVoiceSettings < Telnyx::Models::InworldVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class XAIVoiceSettings < Telnyx::Models::XaiVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        class SonioxVoiceSettings < Telnyx::Models::Calls::SonioxVoiceSettings
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings,
                Telnyx::Internal::AnyHash
              )
            end

          # Background audio that Conversation Relay loops under the relay session. It
          # starts with the session and stops when the session ends, so no `playback_stop`
          # command is needed. `volume` applies to `predefined_media` only. An unrecognized
          # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
          # URL, plays silence without returning an error. This is the same setting as the
          # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
          # attributes; see
          # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                )
              )
            )
          end
          attr_reader :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).void
          end
          attr_writer :background_audio

          sig do
            params(
              background_audio:
                T.any(
                  Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL::OrHash,
                  Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Background audio that Conversation Relay loops under the relay session. It
            # starts with the session and stops when the session ends, so no `playback_stop`
            # command is needed. `volume` applies to `predefined_media` only. An unrecognized
            # `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            # URL, plays silence without returning an error. This is the same setting as the
            # TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            # attributes; see
            # [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            background_audio: nil
          )
          end

          sig do
            override.returns(
              {
                background_audio:
                  T.any(
                    Telnyx::Calls::ConversationRelayBackgroundAudio::PredefinedMedia,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaURL,
                    Telnyx::Calls::ConversationRelayBackgroundAudio::MediaName
                  )
              }
            )
          end
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[Telnyx::ConversationRelayLanguage::VoiceSettings::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
