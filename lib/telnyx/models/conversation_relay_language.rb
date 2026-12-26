# frozen_string_literal: true

module Telnyx
  module Models
    class ConversationRelayLanguage < Telnyx::Internal::Type::BaseModel
      # @!attribute language
      #   BCP 47 language tag for this language configuration.
      #
      #   @return [String]
      required :language, String

      # @!attribute speech_model
      #   Conversation Relay speech model. Prefer
      #   `transcription_engine_config.transcription_model` when configuring
      #   speech-to-text.
      #
      #   @return [String, nil]
      optional :speech_model, String

      # @!attribute transcription_engine
      #   Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      #   `Telnyx` are supported for backward compatibility. When provided in a
      #   Conversation Relay language entry, Telnyx derives `transcription_provider` and
      #   `speech_model` for that language. Any other name is the unique name of a
      #   community-registered STT engine: its key goes in
      #   `transcription_engine_config.api_key_ref` and its model, if any, in
      #   `transcription_engine_config.transcription_model` — see
      #   [Community STT engines](/docs/voice/stt/community-engines).
      #
      #   @return [Symbol, String, Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine, nil]
      optional :transcription_engine, union: -> { Telnyx::ConversationRelayLanguage::TranscriptionEngine }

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

      # @!attribute transcription_provider
      #   Conversation Relay transcription provider name. Prefer `transcription_engine`
      #   when configuring speech-to-text.
      #
      #   @return [String, nil]
      optional :transcription_provider, String

      # @!attribute tts_provider
      #   Text-to-speech provider for this language. If omitted and `voice` is provided,
      #   Telnyx derives the provider from the voice identifier.
      #
      #   @return [String, nil]
      optional :tts_provider, String

      # @!attribute voice
      #   Voice identifier for this language.
      #
      #   @return [String, nil]
      optional :voice, String

      # @!attribute voice_settings
      #   The settings associated with the voice selected. `background_audio` replaces the
      #   session's background audio while this language is active; a language without one
      #   uses the top-level `voice_settings.background_audio`.
      #
      #   @return [Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings, nil]
      optional :voice_settings, union: -> { Telnyx::ConversationRelayLanguage::VoiceSettings }

      # @!method initialize(language:, speech_model: nil, transcription_engine: nil, transcription_engine_config: nil, transcription_provider: nil, tts_provider: nil, voice: nil, voice_settings: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::ConversationRelayLanguage} for more details.
      #
      #   @param language [String] BCP 47 language tag for this language configuration.
      #
      #   @param speech_model [String] Conversation Relay speech model. Prefer `transcription_engine_config.transcripti
      #
      #   @param transcription_engine [Symbol, String, Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine] Engine to use for speech recognition. Legacy values `A` - `Google`, `B` - `Telny
      #
      #   @param transcription_engine_config [Telnyx::Models::Calls::ConversationRelayTranscriptionEngineConfig] Engine-specific transcription settings for Conversation Relay. This accepts the
      #
      #   @param transcription_provider [String] Conversation Relay transcription provider name. Prefer `transcription_engine` wh
      #
      #   @param tts_provider [String] Text-to-speech provider for this language. If omitted and `voice` is provided, T
      #
      #   @param voice [String] Voice identifier for this language.
      #
      #   @param voice_settings [Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings] The settings associated with the voice selected. `background_audio` replaces the

      # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
      # `Telnyx` are supported for backward compatibility. When provided in a
      # Conversation Relay language entry, Telnyx derives `transcription_provider` and
      # `speech_model` for that language. Any other name is the unique name of a
      # community-registered STT engine: its key goes in
      # `transcription_engine_config.api_key_ref` and its model, if any, in
      # `transcription_engine_config.transcription_model` — see
      # [Community STT engines](/docs/voice/stt/community-engines).
      #
      # @see Telnyx::Models::ConversationRelayLanguage#transcription_engine
      module TranscriptionEngine
        extend Telnyx::Internal::Type::Union

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::GOOGLE }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::TELNYX }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::DEEPGRAM }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::AZURE }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::X_AI }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::ASSEMBLY_AI }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::SPEECHMATICS }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::SONIOX }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::A }

        variant const: -> { Telnyx::Models::ConversationRelayLanguage::TranscriptionEngine::B }

        variant String

        # @!method self.variants
        #   @return [Array(Symbol, String)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(Telnyx::ConversationRelayLanguage::TranscriptionEngine::TaggedSymbol, String) }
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

      # The settings associated with the voice selected. `background_audio` replaces the
      # session's background audio while this language is active; a language without one
      # uses the top-level `voice_settings.background_audio`.
      #
      # @see Telnyx::Models::ConversationRelayLanguage#voice_settings
      module VoiceSettings
        extend Telnyx::Internal::Type::Union

        discriminator :type

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings }

        variant -> { Telnyx::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings }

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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings} for
          #   more details.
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings}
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings} for
          #   more details.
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
          #   {Telnyx::Models::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings}
          #   for more details.
          #
          #   @param background_audio [Telnyx::Models::Calls::ConversationRelayBackgroundAudio::PredefinedMedia, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaURL, Telnyx::Models::Calls::ConversationRelayBackgroundAudio::MediaName] Background audio that Conversation Relay loops under the relay session. It start
        end

        # @!method self.variants
        #   @return [Array(Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ElevenLabsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::TelnyxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AwsVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::MinimaxVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::AzureVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::ResembleVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::InworldVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::XAIVoiceSettings, Telnyx::Models::ConversationRelayLanguage::VoiceSettings::SonioxVoiceSettings)]
      end
    end
  end
end
