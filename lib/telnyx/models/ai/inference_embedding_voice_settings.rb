# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class InferenceEmbeddingVoiceSettings < Telnyx::Internal::Type::BaseModel
        # @!attribute voice
        #   The voice to be used by the voice assistant. Check the full list of
        #   [available voices](https://developers.telnyx.com/docs/voice/tts/available-voices)
        #   via our voices API. To use ElevenLabs, you must reference your ElevenLabs API
        #   key as an integration secret under the `api_key_ref` field. See
        #   [integration secrets documentation](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
        #   for details. For Telnyx voices, use `Telnyx.<model_id>.<voice_id>` (e.g.
        #   Telnyx.KokoroTTS.af_heart). For Soniox voices, use `Soniox.tts-rt-v2.<voice_id>`
        #   (e.g. Soniox.tts-rt-v2.Emma); every Soniox voice speaks all supported languages.
        #   For ElevenLabs voices, use `ElevenLabs.<model_id>.<voice_id>` (e.g.
        #   `ElevenLabs.eleven_flash_v2_5.cgSgspJ2msm6clMCkdW9`), with the `ElevenLabs`
        #   prefix written exactly as shown. The voice must exist in the ElevenLabs account
        #   behind `api_key_ref`, and `<model_id>` must be a model that voice supports: list
        #   the exact identifiers with the
        #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices)
        #   by passing `provider=elevenlabs` and your ElevenLabs API key. Voices that list
        #   no models, such as instant clones and designed voices, also accept
        #   `ElevenLabs.<voice_id>`, which uses ElevenLabs' default model. With `eleven_v3`
        #   and `eleven_v4` models only `temperature` is applied; `similarity_boost`,
        #   `style`, `use_speaker_boost` and `voice_speed` have no effect. The voice portion
        #   of the identifier supports
        #   [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        #   using mustache syntax (e.g. `Telnyx.Ultra.{{voice_id}}`). The variable is
        #   resolved at call time from your dynamic variables webhook, allowing you to
        #   select the voice dynamically per call.
        #
        #   @return [String]
        required :voice, String

        # @!attribute api_key_ref
        #   The `identifier` for an integration secret
        #   [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
        #   that refers to your ElevenLabs API key. Warning: Free plans are unlikely to work
        #   with this integration.
        #
        #   @return [String, nil]
        optional :api_key_ref, String

        # @!attribute background_audio
        #   Optional background audio to play on the call. Use a predefined media bed, or
        #   supply a looped MP3 URL. If a media URL is chosen in the portal, customers can
        #   preview it before saving.
        #
        #   @return [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName, nil]
        optional :background_audio, union: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio }

        # @!attribute expressive_mode
        #   Enables emotionally expressive speech using SSML emotion tags. When enabled, the
        #   assistant uses audio tags like angry, excited, content, and sad to add emotional
        #   nuance. Only supported for Telnyx Ultra voices.
        #
        #   @return [Boolean, nil]
        optional :expressive_mode, Telnyx::Internal::Type::Boolean

        # @!attribute language
        #   Two-letter ISO 639-1 code of the language the voice synthesizes, for example
        #   `es`. Applies to Soniox and AssemblyAI voices, which speak every language of
        #   their model (AssemblyAI voices speak `en`, `es`, `de`, `fr`, `it`, `pt`). When
        #   unset, the voice synthesizes English.
        #
        #   @return [String, nil]
        optional :language, String, nil?: true

        # @!attribute language_boost
        #   Language hint for speech synthesis. Default is null (no hint). Set to `auto` for
        #   automatic language detection. Used by Telnyx Ultra (`Telnyx.Ultra.*`), Telnyx
        #   Qwen3TTS (`Telnyx.Qwen3TTS.*`) and MiniMax (`Minimax.*`) voices. The accepted
        #   values depend on the voice, and a value the voice does not support is rejected
        #   with a `400`. Telnyx Ultra accepts every listed value except `Afrikaans`,
        #   `Catalan`, `Chinese,Yue`, `Filipino`, `Nynorsk`, `Persian` and `Slovenian`;
        #   `Georgian`, `Kannada`, `Malayalam` and `Tagalog` are accepted only for Telnyx
        #   Ultra. Telnyx Qwen3TTS accepts `auto`, `Chinese`, `English`, `French`, `German`,
        #   `Italian`, `Japanese`, `Korean`, `Portuguese`, `Russian` and `Spanish`. MiniMax
        #   accepts the plain language names except `Bengali`, `Georgian`, `Gujarati`,
        #   `Kannada`, `Malayalam`, `Marathi`, `Māori`, `Punjabi`, `Tagalog` and `Telugu`.
        #   For any other voice, the API accepts every plain language name except the four
        #   that are Telnyx Ultra only; whether the hint has an effect depends on the voice
        #   provider. The regional locales in this list are accepted only by Telnyx Ultra
        #   voices; other voices reject them with a `400`. Supports dynamic variable
        #   templates like `{{caller_language}}`, resolved from the assistant's dynamic
        #   variables at fetch time.
        #
        #   Only Telnyx Ultra voices additionally accept regional locales in
        #   `<base>-<REGION>` form (`es-MX`, `en-GB`, `pt-BR`, …) — the regional locales
        #   Cartesia's Sonic 3 synthesis supports, used to select an accent where the voice
        #   offers one. A regional value is matched case-insensitively and with underscores
        #   normalized (`ES-mx` and `es_mx` both save as `es-MX`); a value that is not a
        #   supported locale is rejected with a `400`. This list mirrors the accepted
        #   regional locales; the plain names above stay accepted.
        #
        #   @return [Symbol, String, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost, nil]
        optional :language_boost, union: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost }

        # @!attribute language_voices
        #   Per-language voice settings for AI Assistants: when the caller's language is
        #   detected, the assistant switches to the matching entry for the rest of the call.
        #   Each entry is a voice settings object plus the two-letter ISO 639-1 `language`
        #   it applies to; fields the entry leaves unset are inherited from these voice
        #   settings, and a detected language with no entry keeps these voice settings. Set
        #   `language_voices` only on the assistant's `voice_settings`, not on a
        #   conversation-flow node. Voice switching runs only while the transcription
        #   language is `auto`, `auto_beta`, or `multi`, and only detections at or above the
        #   runtime confidence gate (default 0.7) switch the voice. Entries cannot use
        #   OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices, and the same
        #   restriction applies to the assistant's own voice: setting `language_voices` is
        #   rejected when the assistant's voice is one of these. An entry's `language` must
        #   be a language its voice speaks, and for Soniox and AssemblyAI voices it is also
        #   the synthesis language. At most 10 entries.
        #
        #   @return [Array<Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice>, nil]
        optional :language_voices,
                 -> {
                   Telnyx::Internal::Type::ArrayOf[Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice]
                 },
                 nil?: true

        # @!attribute similarity_boost
        #   Determines how closely the AI should adhere to the original voice when
        #   attempting to replicate it. Only applicable when using ElevenLabs.
        #
        #   @return [Float, nil]
        optional :similarity_boost, Float

        # @!attribute style
        #   Determines the style exaggeration of the voice. Amplifies speaker style but
        #   consumes additional resources when set above 0. Only applicable when using
        #   ElevenLabs.
        #
        #   @return [Float, nil]
        optional :style, Float

        # @!attribute temperature
        #   Determines how stable the voice is and the randomness between each generation.
        #   Lower values create a broader emotional range; higher values produce more
        #   consistent, monotonous output. Only applicable when using ElevenLabs, where it
        #   sets the voice's stability. When unset, the stability saved on the voice in your
        #   ElevenLabs account applies.
        #
        #   @return [Float, nil]
        optional :temperature, Float

        # @!attribute tool_call_audio
        #   Optional sound played to the caller while the assistant runs a tool (for example
        #   a webhook or MCP tool). It replaces the background audio until the tool
        #   responds, then the background audio resumes. Defaults to null, which plays no
        #   sound; send `null` on update to clear it. Not played in conference calls.
        #
        #   @return [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL, nil]
        optional :tool_call_audio,
                 union: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio },
                 nil?: true

        # @!attribute use_speaker_boost
        #   Amplifies similarity to the original speaker voice. Increases computational load
        #   and latency slightly. Only applicable when using ElevenLabs.
        #
        #   @return [Boolean, nil]
        optional :use_speaker_boost, Telnyx::Internal::Type::Boolean

        # @!attribute voice_speed
        #   The speed of the voice in the range [0.6, 1.5]. 1.0 is the default speed. Larger
        #   numbers make the voice faster, smaller numbers make it slower. Applies to Telnyx
        #   `Ultra` voices; values outside this range are rejected by the synthesis engine.
        #   Soniox voices support a speed range of 0.7 to 1.3. For ElevenLabs voices this
        #   sets the ElevenLabs speed, limited to 0.7 to 1.2: values outside that range are
        #   clamped to the nearest bound.
        #
        #   @return [Float, nil]
        optional :voice_speed, Float

        # @!method initialize(voice:, api_key_ref: nil, background_audio: nil, expressive_mode: nil, language: nil, language_boost: nil, language_voices: nil, similarity_boost: nil, style: nil, temperature: nil, tool_call_audio: nil, use_speaker_boost: nil, voice_speed: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::InferenceEmbeddingVoiceSettings} for more details.
        #
        #   @param voice [String] The voice to be used by the voice assistant. Check the full list of [available v
        #
        #   @param api_key_ref [String] The `identifier` for an integration secret [/v2/integration_secrets](https://dev
        #
        #   @param background_audio [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName] Optional background audio to play on the call. Use a predefined media bed, or su
        #
        #   @param expressive_mode [Boolean] Enables emotionally expressive speech using SSML emotion tags. When enabled, the
        #
        #   @param language [String, nil] Two-letter ISO 639-1 code of the language the voice synthesizes, for example `es
        #
        #   @param language_boost [Symbol, String, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost, nil] Language hint for speech synthesis. Default is null (no hint). Set to `auto` for
        #
        #   @param language_voices [Array<Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice>, nil] Per-language voice settings for AI Assistants: when the caller's language is det
        #
        #   @param similarity_boost [Float] Determines how closely the AI should adhere to the original voice when attemptin
        #
        #   @param style [Float] Determines the style exaggeration of the voice. Amplifies speaker style but cons
        #
        #   @param temperature [Float] Determines how stable the voice is and the randomness between each generation. L
        #
        #   @param tool_call_audio [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL, nil] Optional sound played to the caller while the assistant runs a tool (for example
        #
        #   @param use_speaker_boost [Boolean] Amplifies similarity to the original speaker voice. Increases computational load
        #
        #   @param voice_speed [Float] The speed of the voice in the range [0.6, 1.5]. 1.0 is the default speed. Larger

        # Optional background audio to play on the call. Use a predefined media bed, or
        # supply a looped MP3 URL. If a media URL is chosen in the portal, customers can
        # preview it before saving.
        #
        # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings#background_audio
        module BackgroundAudio
          extend Telnyx::Internal::Type::Union

          variant -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia }

          variant -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL }

          variant -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName }

          class PredefinedMedia < Telnyx::Internal::Type::BaseModel
            # @!attribute type
            #   Select from predefined media options.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type]
            required :type,
                     enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type }

            # @!attribute value
            #   The predefined media to use. `silence` disables background audio.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value]
            required :value,
                     enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value }

            # @!attribute volume
            #   Volume level for the predefined background audio. Supports values from 0.1 to
            #   1.0 in 0.1 increments.
            #
            #   @return [Float, nil]
            optional :volume, Float

            # @!method initialize(type:, value:, volume: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia}
            #   for more details.
            #
            #   @param type [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type] Select from predefined media options.
            #
            #   @param value [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value] The predefined media to use. `silence` disables background audio.
            #
            #   @param volume [Float] Volume level for the predefined background audio. Supports values from 0.1 to 1.

            # Select from predefined media options.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia#type
            module Type
              extend Telnyx::Internal::Type::Enum

              PREDEFINED_MEDIA = :predefined_media

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The predefined media to use. `silence` disables background audio.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia#value
            module Value
              extend Telnyx::Internal::Type::Enum

              SILENCE = :silence
              OFFICE = :office

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class MediaURL < Telnyx::Internal::Type::BaseModel
            # @!attribute type
            #   Provide a direct URL to an MP3 file. The audio will loop during the call.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type]
            required :type, enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type }

            # @!attribute value
            #   HTTPS URL to an MP3 file.
            #
            #   @return [String]
            required :value, String

            # @!method initialize(type:, value:)
            #   @param type [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type] Provide a direct URL to an MP3 file. The audio will loop during the call.
            #
            #   @param value [String] HTTPS URL to an MP3 file.

            # Provide a direct URL to an MP3 file. The audio will loop during the call.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL#type
            module Type
              extend Telnyx::Internal::Type::Enum

              MEDIA_URL = :media_url

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class MediaName < Telnyx::Internal::Type::BaseModel
            # @!attribute type
            #   Reference a previously uploaded media by its name from Telnyx Media Storage.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type]
            required :type, enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type }

            # @!attribute value
            #   The `name` of a media asset created via
            #   [Media Storage API](https://developers.telnyx.com/api/media-storage/create-media-storage).
            #   The audio will loop during the call.
            #
            #   @return [String]
            required :value, String

            # @!method initialize(type:, value:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName}
            #   for more details.
            #
            #   @param type [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type] Reference a previously uploaded media by its name from Telnyx Media Storage.
            #
            #   @param value [String] The `name` of a media asset created via [Media Storage API](https://developers.t

            # Reference a previously uploaded media by its name from Telnyx Media Storage.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName#type
            module Type
              extend Telnyx::Internal::Type::Enum

              MEDIA_NAME = :media_name

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName)]
        end

        # Language hint for speech synthesis. Default is null (no hint). Set to `auto` for
        # automatic language detection. Used by Telnyx Ultra (`Telnyx.Ultra.*`), Telnyx
        # Qwen3TTS (`Telnyx.Qwen3TTS.*`) and MiniMax (`Minimax.*`) voices. The accepted
        # values depend on the voice, and a value the voice does not support is rejected
        # with a `400`. Telnyx Ultra accepts every listed value except `Afrikaans`,
        # `Catalan`, `Chinese,Yue`, `Filipino`, `Nynorsk`, `Persian` and `Slovenian`;
        # `Georgian`, `Kannada`, `Malayalam` and `Tagalog` are accepted only for Telnyx
        # Ultra. Telnyx Qwen3TTS accepts `auto`, `Chinese`, `English`, `French`, `German`,
        # `Italian`, `Japanese`, `Korean`, `Portuguese`, `Russian` and `Spanish`. MiniMax
        # accepts the plain language names except `Bengali`, `Georgian`, `Gujarati`,
        # `Kannada`, `Malayalam`, `Marathi`, `Māori`, `Punjabi`, `Tagalog` and `Telugu`.
        # For any other voice, the API accepts every plain language name except the four
        # that are Telnyx Ultra only; whether the hint has an effect depends on the voice
        # provider. The regional locales in this list are accepted only by Telnyx Ultra
        # voices; other voices reject them with a `400`. Supports dynamic variable
        # templates like `{{caller_language}}`, resolved from the assistant's dynamic
        # variables at fetch time.
        #
        # Only Telnyx Ultra voices additionally accept regional locales in
        # `<base>-<REGION>` form (`es-MX`, `en-GB`, `pt-BR`, …) — the regional locales
        # Cartesia's Sonic 3 synthesis supports, used to select an accent where the voice
        # offers one. A regional value is matched case-insensitively and with underscores
        # normalized (`ES-mx` and `es_mx` both save as `es-MX`); a value that is not a
        # supported locale is rejected with a `400`. This list mirrors the accepted
        # regional locales; the plain names above stay accepted.
        #
        # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings#language_boost
        module LanguageBoost
          extend Telnyx::Internal::Type::Union

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::AUTO }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CHINESE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CHINESE_YUE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ENGLISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ARABIC }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::RUSSIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SPANISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FRENCH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PORTUGUESE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::GERMAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TURKISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::DUTCH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::UKRAINIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::VIETNAMESE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::INDONESIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::JAPANESE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ITALIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::KOREAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::THAI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::POLISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ROMANIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::GREEK }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CZECH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FINNISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HINDI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::BULGARIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::DANISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HEBREW }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::MALAY }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PERSIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SLOVAK }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SWEDISH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CROATIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FILIPINO }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HUNGARIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::NORWEGIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SLOVENIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CATALAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::NYNORSK }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TAMIL }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::AFRIKAANS }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::BENGALI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::GEORGIAN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::GUJARATI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::KANNADA }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::MALAYALAM }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::MARATHI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::M_ORI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PUNJABI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TAGALOG }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TELUGU }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::BG_BG }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::BN_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::CS_CZ }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::DA_DK }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::DE_DE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EL_GR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_AU }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_CA }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_GB }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_IE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_NZ }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_SG }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_US }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::EN_ZA }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ES_ES }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ES_MX }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ES_US }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FI_FI }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FR_CA }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::FR_FR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::GU_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HE_IL }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HI_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HR_HR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::HU_HU }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ID_ID }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::IT_IT }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::JA_JP }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::KA_GE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::KN_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::KO_KR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ML_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::MR_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::MS_MY }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::NL_BE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::NL_NL }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::NO_NO }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::OR_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PA_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PL_PL }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PT_BR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::PT_PT }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::RO_RO }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::RU_RU }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SK_SK }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::SV_SE }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TA_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TE_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TH_TH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TL_PH }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TR_TR }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::UK_UA }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::UR_IN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::VI_VN }

          variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::ZH_CN }

          # A dynamic variable template containing at least one well-formed `{{placeholder}}` (e.g. `{{caller_language}}`), resolved from the assistant's dynamic variables at fetch time.
          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.nilable(T.any(Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol, String)) }
          end

          # @!group

          AUTO = :auto
          CHINESE = :Chinese
          CHINESE_YUE = :"Chinese,Yue"
          ENGLISH = :English
          ARABIC = :Arabic
          RUSSIAN = :Russian
          SPANISH = :Spanish
          FRENCH = :French
          PORTUGUESE = :Portuguese
          GERMAN = :German
          TURKISH = :Turkish
          DUTCH = :Dutch
          UKRAINIAN = :Ukrainian
          VIETNAMESE = :Vietnamese
          INDONESIAN = :Indonesian
          JAPANESE = :Japanese
          ITALIAN = :Italian
          KOREAN = :Korean
          THAI = :Thai
          POLISH = :Polish
          ROMANIAN = :Romanian
          GREEK = :Greek
          CZECH = :Czech
          FINNISH = :Finnish
          HINDI = :Hindi
          BULGARIAN = :Bulgarian
          DANISH = :Danish
          HEBREW = :Hebrew
          MALAY = :Malay
          PERSIAN = :Persian
          SLOVAK = :Slovak
          SWEDISH = :Swedish
          CROATIAN = :Croatian
          FILIPINO = :Filipino
          HUNGARIAN = :Hungarian
          NORWEGIAN = :Norwegian
          SLOVENIAN = :Slovenian
          CATALAN = :Catalan
          NYNORSK = :Nynorsk
          TAMIL = :Tamil
          AFRIKAANS = :Afrikaans
          BENGALI = :Bengali
          GEORGIAN = :Georgian
          GUJARATI = :Gujarati
          KANNADA = :Kannada
          MALAYALAM = :Malayalam
          MARATHI = :Marathi
          M_ORI = :Māori
          PUNJABI = :Punjabi
          TAGALOG = :Tagalog
          TELUGU = :Telugu
          BG_BG = :"bg-BG"
          BN_IN = :"bn-IN"
          CS_CZ = :"cs-CZ"
          DA_DK = :"da-DK"
          DE_DE = :"de-DE"
          EL_GR = :"el-GR"
          EN_AU = :"en-AU"
          EN_CA = :"en-CA"
          EN_GB = :"en-GB"
          EN_IE = :"en-IE"
          EN_IN = :"en-IN"
          EN_NZ = :"en-NZ"
          EN_SG = :"en-SG"
          EN_US = :"en-US"
          EN_ZA = :"en-ZA"
          ES_ES = :"es-ES"
          ES_MX = :"es-MX"
          ES_US = :"es-US"
          FI_FI = :"fi-FI"
          FR_CA = :"fr-CA"
          FR_FR = :"fr-FR"
          GU_IN = :"gu-IN"
          HE_IL = :"he-IL"
          HI_IN = :"hi-IN"
          HR_HR = :"hr-HR"
          HU_HU = :"hu-HU"
          ID_ID = :"id-ID"
          IT_IT = :"it-IT"
          JA_JP = :"ja-JP"
          KA_GE = :"ka-GE"
          KN_IN = :"kn-IN"
          KO_KR = :"ko-KR"
          ML_IN = :"ml-IN"
          MR_IN = :"mr-IN"
          MS_MY = :"ms-MY"
          NL_BE = :"nl-BE"
          NL_NL = :"nl-NL"
          NO_NO = :"no-NO"
          OR_IN = :"or-IN"
          PA_IN = :"pa-IN"
          PL_PL = :"pl-PL"
          PT_BR = :"pt-BR"
          PT_PT = :"pt-PT"
          RO_RO = :"ro-RO"
          RU_RU = :"ru-RU"
          SK_SK = :"sk-SK"
          SV_SE = :"sv-SE"
          TA_IN = :"ta-IN"
          TE_IN = :"te-IN"
          TH_TH = :"th-TH"
          TL_PH = :"tl-PH"
          TR_TR = :"tr-TR"
          UK_UA = :"uk-UA"
          UR_IN = :"ur-IN"
          VI_VN = :"vi-VN"
          ZH_CN = :"zh-CN"

          # @!endgroup
        end

        class LanguageVoice < Telnyx::Internal::Type::BaseModel
          # @!attribute language
          #   Two-letter ISO 639-1 code of the detected language this entry applies to (e.g.
          #   `es`). Also the synthesis language for Soniox and AssemblyAI voices.
          #
          #   @return [String]
          required :language, String

          # @!attribute voice
          #   Voice to speak with, in the same format as voice_settings.voice. Cannot use
          #   OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices.
          #
          #   @return [String]
          required :voice, String

          # @!attribute api_key_ref
          #   The `identifier` for an integration secret that refers to this entry's voice
          #   provider API key, when the entry uses a different provider key than the parent
          #   voice settings. Blank or null inherits the parent key.
          #
          #   @return [String, nil]
          optional :api_key_ref, String, nil?: true

          # @!attribute expressive_mode
          #   Expressive Mode for the entry's voice, as in voice_settings.expressive_mode.
          #   Only supported for Telnyx Ultra and xAI voices.
          #
          #   @return [Boolean, nil]
          optional :expressive_mode, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute language_boost
          #   Language boost for the entry's voice. The accepted values depend on the entry's
          #   voice (the common set below is the superset; the API rejects a value the entry's
          #   voice does not accept). Set to `auto` for automatic language detection. Dynamic
          #   variable templates are only supported on the assistant-level
          #   `voice_settings.language_boost`, not on an entry.
          #
          #   The plain language names here are the common superset; the regional locales in
          #   this list are accepted only when the entry's voice is a Telnyx Ultra voice
          #   (`Telnyx.Ultra.*`), which also accepts them in `<base>-<REGION>` form (`es-MX`,
          #   `en-GB`, …), canonicalized the same way as the parent
          #   `voice_settings.language_boost`.
          #
          #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost, nil]
          optional :language_boost,
                   enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost },
                   nil?: true

          # @!attribute region
          #   ElevenLabs data residency stack that this entry's `api_key_ref` belongs to:
          #   `global` or a two-letter region code (e.g. `eu`). Requires the entry's own
          #   `api_key_ref`.
          #
          #   @return [Symbol, String, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region, nil]
          optional :region, union: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region }

          # @!attribute repetition_penalty
          #   Repetition penalty for the entry's voice; values must be at least 1.0 and at
          #   most 2.0.
          #
          #   @return [Float, nil]
          optional :repetition_penalty, Float, nil?: true

          # @!attribute similarity_boost
          #   Similarity boost for the entry's voice, as in voice_settings.similarity_boost.
          #
          #   @return [Float, nil]
          optional :similarity_boost, Float, nil?: true

          # @!attribute style
          #   Style exaggeration for the entry's voice, as in voice_settings.style.
          #
          #   @return [Float, nil]
          optional :style, Float, nil?: true

          # @!attribute temperature
          #   Stability of the entry's voice, as in voice_settings.temperature.
          #
          #   @return [Float, nil]
          optional :temperature, Float, nil?: true

          # @!attribute top_p
          #   Top-p sampling for the entry's voice; values must be greater than 0 and at most
          #   1.0.
          #
          #   @return [Float, nil]
          optional :top_p, Float, nil?: true

          # @!attribute use_speaker_boost
          #   Speaker boost for the entry's voice, as in voice_settings.use_speaker_boost.
          #
          #   @return [Boolean, nil]
          optional :use_speaker_boost, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute voice_speed
          #   The speed of the voice; unset entries inherit the parent voice_speed. Values
          #   must be greater than 0 and at most 2.0.
          #
          #   @return [Float, nil]
          optional :voice_speed, Float, nil?: true

          # @!method initialize(language:, voice:, api_key_ref: nil, expressive_mode: nil, language_boost: nil, region: nil, repetition_penalty: nil, similarity_boost: nil, style: nil, temperature: nil, top_p: nil, use_speaker_boost: nil, voice_speed: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice} for more
          #   details.
          #
          #   Voice settings the assistant switches to when the caller's language is detected.
          #   Fields left unset are inherited from the parent voice_settings.
          #
          #   @param language [String] Two-letter ISO 639-1 code of the detected language this entry applies to (e.g. `
          #
          #   @param voice [String] Voice to speak with, in the same format as voice_settings.voice. Cannot use Open
          #
          #   @param api_key_ref [String, nil] The `identifier` for an integration secret that refers to this entry's voice pro
          #
          #   @param expressive_mode [Boolean, nil] Expressive Mode for the entry's voice, as in voice_settings.expressive_mode. Onl
          #
          #   @param language_boost [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost, nil] Language boost for the entry's voice. The accepted values depend on the entry's
          #
          #   @param region [Symbol, String, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region, nil] ElevenLabs data residency stack that this entry's `api_key_ref` belongs to: `glo
          #
          #   @param repetition_penalty [Float, nil] Repetition penalty for the entry's voice; values must be at least 1.0 and at mos
          #
          #   @param similarity_boost [Float, nil] Similarity boost for the entry's voice, as in voice_settings.similarity_boost.
          #
          #   @param style [Float, nil] Style exaggeration for the entry's voice, as in voice_settings.style.
          #
          #   @param temperature [Float, nil] Stability of the entry's voice, as in voice_settings.temperature.
          #
          #   @param top_p [Float, nil] Top-p sampling for the entry's voice; values must be greater than 0 and at most
          #
          #   @param use_speaker_boost [Boolean, nil] Speaker boost for the entry's voice, as in voice_settings.use_speaker_boost.
          #
          #   @param voice_speed [Float, nil] The speed of the voice; unset entries inherit the parent voice_speed. Values mus

          # Language boost for the entry's voice. The accepted values depend on the entry's
          # voice (the common set below is the superset; the API rejects a value the entry's
          # voice does not accept). Set to `auto` for automatic language detection. Dynamic
          # variable templates are only supported on the assistant-level
          # `voice_settings.language_boost`, not on an entry.
          #
          # The plain language names here are the common superset; the regional locales in
          # this list are accepted only when the entry's voice is a Telnyx Ultra voice
          # (`Telnyx.Ultra.*`), which also accepts them in `<base>-<REGION>` form (`es-MX`,
          # `en-GB`, …), canonicalized the same way as the parent
          # `voice_settings.language_boost`.
          #
          # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice#language_boost
          module LanguageBoost
            extend Telnyx::Internal::Type::Enum

            AUTO = :auto
            AFRIKAANS = :Afrikaans
            ARABIC = :Arabic
            BENGALI = :Bengali
            BULGARIAN = :Bulgarian
            CATALAN = :Catalan
            CHINESE = :Chinese
            CHINESE_YUE = :"Chinese,Yue"
            CROATIAN = :Croatian
            CZECH = :Czech
            DANISH = :Danish
            DUTCH = :Dutch
            ENGLISH = :English
            FILIPINO = :Filipino
            FINNISH = :Finnish
            FRENCH = :French
            GEORGIAN = :Georgian
            GERMAN = :German
            GREEK = :Greek
            GUJARATI = :Gujarati
            HEBREW = :Hebrew
            HINDI = :Hindi
            HUNGARIAN = :Hungarian
            INDONESIAN = :Indonesian
            ITALIAN = :Italian
            JAPANESE = :Japanese
            KANNADA = :Kannada
            KOREAN = :Korean
            MALAY = :Malay
            MALAYALAM = :Malayalam
            MARATHI = :Marathi
            M_ORI = :Māori
            NORWEGIAN = :Norwegian
            NYNORSK = :Nynorsk
            PERSIAN = :Persian
            POLISH = :Polish
            PORTUGUESE = :Portuguese
            PUNJABI = :Punjabi
            ROMANIAN = :Romanian
            RUSSIAN = :Russian
            SLOVAK = :Slovak
            SLOVENIAN = :Slovenian
            SPANISH = :Spanish
            SWEDISH = :Swedish
            TAGALOG = :Tagalog
            TAMIL = :Tamil
            TELUGU = :Telugu
            THAI = :Thai
            TURKISH = :Turkish
            UKRAINIAN = :Ukrainian
            VIETNAMESE = :Vietnamese
            BG_BG = :"bg-BG"
            BN_IN = :"bn-IN"
            CS_CZ = :"cs-CZ"
            DA_DK = :"da-DK"
            DE_DE = :"de-DE"
            EL_GR = :"el-GR"
            EN_AU = :"en-AU"
            EN_CA = :"en-CA"
            EN_GB = :"en-GB"
            EN_IE = :"en-IE"
            EN_IN = :"en-IN"
            EN_NZ = :"en-NZ"
            EN_SG = :"en-SG"
            EN_US = :"en-US"
            EN_ZA = :"en-ZA"
            ES_ES = :"es-ES"
            ES_MX = :"es-MX"
            ES_US = :"es-US"
            FI_FI = :"fi-FI"
            FR_CA = :"fr-CA"
            FR_FR = :"fr-FR"
            GU_IN = :"gu-IN"
            HE_IL = :"he-IL"
            HI_IN = :"hi-IN"
            HR_HR = :"hr-HR"
            HU_HU = :"hu-HU"
            ID_ID = :"id-ID"
            IT_IT = :"it-IT"
            JA_JP = :"ja-JP"
            KA_GE = :"ka-GE"
            KN_IN = :"kn-IN"
            KO_KR = :"ko-KR"
            ML_IN = :"ml-IN"
            MR_IN = :"mr-IN"
            MS_MY = :"ms-MY"
            NL_BE = :"nl-BE"
            NL_NL = :"nl-NL"
            NO_NO = :"no-NO"
            OR_IN = :"or-IN"
            PA_IN = :"pa-IN"
            PL_PL = :"pl-PL"
            PT_BR = :"pt-BR"
            PT_PT = :"pt-PT"
            RO_RO = :"ro-RO"
            RU_RU = :"ru-RU"
            SK_SK = :"sk-SK"
            SV_SE = :"sv-SE"
            TA_IN = :"ta-IN"
            TE_IN = :"te-IN"
            TH_TH = :"th-TH"
            TL_PH = :"tl-PH"
            TR_TR = :"tr-TR"
            UK_UA = :"uk-UA"
            UR_IN = :"ur-IN"
            VI_VN = :"vi-VN"
            ZH_CN = :"zh-CN"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # ElevenLabs data residency stack that this entry's `api_key_ref` belongs to:
          # `global` or a two-letter region code (e.g. `eu`). Requires the entry's own
          # `api_key_ref`.
          #
          # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice#region
          module Region
            extend Telnyx::Internal::Type::Union

            variant const: -> { Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::GLOBAL }

            # A lowercase two-letter data residency code.
            variant String

            # @!method self.variants
            #   @return [Array(Symbol, String)]

            define_sorbet_constant!(:Variants) do
              T.type_alias { T.nilable(T.any(Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::TaggedSymbol, String)) }
            end

            # @!group

            GLOBAL = :global

            # @!endgroup
          end
        end

        # Optional sound played to the caller while the assistant runs a tool (for example
        # a webhook or MCP tool). It replaces the background audio until the tool
        # responds, then the background audio resumes. Defaults to null, which plays no
        # sound; send `null` on update to clear it. Not played in conference calls.
        #
        # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings#tool_call_audio
        module ToolCallAudio
          extend Telnyx::Internal::Type::Union

          variant -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia }

          variant -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL }

          class PredefinedMedia < Telnyx::Internal::Type::BaseModel
            # @!attribute type
            #   Select from predefined media options.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type]
            required :type,
                     enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type }

            # @!attribute value
            #   The predefined media to use. `typing` plays a keyboard typing sound.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value]
            required :value,
                     enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value }

            # @!attribute volume
            #   Volume level for the predefined media. Supports values from 0.0 to 1.0 in 0.1
            #   increments. `0.0` plays no sound.
            #
            #   @return [Float, nil]
            optional :volume, Float

            # @!method initialize(type:, value:, volume: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia}
            #   for more details.
            #
            #   @param type [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type] Select from predefined media options.
            #
            #   @param value [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value] The predefined media to use. `typing` plays a keyboard typing sound.
            #
            #   @param volume [Float] Volume level for the predefined media. Supports values from 0.0 to 1.0 in 0.1 in

            # Select from predefined media options.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia#type
            module Type
              extend Telnyx::Internal::Type::Enum

              PREDEFINED_MEDIA = :predefined_media

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The predefined media to use. `typing` plays a keyboard typing sound.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia#value
            module Value
              extend Telnyx::Internal::Type::Enum

              TYPING = :typing

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class MediaURL < Telnyx::Internal::Type::BaseModel
            # @!attribute type
            #   Provide a direct URL to an MP3 file. The audio loops while the tool runs.
            #
            #   @return [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type]
            required :type, enum: -> { Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type }

            # @!attribute value
            #   HTTPS URL to an MP3 file.
            #
            #   @return [String]
            required :value, String

            # @!method initialize(type:, value:)
            #   @param type [Symbol, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type] Provide a direct URL to an MP3 file. The audio loops while the tool runs.
            #
            #   @param value [String] HTTPS URL to an MP3 file.

            # Provide a direct URL to an MP3 file. The audio loops while the tool runs.
            #
            # @see Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL#type
            module Type
              extend Telnyx::Internal::Type::Enum

              MEDIA_URL = :media_url

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia, Telnyx::Models::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL)]
        end
      end
    end
  end
end
