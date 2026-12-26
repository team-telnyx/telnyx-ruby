# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      # @see Telnyx::Resources::Calls::Actions#start_conversation_relay
      class ActionStartConversationRelayParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute call_control_id
        #
        #   @return [String]
        required :call_control_id, String

        # @!attribute assistant
        #   Custom parameters for the Conversation Relay session. Pass key-value data as
        #   `assistant.dynamic_variables` to make it available to the relay session.
        #
        #   @return [Telnyx::Models::Calls::ActionStartConversationRelayParams::Assistant, nil]
        optional :assistant, -> { Telnyx::Calls::ActionStartConversationRelayParams::Assistant }

        # @!attribute client_state
        #   Use this field to add state to subsequent webhooks. It must be a valid Base-64
        #   encoded string.
        #
        #   @return [String, nil]
        optional :client_state, String

        # @!attribute command_id
        #   Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #   the same `command_id` for the same `call_control_id`.
        #
        #   @return [String, nil]
        optional :command_id, String

        # @!attribute conversation_relay_dtmf_detection
        #   Enable DTMF detection for the relay session.
        #
        #   @return [Boolean, nil]
        optional :conversation_relay_dtmf_detection, Telnyx::Internal::Type::Boolean

        # @!attribute conversation_relay_settings
        #   Conversation Relay connection settings. This object can provide `url`,
        #   `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
        #   Top-level aliases override nested values when both are present.
        #
        #   @return [Telnyx::Models::Calls::ActionStartConversationRelayParams::ConversationRelaySettings, nil]
        optional :conversation_relay_settings,
                 -> { Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings }

        # @!attribute conversation_relay_url
        #   WebSocket URL for your Conversation Relay server. Must start with `ws://` or
        #   `wss://`.
        #
        #   @return [String, nil]
        optional :conversation_relay_url, String

        # @!attribute custom_parameters
        #   Custom key-value parameters forwarded to the relay session as
        #   `assistant.dynamic_variables`. If `assistant.dynamic_variables` is also present,
        #   these values are merged in.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :custom_parameters, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

        # @!attribute dtmf_detection
        #   Public alias for `conversation_relay_dtmf_detection`. If both are present, this
        #   value wins.
        #
        #   @return [Boolean, nil]
        optional :dtmf_detection, Telnyx::Internal::Type::Boolean

        # @!attribute events
        #   An opt-in array of outbound WebSocket message streams to subscribe to.
        #   Recognized values are `speaker-events` (sends `agentSpeaking` and
        #   `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
        #   carrying the text just played over text-to-speech). When omitted, none of these
        #   messages are sent. Unrecognized values are accepted and ignored. (The TeXML
        #   `<ConversationRelay events="...">` attribute accepts the equivalent
        #   space-separated string, which is normalized to this array.)
        #
        #   @return [Array<String>, nil]
        optional :events, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute greeting
        #   Text played when the relay session starts.
        #
        #   @return [String, nil]
        optional :greeting, String

        # @!attribute interruptible
        #   Controls when caller input can interrupt assistant speech. `any` allows speech
        #   or DTMF interruptions; `none` disables interruptions; `speech` allows speech
        #   only; `dtmf` allows DTMF only.
        #
        #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible, nil]
        optional :interruptible, enum: -> { Telnyx::Calls::ConversationRelayInterruptible }

        # @!attribute interruptible_greeting
        #   Controls when caller input can interrupt assistant speech. `any` allows speech
        #   or DTMF interruptions; `none` disables interruptions; `speech` allows speech
        #   only; `dtmf` allows DTMF only.
        #
        #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible, nil]
        optional :interruptible_greeting, enum: -> { Telnyx::Calls::ConversationRelayInterruptible }

        # @!attribute interruption_settings
        #   Settings for handling caller interruptions during Conversation Relay speech.
        #
        #   @return [Telnyx::Models::ConversationRelayInterruptionSettings, nil]
        optional :interruption_settings, -> { Telnyx::ConversationRelayInterruptionSettings }

        # @!attribute language
        #   Default language for the relay session. This value is used for both
        #   text-to-speech and speech recognition.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute languages
        #   Per-language TTS and transcription settings.
        #
        #   @return [Array<Telnyx::Models::ConversationRelayLanguage>, nil]
        optional :languages, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::ConversationRelayLanguage] }

        # @!attribute provider
        #   Structured voice provider. Must be supplied together with `structured_provider`.
        #
        #   @return [String, nil]
        optional :provider, String

        # @!attribute structured_provider
        #   Provider-specific structured voice settings. Must be supplied together with
        #   `provider`; Telnyx sends the value as the nested provider configuration for
        #   Conversation Relay.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :structured_provider, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

        # @!attribute transcription
        #   @deprecated Use transcription_engine and transcription_engine_config instead.
        #
        #   Not supported for Conversation Relay start requests. Use `transcription_engine`
        #   and `transcription_engine_config` instead.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :transcription, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

        # @!attribute transcription_engine
        #   Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
        #   `Telnyx` are supported for backward compatibility. For Conversation Relay, use
        #   this field with `transcription_engine_config`; the `transcription` object is not
        #   supported. Any other name is the unique name of a community-registered STT
        #   engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
        #   if any, in `transcription_engine_config.transcription_model` — see
        #   [Community STT engines](/docs/voice/stt/community-engines).
        #
        #   @return [Symbol, String, Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine, nil]
        optional :transcription_engine,
                 union: -> { Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine }

        # @!attribute transcription_engine_config
        #   Engine-specific transcription settings for Conversation Relay. This accepts the
        #   same provider-specific options used by the Call Transcription Start command,
        #   such as `transcription_model`, without requiring the engine discriminator to be
        #   repeated inside this object. With Deepgram Flux (`deepgram/flux`),
        #   `interim_results`, `eot_threshold` and `eager_eot_threshold` control the interim
        #   prompts and the `eagerEndOfTurn` and `turnResumed` frames sent to your WebSocket
        #   server.
        #
        #   @return [Telnyx::Models::Calls::ConversationRelayTranscriptionEngineConfig, nil]
        optional :transcription_engine_config, -> { Telnyx::Calls::ConversationRelayTranscriptionEngineConfig }

        # @!attribute tts_provider
        #   Text-to-speech provider. If omitted, Telnyx derives it from `voice` or
        #   `provider`.
        #
        #   @return [String, nil]
        optional :tts_provider, String

        # @!attribute url
        #   Public alias for `conversation_relay_url`. Must start with `ws://` or `wss://`.
        #   If both are present, this value wins.
        #
        #   @return [String, nil]
        optional :url, String

        # @!attribute voice
        #   The voice to be used by the voice assistant. Currently we support ElevenLabs,
        #   Telnyx and AWS voices.
        #
        #   **Supported Providers:**
        #
        #   - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
        #     voices, which provide more realistic, human-like speech, append `-Neural` to
        #     the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
        #     [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
        #     for compatibility.
        #   - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
        #     `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
        #     `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
        #     [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
        #   - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
        #     `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
        #     ElevenLabs, you must provide your ElevenLabs API key as an integration secret
        #     under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
        #     [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
        #     for details. Check
        #     [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
        #   - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
        #   - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
        #     `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
        #     `Max`, `TTS2`.
        #   - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
        #     `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
        #     `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
        #   - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
        #     Supported model: `tts-rt-v2`. Browse the catalog via the
        #     [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
        #     Every voice speaks all supported languages; set `language` to the two-letter
        #     ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
        #     `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
        #   - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
        #     `ara`, `rex`, `sal`, `leo`.
        #   - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
        #     `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
        #     `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
        #     `ModelId` segment.
        #
        #   @return [String, nil]
        optional :voice, String

        # @!attribute voice_settings
        #   The settings associated with the voice selected. `background_audio` sets audio
        #   that loops under the relay session for its whole duration.
        #
        #   @return [Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings, nil]
        optional :voice_settings, union: -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings }

        # @!method initialize(call_control_id:, assistant: nil, client_state: nil, command_id: nil, conversation_relay_dtmf_detection: nil, conversation_relay_settings: nil, conversation_relay_url: nil, custom_parameters: nil, dtmf_detection: nil, events: nil, greeting: nil, interruptible: nil, interruptible_greeting: nil, interruption_settings: nil, language: nil, languages: nil, provider: nil, structured_provider: nil, transcription: nil, transcription_engine: nil, transcription_engine_config: nil, tts_provider: nil, url: nil, voice: nil, voice_settings: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::ActionStartConversationRelayParams} for more details.
        #
        #   @param call_control_id [String]
        #
        #   @param assistant [Telnyx::Models::Calls::ActionStartConversationRelayParams::Assistant] Custom parameters for the Conversation Relay session. Pass key-value data as `as
        #
        #   @param client_state [String] Use this field to add state to subsequent webhooks. It must be a valid Base-64 e
        #
        #   @param command_id [String] Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #
        #   @param conversation_relay_dtmf_detection [Boolean] Enable DTMF detection for the relay session.
        #
        #   @param conversation_relay_settings [Telnyx::Models::Calls::ActionStartConversationRelayParams::ConversationRelaySettings] Conversation Relay connection settings. This object can provide `url`, `dtmf_det
        #
        #   @param conversation_relay_url [String] WebSocket URL for your Conversation Relay server. Must start with `ws://` or `ws
        #
        #   @param custom_parameters [Hash{Symbol=>Object}] Custom key-value parameters forwarded to the relay session as `assistant.dynamic
        #
        #   @param dtmf_detection [Boolean] Public alias for `conversation_relay_dtmf_detection`. If both are present, this
        #
        #   @param events [Array<String>] An opt-in array of outbound WebSocket message streams to subscribe to. Recognize
        #
        #   @param greeting [String] Text played when the relay session starts.
        #
        #   @param interruptible [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible] Controls when caller input can interrupt assistant speech. `any` allows speech o
        #
        #   @param interruptible_greeting [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible] Controls when caller input can interrupt assistant speech. `any` allows speech o
        #
        #   @param interruption_settings [Telnyx::Models::ConversationRelayInterruptionSettings] Settings for handling caller interruptions during Conversation Relay speech.
        #
        #   @param language [String] Default language for the relay session. This value is used for both text-to-spee
        #
        #   @param languages [Array<Telnyx::Models::ConversationRelayLanguage>] Per-language TTS and transcription settings.
        #
        #   @param provider [String] Structured voice provider. Must be supplied together with `structured_provider`.
        #
        #   @param structured_provider [Hash{Symbol=>Object}] Provider-specific structured voice settings. Must be supplied together with `pro
        #
        #   @param transcription [Hash{Symbol=>Object}] Not supported for Conversation Relay start requests. Use `transcription_engine`
        #
        #   @param transcription_engine [Symbol, String, Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine] Engine to use for speech recognition. Legacy values `A` - `Google`, `B` - `Telny
        #
        #   @param transcription_engine_config [Telnyx::Models::Calls::ConversationRelayTranscriptionEngineConfig] Engine-specific transcription settings for Conversation Relay. This accepts the
        #
        #   @param tts_provider [String] Text-to-speech provider. If omitted, Telnyx derives it from `voice` or `provider
        #
        #   @param url [String] Public alias for `conversation_relay_url`. Must start with `ws://` or `wss://`.
        #
        #   @param voice [String] The voice to be used by the voice assistant. Currently we support ElevenLabs, Te
        #
        #   @param voice_settings [Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings] The settings associated with the voice selected. `background_audio` sets audio t
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        class Assistant < Telnyx::Internal::Type::BaseModel
          # @!attribute dynamic_variables
          #   Custom key-value parameters forwarded to the Conversation Relay session.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :dynamic_variables, Telnyx::Internal::Type::HashOf[String]

          # @!method initialize(dynamic_variables: nil)
          #   Custom parameters for the Conversation Relay session. Pass key-value data as
          #   `assistant.dynamic_variables` to make it available to the relay session.
          #
          #   @param dynamic_variables [Hash{Symbol=>String}] Custom key-value parameters forwarded to the Conversation Relay session.
        end

        class ConversationRelaySettings < Telnyx::Internal::Type::BaseModel
          # @!attribute url
          #   WebSocket URL for your Conversation Relay server. Must start with `ws://` or
          #   `wss://`.
          #
          #   @return [String]
          required :url, String

          # @!attribute dtmf_detection
          #   Whether to enable DTMF detection during the relay session.
          #
          #   @return [Boolean, nil]
          optional :dtmf_detection, Telnyx::Internal::Type::Boolean

          # @!attribute events
          #   An opt-in array of outbound WebSocket message streams to subscribe to.
          #   Recognized values are `speaker-events` (sends `agentSpeaking` and
          #   `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
          #   carrying the text just played over text-to-speech). When omitted, none of these
          #   messages are sent. Unrecognized values are accepted and ignored. (The TeXML
          #   `<ConversationRelay events="...">` attribute accepts the equivalent
          #   space-separated string, which is normalized to this array.)
          #
          #   @return [Array<String>, nil]
          optional :events, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute interruptible
          #   Controls when caller input can interrupt assistant speech. `any` allows speech
          #   or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          #   only; `dtmf` allows DTMF only.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible, nil]
          optional :interruptible, enum: -> { Telnyx::Calls::ConversationRelayInterruptible }

          # @!attribute interruptible_greeting
          #   Controls when caller input can interrupt assistant speech. `any` allows speech
          #   or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          #   only; `dtmf` allows DTMF only.
          #
          #   @return [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible, nil]
          optional :interruptible_greeting, enum: -> { Telnyx::Calls::ConversationRelayInterruptible }

          # @!attribute languages
          #   Language-specific TTS and transcription settings.
          #
          #   @return [Array<Telnyx::Models::ConversationRelayLanguage>, nil]
          optional :languages, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::ConversationRelayLanguage] }

          # @!method initialize(url:, dtmf_detection: nil, events: nil, interruptible: nil, interruptible_greeting: nil, languages: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::ConversationRelaySettings}
          #   for more details.
          #
          #   Conversation Relay connection settings. This object can provide `url`,
          #   `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
          #   Top-level aliases override nested values when both are present.
          #
          #   @param url [String] WebSocket URL for your Conversation Relay server. Must start with `ws://` or `ws
          #
          #   @param dtmf_detection [Boolean] Whether to enable DTMF detection during the relay session.
          #
          #   @param events [Array<String>] An opt-in array of outbound WebSocket message streams to subscribe to. Recognize
          #
          #   @param interruptible [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible] Controls when caller input can interrupt assistant speech. `any` allows speech o
          #
          #   @param interruptible_greeting [Symbol, Telnyx::Models::Calls::ConversationRelayInterruptible] Controls when caller input can interrupt assistant speech. `any` allows speech o
          #
          #   @param languages [Array<Telnyx::Models::ConversationRelayLanguage>] Language-specific TTS and transcription settings.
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

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::GOOGLE }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TELNYX }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::DEEPGRAM }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::AZURE }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::X_AI }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::ASSEMBLY_AI }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::SPEECHMATICS }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::SONIOX }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::A }

          variant const: -> { Telnyx::Models::Calls::ActionStartConversationRelayParams::TranscriptionEngine::B }

          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::TaggedSymbol, String) }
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
          A = :A
          B = :B

          # @!endgroup
        end

        # The settings associated with the voice selected. `background_audio` sets audio
        # that loops under the relay session for its whole duration.
        module VoiceSettings
          extend Telnyx::Internal::Type::Union

          discriminator :type

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings }

          variant -> { Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings }

          class ElevenLabsVoiceSettings < Telnyx::Models::Calls::ElevenLabsVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class TelnyxVoiceSettings < Telnyx::Models::Calls::TelnyxVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class AwsVoiceSettings < Telnyx::Models::Calls::AwsVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class MinimaxVoiceSettings < Telnyx::Models::MinimaxVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class AzureVoiceSettings < Telnyx::Models::AzureVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class ResembleVoiceSettings < Telnyx::Models::ResembleVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class InworldVoiceSettings < Telnyx::Models::InworldVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class XAIVoiceSettings < Telnyx::Models::XaiVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          class SonioxVoiceSettings < Telnyx::Models::Calls::SonioxVoiceSettings
            # @!attribute background_audio
            #   Background audio that Conversation Relay loops under the relay session. It
            #   starts with the session and stops when the session ends, so no `playback_stop`
            #   command is needed. `volume` applies to `predefined_media` only. An unrecognized
            #   `type` or `predefined_media` name, or a `media_url` value that isn't an absolute
            #   URL, plays silence without returning an error. This is the same setting as the
            #   TeXML `<ConversationRelay>` `backgroundAudioType` and `backgroundAudioValue`
            #   attributes; see
            #   [Background audio](/docs/voice/programmable-voice/texml-verbs/conversationrelay#background-audio).
            #
            #   @return [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName, nil]
            optional :background_audio, union: -> { Telnyx::Calls::ConversationRelayBackgroundAudio }

            # @!method initialize(background_audio: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings}
            #   for more details.
            #
            #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings, Telnyx::Models::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings)]
        end
      end
    end
  end
end
