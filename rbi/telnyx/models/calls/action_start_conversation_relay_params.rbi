# typed: strong

module Telnyx
  module Models
    module Calls
      class ActionStartConversationRelayParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Calls::ActionStartConversationRelayParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :call_control_id

        # Custom parameters for the Conversation Relay session. Pass key-value data as
        # `assistant.dynamic_variables` to make it available to the relay session.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionStartConversationRelayParams::Assistant
            )
          )
        end
        attr_reader :assistant

        sig do
          params(
            assistant:
              Telnyx::Calls::ActionStartConversationRelayParams::Assistant::OrHash
          ).void
        end
        attr_writer :assistant

        # Use this field to add state to subsequent webhooks. It must be a valid Base-64
        # encoded string.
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

        # Enable DTMF detection for the relay session.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :conversation_relay_dtmf_detection

        sig { params(conversation_relay_dtmf_detection: T::Boolean).void }
        attr_writer :conversation_relay_dtmf_detection

        # Conversation Relay connection settings. This object can provide `url`,
        # `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
        # Top-level aliases override nested values when both are present.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings
            )
          )
        end
        attr_reader :conversation_relay_settings

        sig do
          params(
            conversation_relay_settings:
              Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings::OrHash
          ).void
        end
        attr_writer :conversation_relay_settings

        # WebSocket URL for your Conversation Relay server. Must start with `ws://` or
        # `wss://`.
        sig { returns(T.nilable(String)) }
        attr_reader :conversation_relay_url

        sig { params(conversation_relay_url: String).void }
        attr_writer :conversation_relay_url

        # Custom key-value parameters forwarded to the relay session as
        # `assistant.dynamic_variables`. If `assistant.dynamic_variables` is also present,
        # these values are merged in.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :custom_parameters

        sig { params(custom_parameters: T::Hash[Symbol, T.anything]).void }
        attr_writer :custom_parameters

        # Public alias for `conversation_relay_dtmf_detection`. If both are present, this
        # value wins.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :dtmf_detection

        sig { params(dtmf_detection: T::Boolean).void }
        attr_writer :dtmf_detection

        # An opt-in array of outbound WebSocket message streams to subscribe to.
        # Recognized values are `speaker-events` (sends `agentSpeaking` and
        # `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
        # carrying the text just played over text-to-speech). When omitted, none of these
        # messages are sent. Unrecognized values are accepted and ignored. (The TeXML
        # `<ConversationRelay events="...">` attribute accepts the equivalent
        # space-separated string, which is normalized to this array.)
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :events

        sig { params(events: T::Array[String]).void }
        attr_writer :events

        # Text played when the relay session starts.
        sig { returns(T.nilable(String)) }
        attr_reader :greeting

        sig { params(greeting: String).void }
        attr_writer :greeting

        # Controls when caller input can interrupt assistant speech. `any` allows speech
        # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
        # only; `dtmf` allows DTMF only.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ConversationRelayInterruptible::OrSymbol)
          )
        end
        attr_reader :interruptible

        sig do
          params(
            interruptible:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol
          ).void
        end
        attr_writer :interruptible

        # Controls when caller input can interrupt assistant speech. `any` allows speech
        # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
        # only; `dtmf` allows DTMF only.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ConversationRelayInterruptible::OrSymbol)
          )
        end
        attr_reader :interruptible_greeting

        sig do
          params(
            interruptible_greeting:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol
          ).void
        end
        attr_writer :interruptible_greeting

        # Settings for handling caller interruptions during Conversation Relay speech.
        sig do
          returns(T.nilable(Telnyx::ConversationRelayInterruptionSettings))
        end
        attr_reader :interruption_settings

        sig do
          params(
            interruption_settings:
              Telnyx::ConversationRelayInterruptionSettings::OrHash
          ).void
        end
        attr_writer :interruption_settings

        # Default language for the relay session. This value is used for both
        # text-to-speech and speech recognition.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # Per-language TTS and transcription settings.
        sig { returns(T.nilable(T::Array[Telnyx::ConversationRelayLanguage])) }
        attr_reader :languages

        sig do
          params(
            languages: T::Array[Telnyx::ConversationRelayLanguage::OrHash]
          ).void
        end
        attr_writer :languages

        # Structured voice provider. Must be supplied together with `structured_provider`.
        sig { returns(T.nilable(String)) }
        attr_reader :provider

        sig { params(provider: String).void }
        attr_writer :provider

        # Provider-specific structured voice settings. Must be supplied together with
        # `provider`; Telnyx sends the value as the nested provider configuration for
        # Conversation Relay.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :structured_provider

        sig { params(structured_provider: T::Hash[Symbol, T.anything]).void }
        attr_writer :structured_provider

        # Not supported for Conversation Relay start requests. Use `transcription_engine`
        # and `transcription_engine_config` instead.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :transcription

        sig { params(transcription: T::Hash[Symbol, T.anything]).void }
        attr_writer :transcription

        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. For Conversation Relay, use
        # this field with `transcription_engine_config`; the `transcription` object is not
        # supported. Any other name is the unique name of a community-registered STT
        # engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
        # if any, in `transcription_engine_config.transcription_model` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::OrSymbol,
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
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::OrSymbol,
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

        # Text-to-speech provider. If omitted, Telnyx derives it from `voice` or
        # `provider`.
        sig { returns(T.nilable(String)) }
        attr_reader :tts_provider

        sig { params(tts_provider: String).void }
        attr_writer :tts_provider

        # Public alias for `conversation_relay_url`. Must start with `ws://` or `wss://`.
        # If both are present, this value wins.
        sig { returns(T.nilable(String)) }
        attr_reader :url

        sig { params(url: String).void }
        attr_writer :url

        # The voice to be used by the voice assistant. Currently we support ElevenLabs,
        # Telnyx and AWS voices.
        #
        # **Supported Providers:**
        #
        # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
        #   voices, which provide more realistic, human-like speech, append `-Neural` to
        #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
        #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
        #   for compatibility.
        # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
        #   `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
        #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
        #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
        # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
        #   `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
        #   ElevenLabs, you must provide your ElevenLabs API key as an integration secret
        #   under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
        #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
        #   for details. Check
        #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
        # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
        # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
        #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
        #   `Max`, `TTS2`.
        # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
        #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
        #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
        # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
        #   Supported model: `tts-rt-v2`. Browse the catalog via the
        #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
        #   Every voice speaks all supported languages; set `language` to the two-letter
        #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
        #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
        # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
        #   `ara`, `rex`, `sal`, `leo`.
        # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
        #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
        #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
        #   `ModelId` segment.
        sig { returns(T.nilable(String)) }
        attr_reader :voice

        sig { params(voice: String).void }
        attr_writer :voice

        # The settings associated with the voice selected. `background_audio` sets audio
        # that loops under the relay session for its whole duration.
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings
              )
            )
          )
        end
        attr_reader :voice_settings

        sig do
          params(
            voice_settings:
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings::OrHash
              )
          ).void
        end
        attr_writer :voice_settings

        sig do
          params(
            call_control_id: String,
            assistant:
              Telnyx::Calls::ActionStartConversationRelayParams::Assistant::OrHash,
            client_state: String,
            command_id: String,
            conversation_relay_dtmf_detection: T::Boolean,
            conversation_relay_settings:
              Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings::OrHash,
            conversation_relay_url: String,
            custom_parameters: T::Hash[Symbol, T.anything],
            dtmf_detection: T::Boolean,
            events: T::Array[String],
            greeting: String,
            interruptible:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
            interruptible_greeting:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
            interruption_settings:
              Telnyx::ConversationRelayInterruptionSettings::OrHash,
            language: String,
            languages: T::Array[Telnyx::ConversationRelayLanguage::OrHash],
            provider: String,
            structured_provider: T::Hash[Symbol, T.anything],
            transcription: T::Hash[Symbol, T.anything],
            transcription_engine:
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::OrSymbol,
                String
              ),
            transcription_engine_config:
              Telnyx::Calls::ConversationRelayTranscriptionEngineConfig::OrHash,
            tts_provider: String,
            url: String,
            voice: String,
            voice_settings:
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          call_control_id:,
          # Custom parameters for the Conversation Relay session. Pass key-value data as
          # `assistant.dynamic_variables` to make it available to the relay session.
          assistant: nil,
          # Use this field to add state to subsequent webhooks. It must be a valid Base-64
          # encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Enable DTMF detection for the relay session.
          conversation_relay_dtmf_detection: nil,
          # Conversation Relay connection settings. This object can provide `url`,
          # `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
          # Top-level aliases override nested values when both are present.
          conversation_relay_settings: nil,
          # WebSocket URL for your Conversation Relay server. Must start with `ws://` or
          # `wss://`.
          conversation_relay_url: nil,
          # Custom key-value parameters forwarded to the relay session as
          # `assistant.dynamic_variables`. If `assistant.dynamic_variables` is also present,
          # these values are merged in.
          custom_parameters: nil,
          # Public alias for `conversation_relay_dtmf_detection`. If both are present, this
          # value wins.
          dtmf_detection: nil,
          # An opt-in array of outbound WebSocket message streams to subscribe to.
          # Recognized values are `speaker-events` (sends `agentSpeaking` and
          # `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
          # carrying the text just played over text-to-speech). When omitted, none of these
          # messages are sent. Unrecognized values are accepted and ignored. (The TeXML
          # `<ConversationRelay events="...">` attribute accepts the equivalent
          # space-separated string, which is normalized to this array.)
          events: nil,
          # Text played when the relay session starts.
          greeting: nil,
          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          interruptible: nil,
          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          interruptible_greeting: nil,
          # Settings for handling caller interruptions during Conversation Relay speech.
          interruption_settings: nil,
          # Default language for the relay session. This value is used for both
          # text-to-speech and speech recognition.
          language: nil,
          # Per-language TTS and transcription settings.
          languages: nil,
          # Structured voice provider. Must be supplied together with `structured_provider`.
          provider: nil,
          # Provider-specific structured voice settings. Must be supplied together with
          # `provider`; Telnyx sends the value as the nested provider configuration for
          # Conversation Relay.
          structured_provider: nil,
          # Not supported for Conversation Relay start requests. Use `transcription_engine`
          # and `transcription_engine_config` instead.
          transcription: nil,
          # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
          # `Telnyx` are supported for backward compatibility. For Conversation Relay, use
          # this field with `transcription_engine_config`; the `transcription` object is not
          # supported. Any other name is the unique name of a community-registered STT
          # engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
          # if any, in `transcription_engine_config.transcription_model` — see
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
          # Text-to-speech provider. If omitted, Telnyx derives it from `voice` or
          # `provider`.
          tts_provider: nil,
          # Public alias for `conversation_relay_url`. Must start with `ws://` or `wss://`.
          # If both are present, this value wins.
          url: nil,
          # The voice to be used by the voice assistant. Currently we support ElevenLabs,
          # Telnyx and AWS voices.
          #
          # **Supported Providers:**
          #
          # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
          #   voices, which provide more realistic, human-like speech, append `-Neural` to
          #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
          #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
          #   for compatibility.
          # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
          #   `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
          #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
          #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
          # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
          #   `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
          #   ElevenLabs, you must provide your ElevenLabs API key as an integration secret
          #   under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
          #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
          #   for details. Check
          #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
          # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
          # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
          #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
          #   `Max`, `TTS2`.
          # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
          #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
          #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
          # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
          #   Supported model: `tts-rt-v2`. Browse the catalog via the
          #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
          #   Every voice speaks all supported languages; set `language` to the two-letter
          #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
          #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
          # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
          #   `ara`, `rex`, `sal`, `leo`.
          # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
          #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
          #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
          #   `ModelId` segment.
          voice: nil,
          # The settings associated with the voice selected. `background_audio` sets audio
          # that loops under the relay session for its whole duration.
          voice_settings: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              call_control_id: String,
              assistant:
                Telnyx::Calls::ActionStartConversationRelayParams::Assistant,
              client_state: String,
              command_id: String,
              conversation_relay_dtmf_detection: T::Boolean,
              conversation_relay_settings:
                Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings,
              conversation_relay_url: String,
              custom_parameters: T::Hash[Symbol, T.anything],
              dtmf_detection: T::Boolean,
              events: T::Array[String],
              greeting: String,
              interruptible:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
              interruptible_greeting:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
              interruption_settings:
                Telnyx::ConversationRelayInterruptionSettings,
              language: String,
              languages: T::Array[Telnyx::ConversationRelayLanguage],
              provider: String,
              structured_provider: T::Hash[Symbol, T.anything],
              transcription: T::Hash[Symbol, T.anything],
              transcription_engine:
                T.any(
                  Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::OrSymbol,
                  String
                ),
              transcription_engine_config:
                Telnyx::Calls::ConversationRelayTranscriptionEngineConfig,
              tts_provider: String,
              url: String,
              voice: String,
              voice_settings:
                T.any(
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings,
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings
                ),
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Assistant < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::Assistant,
                Telnyx::Internal::AnyHash
              )
            end

          # Custom key-value parameters forwarded to the Conversation Relay session.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :dynamic_variables

          sig { params(dynamic_variables: T::Hash[Symbol, String]).void }
          attr_writer :dynamic_variables

          # Custom parameters for the Conversation Relay session. Pass key-value data as
          # `assistant.dynamic_variables` to make it available to the relay session.
          sig do
            params(dynamic_variables: T::Hash[Symbol, String]).returns(
              T.attached_class
            )
          end
          def self.new(
            # Custom key-value parameters forwarded to the Conversation Relay session.
            dynamic_variables: nil
          )
          end

          sig do
            override.returns({ dynamic_variables: T::Hash[Symbol, String] })
          end
          def to_hash
          end
        end

        class ConversationRelaySettings < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings,
                Telnyx::Internal::AnyHash
              )
            end

          # WebSocket URL for your Conversation Relay server. Must start with `ws://` or
          # `wss://`.
          sig { returns(String) }
          attr_accessor :url

          # Whether to enable DTMF detection during the relay session.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :dtmf_detection

          sig { params(dtmf_detection: T::Boolean).void }
          attr_writer :dtmf_detection

          # An opt-in array of outbound WebSocket message streams to subscribe to.
          # Recognized values are `speaker-events` (sends `agentSpeaking` and
          # `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
          # carrying the text just played over text-to-speech). When omitted, none of these
          # messages are sent. Unrecognized values are accepted and ignored. (The TeXML
          # `<ConversationRelay events="...">` attribute accepts the equivalent
          # space-separated string, which is normalized to this array.)
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :events

          sig { params(events: T::Array[String]).void }
          attr_writer :events

          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          sig do
            returns(
              T.nilable(Telnyx::Calls::ConversationRelayInterruptible::OrSymbol)
            )
          end
          attr_reader :interruptible

          sig do
            params(
              interruptible:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol
            ).void
          end
          attr_writer :interruptible

          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          sig do
            returns(
              T.nilable(Telnyx::Calls::ConversationRelayInterruptible::OrSymbol)
            )
          end
          attr_reader :interruptible_greeting

          sig do
            params(
              interruptible_greeting:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol
            ).void
          end
          attr_writer :interruptible_greeting

          # Language-specific TTS and transcription settings.
          sig do
            returns(T.nilable(T::Array[Telnyx::ConversationRelayLanguage]))
          end
          attr_reader :languages

          sig do
            params(
              languages: T::Array[Telnyx::ConversationRelayLanguage::OrHash]
            ).void
          end
          attr_writer :languages

          # Conversation Relay connection settings. This object can provide `url`,
          # `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
          # Top-level aliases override nested values when both are present.
          sig do
            params(
              url: String,
              dtmf_detection: T::Boolean,
              events: T::Array[String],
              interruptible:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
              interruptible_greeting:
                Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
              languages: T::Array[Telnyx::ConversationRelayLanguage::OrHash]
            ).returns(T.attached_class)
          end
          def self.new(
            # WebSocket URL for your Conversation Relay server. Must start with `ws://` or
            # `wss://`.
            url:,
            # Whether to enable DTMF detection during the relay session.
            dtmf_detection: nil,
            # An opt-in array of outbound WebSocket message streams to subscribe to.
            # Recognized values are `speaker-events` (sends `agentSpeaking` and
            # `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
            # carrying the text just played over text-to-speech). When omitted, none of these
            # messages are sent. Unrecognized values are accepted and ignored. (The TeXML
            # `<ConversationRelay events="...">` attribute accepts the equivalent
            # space-separated string, which is normalized to this array.)
            events: nil,
            # Controls when caller input can interrupt assistant speech. `any` allows speech
            # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
            # only; `dtmf` allows DTMF only.
            interruptible: nil,
            # Controls when caller input can interrupt assistant speech. `any` allows speech
            # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
            # only; `dtmf` allows DTMF only.
            interruptible_greeting: nil,
            # Language-specific TTS and transcription settings.
            languages: nil
          )
          end

          sig do
            override.returns(
              {
                url: String,
                dtmf_detection: T::Boolean,
                events: T::Array[String],
                interruptible:
                  Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
                interruptible_greeting:
                  Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
                languages: T::Array[Telnyx::ConversationRelayLanguage]
              }
            )
          end
          def to_hash
          end
        end

        # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        # `Telnyx` are supported for backward compatibility. For Conversation Relay, use
        # this field with `transcription_engine_config`; the `transcription` object is not
        # supported. Any other name is the unique name of a community-registered STT
        # engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
        # if any, in `transcription_engine_config.transcription_model` — see
        # [Community STT engines](/docs/voice/stt/community-engines).
        module TranscriptionEngine
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol,
                String
              )
            end

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::Variants
              ]
            )
          end
          def self.variants
          end

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          GOOGLE =
            T.let(
              :Google,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          TELNYX =
            T.let(
              :Telnyx,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          DEEPGRAM =
            T.let(
              :Deepgram,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          AZURE =
            T.let(
              :Azure,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          X_AI =
            T.let(
              :xAI,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          ASSEMBLY_AI =
            T.let(
              :AssemblyAI,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          SPEECHMATICS =
            T.let(
              :Speechmatics,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          SONIOX =
            T.let(
              :Soniox,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          A =
            T.let(
              :A,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
          B =
            T.let(
              :B,
              Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol
            )
        end

        # The settings associated with the voice selected. `background_audio` sets audio
        # that loops under the relay session for its whole duration.
        module VoiceSettings
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings
              )
            end

          class ElevenLabsVoiceSettings < Telnyx::Models::Calls::ElevenLabsVoiceSettings
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings,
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
                  Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings,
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
              T::Array[
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::Variants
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
