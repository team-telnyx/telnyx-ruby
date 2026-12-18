# frozen_string_literal: true

module Telnyx
  module Models
    class ConversationRelayEmbeddedConfig < Telnyx::Internal::Type::BaseModel
      # @!attribute url
      #   WebSocket URL for your Conversation Relay server. Must start with `ws://` or
      #   `wss://`.
      #
      #   @return [String]
      required :url, String

      # @!attribute custom_parameters
      #   Custom key-value parameters forwarded to the relay session as assistant dynamic
      #   variables.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :custom_parameters, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

      # @!attribute dtmf_detection
      #   Enable DTMF detection for the relay session.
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
      #   Default language for both text-to-speech and speech recognition.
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

      # @!attribute transcription_engine
      #   Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      #   `Telnyx` are supported for backward compatibility. For Conversation Relay, use
      #   this field with `transcription_engine_config`; the `transcription` object is not
      #   supported. Any other name is the unique name of a community-registered STT
      #   engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
      #   if any, in `transcription_engine_config.transcription_model` — see
      #   [Community STT engines](/docs/voice/stt/community-engines).
      #
      #   @return [Symbol, String, Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine, nil]
      optional :transcription_engine, union: -> { Telnyx::ConversationRelayEmbeddedConfig::TranscriptionEngine }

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
      #   @return [Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::SonioxVoiceSettings, nil]
      optional :voice_settings, union: -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings }

      # @!method initialize(url:, custom_parameters: nil, dtmf_detection: nil, events: nil, greeting: nil, interruptible: nil, interruptible_greeting: nil, interruption_settings: nil, language: nil, languages: nil, provider: nil, structured_provider: nil, transcription_engine: nil, transcription_engine_config: nil, tts_provider: nil, voice: nil, voice_settings: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::ConversationRelayEmbeddedConfig} for more details.
      #
      #   Starts a Conversation Relay session automatically when the answered/dialed call
      #   is answered. This embedded shape is supported on `answer` and `dial`. It uses
      #   public field names (`url`, `dtmf_detection`, `greeting`, `voice`, `language`,
      #   etc.) and maps them to the underlying Conversation Relay action. `client_state`,
      #   `tts_language`, and `transcription_language` inside this object are ignored; use
      #   the parent command's `client_state` and `command_id` fields instead.
      #
      #   @param url [String] WebSocket URL for your Conversation Relay server. Must start with `ws://` or `ws
      #
      #   @param custom_parameters [Hash{Symbol=>Object}] Custom key-value parameters forwarded to the relay session as assistant dynamic
      #
      #   @param dtmf_detection [Boolean] Enable DTMF detection for the relay session.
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
      #   @param language [String] Default language for both text-to-speech and speech recognition.
      #
      #   @param languages [Array<Telnyx::Models::ConversationRelayLanguage>] Per-language TTS and transcription settings.
      #
      #   @param provider [String] Structured voice provider. Must be supplied together with `structured_provider`.
      #
      #   @param structured_provider [Hash{Symbol=>Object}] Provider-specific structured voice settings. Must be supplied together with `pro
      #
      #   @param transcription_engine [Symbol, String, Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine] Engine to use for speech recognition. Legacy values `A` - `Google`, `B` - `Telny
      #
      #   @param transcription_engine_config [Telnyx::Models::Calls::ConversationRelayTranscriptionEngineConfig] Engine-specific transcription settings for Conversation Relay. This accepts the
      #
      #   @param tts_provider [String] Text-to-speech provider. If omitted, Telnyx derives it from `voice` or `provider
      #
      #   @param voice [String] The voice to be used by the voice assistant. Currently we support ElevenLabs, Te
      #
      #   @param voice_settings [Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::SonioxVoiceSettings] The settings associated with the voice selected. `background_audio` sets audio t

      # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      # `Telnyx` are supported for backward compatibility. For Conversation Relay, use
      # this field with `transcription_engine_config`; the `transcription` object is not
      # supported. Any other name is the unique name of a community-registered STT
      # engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
      # if any, in `transcription_engine_config.transcription_model` — see
      # [Community STT engines](/docs/voice/stt/community-engines).
      #
      # @see Telnyx::Models::ConversationRelayEmbeddedConfig#transcription_engine
      module TranscriptionEngine
        extend Telnyx::Internal::Type::Union

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::GOOGLE }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::TELNYX }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::DEEPGRAM }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::AZURE }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::X_AI }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::ASSEMBLY_AI }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::SPEECHMATICS }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::SONIOX }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::A }

        variant const: -> { Telnyx::Models::ConversationRelayEmbeddedConfig::TranscriptionEngine::B }

        variant String

        # @!method self.variants
        #   @return [Array(Symbol, String)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(Telnyx::ConversationRelayEmbeddedConfig::TranscriptionEngine::TaggedSymbol, String) }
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
      #
      # @see Telnyx::Models::ConversationRelayEmbeddedConfig#voice_settings
      module VoiceSettings
        extend Telnyx::Internal::Type::Union

        discriminator :type

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::ElevenLabsVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::TelnyxVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::AwsVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::MinimaxVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::AzureVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::ResembleVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::InworldVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::XAIVoiceSettings }

        variant -> { Telnyx::ConversationRelayEmbeddedConfig::VoiceSettings::SonioxVoiceSettings }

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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ElevenLabsVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::TelnyxVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AwsVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::MinimaxVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AzureVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ResembleVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::InworldVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::XAIVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::SonioxVoiceSettings}
          #   for more details.
          #
          #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
        end

        # @!method self.variants
        #   @return [Array(Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayEmbeddedConfig::VoiceSettings::SonioxVoiceSettings)]
      end
    end
  end
end
