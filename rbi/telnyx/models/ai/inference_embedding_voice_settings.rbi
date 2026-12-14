# typed: strong

module Telnyx
  module Models
    module AI
      class InferenceEmbeddingVoiceSettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AI::InferenceEmbeddingVoiceSettings,
              Telnyx::Internal::AnyHash
            )
          end

        # The voice to be used by the voice assistant. Check the full list of
        # [available voices](https://developers.telnyx.com/docs/voice/tts/available-voices)
        # via our voices API. To use ElevenLabs, you must reference your ElevenLabs API
        # key as an integration secret under the `api_key_ref` field. See
        # [integration secrets documentation](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
        # for details. For Telnyx voices, use `Telnyx.<model_id>.<voice_id>` (e.g.
        # Telnyx.KokoroTTS.af_heart). For Soniox voices, use `Soniox.tts-rt-v2.<voice_id>`
        # (e.g. Soniox.tts-rt-v2.Emma); every Soniox voice speaks all supported languages.
        # For ElevenLabs voices, use `ElevenLabs.<model_id>.<voice_id>` (e.g.
        # `ElevenLabs.eleven_flash_v2_5.cgSgspJ2msm6clMCkdW9`), with the `ElevenLabs`
        # prefix written exactly as shown. The voice must exist in the ElevenLabs account
        # behind `api_key_ref`, and `<model_id>` must be a model that voice supports: list
        # the exact identifiers with the
        # [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices)
        # by passing `provider=elevenlabs` and your ElevenLabs API key. Voices that list
        # no models, such as instant clones and designed voices, also accept
        # `ElevenLabs.<voice_id>`, which uses ElevenLabs' default model. With `eleven_v3`
        # and `eleven_v4` models only `temperature` is applied; `similarity_boost`,
        # `style`, `use_speaker_boost` and `voice_speed` have no effect. The voice portion
        # of the identifier supports
        # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        # using mustache syntax (e.g. `Telnyx.Ultra.{{voice_id}}`). The variable is
        # resolved at call time from your dynamic variables webhook, allowing you to
        # select the voice dynamically per call.
        sig { returns(String) }
        attr_accessor :voice

        # The `identifier` for an integration secret
        # [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
        # that refers to your ElevenLabs API key. Warning: Free plans are unlikely to work
        # with this integration.
        sig { returns(T.nilable(String)) }
        attr_reader :api_key_ref

        sig { params(api_key_ref: String).void }
        attr_writer :api_key_ref

        # Optional background audio to play on the call. Use a predefined media bed, or
        # supply a looped MP3 URL. If a media URL is chosen in the portal, customers can
        # preview it before saving.
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName
              )
            )
          )
        end
        attr_reader :background_audio

        sig do
          params(
            background_audio:
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::OrHash,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::OrHash,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::OrHash
              )
          ).void
        end
        attr_writer :background_audio

        # Enables emotionally expressive speech using SSML emotion tags. When enabled, the
        # assistant uses audio tags like angry, excited, content, and sad to add emotional
        # nuance. Only supported for Telnyx Ultra voices.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :expressive_mode

        sig { params(expressive_mode: T::Boolean).void }
        attr_writer :expressive_mode

        # Two-letter ISO 639-1 code of the language the voice synthesizes, for example
        # `es`. Applies to Soniox and AssemblyAI voices, which speak every language of
        # their model (AssemblyAI voices speak `en`, `es`, `de`, `fr`, `it`, `pt`). When
        # unset, the voice synthesizes English.
        sig { returns(T.nilable(String)) }
        attr_accessor :language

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
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::OrSymbol,
                String
              )
            )
          )
        end
        attr_reader :language_boost

        sig do
          params(
            language_boost:
              T.nilable(
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::OrSymbol,
                  String
                )
              )
          ).void
        end
        attr_writer :language_boost

        # Per-language voice settings for AI Assistants: when the caller's language is
        # detected, the assistant switches to the matching entry for the rest of the call.
        # Each entry is a voice settings object plus the two-letter ISO 639-1 `language`
        # it applies to; fields the entry leaves unset are inherited from these voice
        # settings, and a detected language with no entry keeps these voice settings. Set
        # `language_voices` only on the assistant's `voice_settings`, not on a
        # conversation-flow node. Voice switching runs only while the transcription
        # language is `auto`, `auto_beta`, or `multi`, and only detections at or above the
        # runtime confidence gate (default 0.7) switch the voice. Entries cannot use
        # OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices, and the same
        # restriction applies to the assistant's own voice: setting `language_voices` is
        # rejected when the assistant's voice is one of these. An entry's `language` must
        # be a language its voice speaks, and for Soniox and AssemblyAI voices it is also
        # the synthesis language. At most 10 entries.
        sig do
          returns(
            T.nilable(
              T::Array[
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice
              ]
            )
          )
        end
        attr_accessor :language_voices

        # Determines how closely the AI should adhere to the original voice when
        # attempting to replicate it. Only applicable when using ElevenLabs.
        sig { returns(T.nilable(Float)) }
        attr_reader :similarity_boost

        sig { params(similarity_boost: Float).void }
        attr_writer :similarity_boost

        # Determines the style exaggeration of the voice. Amplifies speaker style but
        # consumes additional resources when set above 0. Only applicable when using
        # ElevenLabs.
        sig { returns(T.nilable(Float)) }
        attr_reader :style

        sig { params(style: Float).void }
        attr_writer :style

        # Determines how stable the voice is and the randomness between each generation.
        # Lower values create a broader emotional range; higher values produce more
        # consistent, monotonous output. Only applicable when using ElevenLabs, where it
        # sets the voice's stability. When unset, the stability saved on the voice in your
        # ElevenLabs account applies.
        sig { returns(T.nilable(Float)) }
        attr_reader :temperature

        sig { params(temperature: Float).void }
        attr_writer :temperature

        # Optional sound played to the caller while the assistant runs a tool (for example
        # a webhook or MCP tool). It replaces the background audio until the tool
        # responds, then the background audio resumes. Defaults to null, which plays no
        # sound; send `null` on update to clear it. Not played in conference calls.
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL
              )
            )
          )
        end
        attr_accessor :tool_call_audio

        # Amplifies similarity to the original speaker voice. Increases computational load
        # and latency slightly. Only applicable when using ElevenLabs.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :use_speaker_boost

        sig { params(use_speaker_boost: T::Boolean).void }
        attr_writer :use_speaker_boost

        # The speed of the voice in the range [0.6, 1.5]. 1.0 is the default speed. Larger
        # numbers make the voice faster, smaller numbers make it slower. Applies to Telnyx
        # `Ultra` voices; values outside this range are rejected by the synthesis engine.
        # Soniox voices support a speed range of 0.7 to 1.3. For ElevenLabs voices this
        # sets the ElevenLabs speed, limited to 0.7 to 1.2: values outside that range are
        # clamped to the nearest bound.
        sig { returns(T.nilable(Float)) }
        attr_reader :voice_speed

        sig { params(voice_speed: Float).void }
        attr_writer :voice_speed

        sig do
          params(
            voice: String,
            api_key_ref: String,
            background_audio:
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::OrHash,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::OrHash,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::OrHash
              ),
            expressive_mode: T::Boolean,
            language: T.nilable(String),
            language_boost:
              T.nilable(
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::OrSymbol,
                  String
                )
              ),
            language_voices:
              T.nilable(
                T::Array[
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::OrHash
                ]
              ),
            similarity_boost: Float,
            style: Float,
            temperature: Float,
            tool_call_audio:
              T.nilable(
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::OrHash,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::OrHash
                )
              ),
            use_speaker_boost: T::Boolean,
            voice_speed: Float
          ).returns(T.attached_class)
        end
        def self.new(
          # The voice to be used by the voice assistant. Check the full list of
          # [available voices](https://developers.telnyx.com/docs/voice/tts/available-voices)
          # via our voices API. To use ElevenLabs, you must reference your ElevenLabs API
          # key as an integration secret under the `api_key_ref` field. See
          # [integration secrets documentation](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
          # for details. For Telnyx voices, use `Telnyx.<model_id>.<voice_id>` (e.g.
          # Telnyx.KokoroTTS.af_heart). For Soniox voices, use `Soniox.tts-rt-v2.<voice_id>`
          # (e.g. Soniox.tts-rt-v2.Emma); every Soniox voice speaks all supported languages.
          # For ElevenLabs voices, use `ElevenLabs.<model_id>.<voice_id>` (e.g.
          # `ElevenLabs.eleven_flash_v2_5.cgSgspJ2msm6clMCkdW9`), with the `ElevenLabs`
          # prefix written exactly as shown. The voice must exist in the ElevenLabs account
          # behind `api_key_ref`, and `<model_id>` must be a model that voice supports: list
          # the exact identifiers with the
          # [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices)
          # by passing `provider=elevenlabs` and your ElevenLabs API key. Voices that list
          # no models, such as instant clones and designed voices, also accept
          # `ElevenLabs.<voice_id>`, which uses ElevenLabs' default model. With `eleven_v3`
          # and `eleven_v4` models only `temperature` is applied; `similarity_boost`,
          # `style`, `use_speaker_boost` and `voice_speed` have no effect. The voice portion
          # of the identifier supports
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # using mustache syntax (e.g. `Telnyx.Ultra.{{voice_id}}`). The variable is
          # resolved at call time from your dynamic variables webhook, allowing you to
          # select the voice dynamically per call.
          voice:,
          # The `identifier` for an integration secret
          # [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
          # that refers to your ElevenLabs API key. Warning: Free plans are unlikely to work
          # with this integration.
          api_key_ref: nil,
          # Optional background audio to play on the call. Use a predefined media bed, or
          # supply a looped MP3 URL. If a media URL is chosen in the portal, customers can
          # preview it before saving.
          background_audio: nil,
          # Enables emotionally expressive speech using SSML emotion tags. When enabled, the
          # assistant uses audio tags like angry, excited, content, and sad to add emotional
          # nuance. Only supported for Telnyx Ultra voices.
          expressive_mode: nil,
          # Two-letter ISO 639-1 code of the language the voice synthesizes, for example
          # `es`. Applies to Soniox and AssemblyAI voices, which speak every language of
          # their model (AssemblyAI voices speak `en`, `es`, `de`, `fr`, `it`, `pt`). When
          # unset, the voice synthesizes English.
          language: nil,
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
          language_boost: nil,
          # Per-language voice settings for AI Assistants: when the caller's language is
          # detected, the assistant switches to the matching entry for the rest of the call.
          # Each entry is a voice settings object plus the two-letter ISO 639-1 `language`
          # it applies to; fields the entry leaves unset are inherited from these voice
          # settings, and a detected language with no entry keeps these voice settings. Set
          # `language_voices` only on the assistant's `voice_settings`, not on a
          # conversation-flow node. Voice switching runs only while the transcription
          # language is `auto`, `auto_beta`, or `multi`, and only detections at or above the
          # runtime confidence gate (default 0.7) switch the voice. Entries cannot use
          # OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices, and the same
          # restriction applies to the assistant's own voice: setting `language_voices` is
          # rejected when the assistant's voice is one of these. An entry's `language` must
          # be a language its voice speaks, and for Soniox and AssemblyAI voices it is also
          # the synthesis language. At most 10 entries.
          language_voices: nil,
          # Determines how closely the AI should adhere to the original voice when
          # attempting to replicate it. Only applicable when using ElevenLabs.
          similarity_boost: nil,
          # Determines the style exaggeration of the voice. Amplifies speaker style but
          # consumes additional resources when set above 0. Only applicable when using
          # ElevenLabs.
          style: nil,
          # Determines how stable the voice is and the randomness between each generation.
          # Lower values create a broader emotional range; higher values produce more
          # consistent, monotonous output. Only applicable when using ElevenLabs, where it
          # sets the voice's stability. When unset, the stability saved on the voice in your
          # ElevenLabs account applies.
          temperature: nil,
          # Optional sound played to the caller while the assistant runs a tool (for example
          # a webhook or MCP tool). It replaces the background audio until the tool
          # responds, then the background audio resumes. Defaults to null, which plays no
          # sound; send `null` on update to clear it. Not played in conference calls.
          tool_call_audio: nil,
          # Amplifies similarity to the original speaker voice. Increases computational load
          # and latency slightly. Only applicable when using ElevenLabs.
          use_speaker_boost: nil,
          # The speed of the voice in the range [0.6, 1.5]. 1.0 is the default speed. Larger
          # numbers make the voice faster, smaller numbers make it slower. Applies to Telnyx
          # `Ultra` voices; values outside this range are rejected by the synthesis engine.
          # Soniox voices support a speed range of 0.7 to 1.3. For ElevenLabs voices this
          # sets the ElevenLabs speed, limited to 0.7 to 1.2: values outside that range are
          # clamped to the nearest bound.
          voice_speed: nil
        )
        end

        sig do
          override.returns(
            {
              voice: String,
              api_key_ref: String,
              background_audio:
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName
                ),
              expressive_mode: T::Boolean,
              language: T.nilable(String),
              language_boost:
                T.nilable(
                  T.any(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::OrSymbol,
                    String
                  )
                ),
              language_voices:
                T.nilable(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice
                  ]
                ),
              similarity_boost: Float,
              style: Float,
              temperature: Float,
              tool_call_audio:
                T.nilable(
                  T.any(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL
                  )
                ),
              use_speaker_boost: T::Boolean,
              voice_speed: Float
            }
          )
        end
        def to_hash
        end

        # Optional background audio to play on the call. Use a predefined media bed, or
        # supply a looped MP3 URL. If a media URL is chosen in the portal, customers can
        # preview it before saving.
        module BackgroundAudio
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName
              )
            end

          class PredefinedMedia < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia,
                  Telnyx::Internal::AnyHash
                )
              end

            # Select from predefined media options.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type::OrSymbol
              )
            end
            attr_accessor :type

            # The predefined media to use. `silence` disables background audio.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::OrSymbol
              )
            end
            attr_accessor :value

            # Volume level for the predefined background audio. Supports values from 0.1 to
            # 1.0 in 0.1 increments.
            sig { returns(T.nilable(Float)) }
            attr_reader :volume

            sig { params(volume: Float).void }
            attr_writer :volume

            sig do
              params(
                type:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type::OrSymbol,
                value:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::OrSymbol,
                volume: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # Select from predefined media options.
              type:,
              # The predefined media to use. `silence` disables background audio.
              value:,
              # Volume level for the predefined background audio. Supports values from 0.1 to
              # 1.0 in 0.1 increments.
              volume: nil
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type::OrSymbol,
                  value:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::OrSymbol,
                  volume: Float
                }
              )
            end
            def to_hash
            end

            # Select from predefined media options.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREDEFINED_MEDIA =
                T.let(
                  :predefined_media,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # The predefined media to use. `silence` disables background audio.
            module Value
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SILENCE =
                T.let(
                  :silence,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::TaggedSymbol
                )
              OFFICE =
                T.let(
                  :office,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::PredefinedMedia::Value::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class MediaURL < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL,
                  Telnyx::Internal::AnyHash
                )
              end

            # Provide a direct URL to an MP3 file. The audio will loop during the call.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type::OrSymbol
              )
            end
            attr_accessor :type

            # HTTPS URL to an MP3 file.
            sig { returns(String) }
            attr_accessor :value

            sig do
              params(
                type:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type::OrSymbol,
                value: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Provide a direct URL to an MP3 file. The audio will loop during the call.
              type:,
              # HTTPS URL to an MP3 file.
              value:
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type::OrSymbol,
                  value: String
                }
              )
            end
            def to_hash
            end

            # Provide a direct URL to an MP3 file. The audio will loop during the call.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MEDIA_URL =
                T.let(
                  :media_url,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaURL::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class MediaName < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName,
                  Telnyx::Internal::AnyHash
                )
              end

            # Reference a previously uploaded media by its name from Telnyx Media Storage.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type::OrSymbol
              )
            end
            attr_accessor :type

            # The `name` of a media asset created via
            # [Media Storage API](https://developers.telnyx.com/api/media-storage/create-media-storage).
            # The audio will loop during the call.
            sig { returns(String) }
            attr_accessor :value

            sig do
              params(
                type:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type::OrSymbol,
                value: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Reference a previously uploaded media by its name from Telnyx Media Storage.
              type:,
              # The `name` of a media asset created via
              # [Media Storage API](https://developers.telnyx.com/api/media-storage/create-media-storage).
              # The audio will loop during the call.
              value:
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type::OrSymbol,
                  value: String
                }
              )
            end
            def to_hash
            end

            # Reference a previously uploaded media by its name from Telnyx Media Storage.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MEDIA_NAME =
                T.let(
                  :media_name,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::MediaName::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::InferenceEmbeddingVoiceSettings::BackgroundAudio::Variants
              ]
            )
          end
          def self.variants
          end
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
        module LanguageBoost
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.nilable(
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol,
                  String
                )
              )
            end

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::Variants
              ]
            )
          end
          def self.variants
          end

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO =
            T.let(
              :auto,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CHINESE =
            T.let(
              :Chinese,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CHINESE_YUE =
            T.let(
              :"Chinese,Yue",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ENGLISH =
            T.let(
              :English,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ARABIC =
            T.let(
              :Arabic,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          RUSSIAN =
            T.let(
              :Russian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SPANISH =
            T.let(
              :Spanish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FRENCH =
            T.let(
              :French,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PORTUGUESE =
            T.let(
              :Portuguese,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          GERMAN =
            T.let(
              :German,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TURKISH =
            T.let(
              :Turkish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          DUTCH =
            T.let(
              :Dutch,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          UKRAINIAN =
            T.let(
              :Ukrainian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          VIETNAMESE =
            T.let(
              :Vietnamese,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          INDONESIAN =
            T.let(
              :Indonesian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          JAPANESE =
            T.let(
              :Japanese,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ITALIAN =
            T.let(
              :Italian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          KOREAN =
            T.let(
              :Korean,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          THAI =
            T.let(
              :Thai,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          POLISH =
            T.let(
              :Polish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ROMANIAN =
            T.let(
              :Romanian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          GREEK =
            T.let(
              :Greek,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CZECH =
            T.let(
              :Czech,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FINNISH =
            T.let(
              :Finnish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HINDI =
            T.let(
              :Hindi,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          BULGARIAN =
            T.let(
              :Bulgarian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          DANISH =
            T.let(
              :Danish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HEBREW =
            T.let(
              :Hebrew,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          MALAY =
            T.let(
              :Malay,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PERSIAN =
            T.let(
              :Persian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SLOVAK =
            T.let(
              :Slovak,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SWEDISH =
            T.let(
              :Swedish,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CROATIAN =
            T.let(
              :Croatian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FILIPINO =
            T.let(
              :Filipino,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HUNGARIAN =
            T.let(
              :Hungarian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          NORWEGIAN =
            T.let(
              :Norwegian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SLOVENIAN =
            T.let(
              :Slovenian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CATALAN =
            T.let(
              :Catalan,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          NYNORSK =
            T.let(
              :Nynorsk,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TAMIL =
            T.let(
              :Tamil,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          AFRIKAANS =
            T.let(
              :Afrikaans,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          BENGALI =
            T.let(
              :Bengali,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          GEORGIAN =
            T.let(
              :Georgian,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          GUJARATI =
            T.let(
              :Gujarati,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          KANNADA =
            T.let(
              :Kannada,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          MALAYALAM =
            T.let(
              :Malayalam,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          MARATHI =
            T.let(
              :Marathi,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          M_ORI =
            T.let(
              :Māori,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PUNJABI =
            T.let(
              :Punjabi,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TAGALOG =
            T.let(
              :Tagalog,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TELUGU =
            T.let(
              :Telugu,
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          BG_BG =
            T.let(
              :"bg-BG",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          BN_IN =
            T.let(
              :"bn-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          CS_CZ =
            T.let(
              :"cs-CZ",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          DA_DK =
            T.let(
              :"da-DK",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          DE_DE =
            T.let(
              :"de-DE",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EL_GR =
            T.let(
              :"el-GR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_AU =
            T.let(
              :"en-AU",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_CA =
            T.let(
              :"en-CA",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_GB =
            T.let(
              :"en-GB",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_IE =
            T.let(
              :"en-IE",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_IN =
            T.let(
              :"en-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_NZ =
            T.let(
              :"en-NZ",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_SG =
            T.let(
              :"en-SG",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_US =
            T.let(
              :"en-US",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          EN_ZA =
            T.let(
              :"en-ZA",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ES_ES =
            T.let(
              :"es-ES",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ES_MX =
            T.let(
              :"es-MX",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ES_US =
            T.let(
              :"es-US",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FI_FI =
            T.let(
              :"fi-FI",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FR_CA =
            T.let(
              :"fr-CA",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          FR_FR =
            T.let(
              :"fr-FR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          GU_IN =
            T.let(
              :"gu-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HE_IL =
            T.let(
              :"he-IL",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HI_IN =
            T.let(
              :"hi-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HR_HR =
            T.let(
              :"hr-HR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          HU_HU =
            T.let(
              :"hu-HU",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ID_ID =
            T.let(
              :"id-ID",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          IT_IT =
            T.let(
              :"it-IT",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          JA_JP =
            T.let(
              :"ja-JP",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          KA_GE =
            T.let(
              :"ka-GE",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          KN_IN =
            T.let(
              :"kn-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          KO_KR =
            T.let(
              :"ko-KR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ML_IN =
            T.let(
              :"ml-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          MR_IN =
            T.let(
              :"mr-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          MS_MY =
            T.let(
              :"ms-MY",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          NL_BE =
            T.let(
              :"nl-BE",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          NL_NL =
            T.let(
              :"nl-NL",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          NO_NO =
            T.let(
              :"no-NO",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          OR_IN =
            T.let(
              :"or-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PA_IN =
            T.let(
              :"pa-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PL_PL =
            T.let(
              :"pl-PL",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PT_BR =
            T.let(
              :"pt-BR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          PT_PT =
            T.let(
              :"pt-PT",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          RO_RO =
            T.let(
              :"ro-RO",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          RU_RU =
            T.let(
              :"ru-RU",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SK_SK =
            T.let(
              :"sk-SK",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          SV_SE =
            T.let(
              :"sv-SE",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TA_IN =
            T.let(
              :"ta-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TE_IN =
            T.let(
              :"te-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TH_TH =
            T.let(
              :"th-TH",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TL_PH =
            T.let(
              :"tl-PH",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          TR_TR =
            T.let(
              :"tr-TR",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          UK_UA =
            T.let(
              :"uk-UA",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          UR_IN =
            T.let(
              :"ur-IN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          VI_VN =
            T.let(
              :"vi-VN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
          ZH_CN =
            T.let(
              :"zh-CN",
              Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageBoost::TaggedSymbol
            )
        end

        class LanguageVoice < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice,
                Telnyx::Internal::AnyHash
              )
            end

          # Two-letter ISO 639-1 code of the detected language this entry applies to (e.g.
          # `es`). Also the synthesis language for Soniox and AssemblyAI voices.
          sig { returns(String) }
          attr_accessor :language

          # Voice to speak with, in the same format as voice_settings.voice. Cannot use
          # OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices.
          sig { returns(String) }
          attr_accessor :voice

          # The `identifier` for an integration secret that refers to this entry's voice
          # provider API key, when the entry uses a different provider key than the parent
          # voice settings. Blank or null inherits the parent key.
          sig { returns(T.nilable(String)) }
          attr_accessor :api_key_ref

          # Expressive Mode for the entry's voice, as in voice_settings.expressive_mode.
          # Only supported for Telnyx Ultra and xAI voices.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :expressive_mode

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
          sig do
            returns(
              T.nilable(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::OrSymbol
              )
            )
          end
          attr_accessor :language_boost

          # ElevenLabs data residency stack that this entry's `api_key_ref` belongs to:
          # `global` or a two-letter region code (e.g. `eu`). Requires the entry's own
          # `api_key_ref`.
          sig do
            returns(
              T.nilable(
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::OrSymbol,
                  String
                )
              )
            )
          end
          attr_reader :region

          sig do
            params(
              region:
                T.nilable(
                  T.any(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::OrSymbol,
                    String
                  )
                )
            ).void
          end
          attr_writer :region

          # Repetition penalty for the entry's voice; values must be at least 1.0 and at
          # most 2.0.
          sig { returns(T.nilable(Float)) }
          attr_accessor :repetition_penalty

          # Similarity boost for the entry's voice, as in voice_settings.similarity_boost.
          sig { returns(T.nilable(Float)) }
          attr_accessor :similarity_boost

          # Style exaggeration for the entry's voice, as in voice_settings.style.
          sig { returns(T.nilable(Float)) }
          attr_accessor :style

          # Stability of the entry's voice, as in voice_settings.temperature.
          sig { returns(T.nilable(Float)) }
          attr_accessor :temperature

          # Top-p sampling for the entry's voice; values must be greater than 0 and at most
          # 1.0.
          sig { returns(T.nilable(Float)) }
          attr_accessor :top_p

          # Speaker boost for the entry's voice, as in voice_settings.use_speaker_boost.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :use_speaker_boost

          # The speed of the voice; unset entries inherit the parent voice_speed. Values
          # must be greater than 0 and at most 2.0.
          sig { returns(T.nilable(Float)) }
          attr_accessor :voice_speed

          # Voice settings the assistant switches to when the caller's language is detected.
          # Fields left unset are inherited from the parent voice_settings.
          sig do
            params(
              language: String,
              voice: String,
              api_key_ref: T.nilable(String),
              expressive_mode: T.nilable(T::Boolean),
              language_boost:
                T.nilable(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::OrSymbol
                ),
              region:
                T.nilable(
                  T.any(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::OrSymbol,
                    String
                  )
                ),
              repetition_penalty: T.nilable(Float),
              similarity_boost: T.nilable(Float),
              style: T.nilable(Float),
              temperature: T.nilable(Float),
              top_p: T.nilable(Float),
              use_speaker_boost: T.nilable(T::Boolean),
              voice_speed: T.nilable(Float)
            ).returns(T.attached_class)
          end
          def self.new(
            # Two-letter ISO 639-1 code of the detected language this entry applies to (e.g.
            # `es`). Also the synthesis language for Soniox and AssemblyAI voices.
            language:,
            # Voice to speak with, in the same format as voice_settings.voice. Cannot use
            # OpenAI Live, PersonaPlex, NemotronLabs VoiceChat, or Grok voices.
            voice:,
            # The `identifier` for an integration secret that refers to this entry's voice
            # provider API key, when the entry uses a different provider key than the parent
            # voice settings. Blank or null inherits the parent key.
            api_key_ref: nil,
            # Expressive Mode for the entry's voice, as in voice_settings.expressive_mode.
            # Only supported for Telnyx Ultra and xAI voices.
            expressive_mode: nil,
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
            language_boost: nil,
            # ElevenLabs data residency stack that this entry's `api_key_ref` belongs to:
            # `global` or a two-letter region code (e.g. `eu`). Requires the entry's own
            # `api_key_ref`.
            region: nil,
            # Repetition penalty for the entry's voice; values must be at least 1.0 and at
            # most 2.0.
            repetition_penalty: nil,
            # Similarity boost for the entry's voice, as in voice_settings.similarity_boost.
            similarity_boost: nil,
            # Style exaggeration for the entry's voice, as in voice_settings.style.
            style: nil,
            # Stability of the entry's voice, as in voice_settings.temperature.
            temperature: nil,
            # Top-p sampling for the entry's voice; values must be greater than 0 and at most
            # 1.0.
            top_p: nil,
            # Speaker boost for the entry's voice, as in voice_settings.use_speaker_boost.
            use_speaker_boost: nil,
            # The speed of the voice; unset entries inherit the parent voice_speed. Values
            # must be greater than 0 and at most 2.0.
            voice_speed: nil
          )
          end

          sig do
            override.returns(
              {
                language: String,
                voice: String,
                api_key_ref: T.nilable(String),
                expressive_mode: T.nilable(T::Boolean),
                language_boost:
                  T.nilable(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::OrSymbol
                  ),
                region:
                  T.nilable(
                    T.any(
                      Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::OrSymbol,
                      String
                    )
                  ),
                repetition_penalty: T.nilable(Float),
                similarity_boost: T.nilable(Float),
                style: T.nilable(Float),
                temperature: T.nilable(Float),
                top_p: T.nilable(Float),
                use_speaker_boost: T.nilable(T::Boolean),
                voice_speed: T.nilable(Float)
              }
            )
          end
          def to_hash
          end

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
          module LanguageBoost
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO =
              T.let(
                :auto,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            AFRIKAANS =
              T.let(
                :Afrikaans,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ARABIC =
              T.let(
                :Arabic,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            BENGALI =
              T.let(
                :Bengali,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            BULGARIAN =
              T.let(
                :Bulgarian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CATALAN =
              T.let(
                :Catalan,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CHINESE =
              T.let(
                :Chinese,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CHINESE_YUE =
              T.let(
                :"Chinese,Yue",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CROATIAN =
              T.let(
                :Croatian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CZECH =
              T.let(
                :Czech,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            DANISH =
              T.let(
                :Danish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            DUTCH =
              T.let(
                :Dutch,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ENGLISH =
              T.let(
                :English,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FILIPINO =
              T.let(
                :Filipino,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FINNISH =
              T.let(
                :Finnish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FRENCH =
              T.let(
                :French,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            GEORGIAN =
              T.let(
                :Georgian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            GERMAN =
              T.let(
                :German,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            GREEK =
              T.let(
                :Greek,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            GUJARATI =
              T.let(
                :Gujarati,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HEBREW =
              T.let(
                :Hebrew,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HINDI =
              T.let(
                :Hindi,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HUNGARIAN =
              T.let(
                :Hungarian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            INDONESIAN =
              T.let(
                :Indonesian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ITALIAN =
              T.let(
                :Italian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            JAPANESE =
              T.let(
                :Japanese,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            KANNADA =
              T.let(
                :Kannada,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            KOREAN =
              T.let(
                :Korean,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            MALAY =
              T.let(
                :Malay,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            MALAYALAM =
              T.let(
                :Malayalam,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            MARATHI =
              T.let(
                :Marathi,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            M_ORI =
              T.let(
                :Māori,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            NORWEGIAN =
              T.let(
                :Norwegian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            NYNORSK =
              T.let(
                :Nynorsk,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PERSIAN =
              T.let(
                :Persian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            POLISH =
              T.let(
                :Polish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PORTUGUESE =
              T.let(
                :Portuguese,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PUNJABI =
              T.let(
                :Punjabi,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ROMANIAN =
              T.let(
                :Romanian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            RUSSIAN =
              T.let(
                :Russian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SLOVAK =
              T.let(
                :Slovak,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SLOVENIAN =
              T.let(
                :Slovenian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SPANISH =
              T.let(
                :Spanish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SWEDISH =
              T.let(
                :Swedish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TAGALOG =
              T.let(
                :Tagalog,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TAMIL =
              T.let(
                :Tamil,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TELUGU =
              T.let(
                :Telugu,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            THAI =
              T.let(
                :Thai,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TURKISH =
              T.let(
                :Turkish,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            UKRAINIAN =
              T.let(
                :Ukrainian,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            VIETNAMESE =
              T.let(
                :Vietnamese,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            BG_BG =
              T.let(
                :"bg-BG",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            BN_IN =
              T.let(
                :"bn-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            CS_CZ =
              T.let(
                :"cs-CZ",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            DA_DK =
              T.let(
                :"da-DK",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            DE_DE =
              T.let(
                :"de-DE",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EL_GR =
              T.let(
                :"el-GR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_AU =
              T.let(
                :"en-AU",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_CA =
              T.let(
                :"en-CA",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_GB =
              T.let(
                :"en-GB",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_IE =
              T.let(
                :"en-IE",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_IN =
              T.let(
                :"en-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_NZ =
              T.let(
                :"en-NZ",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_SG =
              T.let(
                :"en-SG",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_US =
              T.let(
                :"en-US",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            EN_ZA =
              T.let(
                :"en-ZA",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ES_ES =
              T.let(
                :"es-ES",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ES_MX =
              T.let(
                :"es-MX",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ES_US =
              T.let(
                :"es-US",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FI_FI =
              T.let(
                :"fi-FI",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FR_CA =
              T.let(
                :"fr-CA",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            FR_FR =
              T.let(
                :"fr-FR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            GU_IN =
              T.let(
                :"gu-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HE_IL =
              T.let(
                :"he-IL",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HI_IN =
              T.let(
                :"hi-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HR_HR =
              T.let(
                :"hr-HR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            HU_HU =
              T.let(
                :"hu-HU",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ID_ID =
              T.let(
                :"id-ID",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            IT_IT =
              T.let(
                :"it-IT",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            JA_JP =
              T.let(
                :"ja-JP",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            KA_GE =
              T.let(
                :"ka-GE",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            KN_IN =
              T.let(
                :"kn-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            KO_KR =
              T.let(
                :"ko-KR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ML_IN =
              T.let(
                :"ml-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            MR_IN =
              T.let(
                :"mr-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            MS_MY =
              T.let(
                :"ms-MY",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            NL_BE =
              T.let(
                :"nl-BE",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            NL_NL =
              T.let(
                :"nl-NL",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            NO_NO =
              T.let(
                :"no-NO",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            OR_IN =
              T.let(
                :"or-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PA_IN =
              T.let(
                :"pa-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PL_PL =
              T.let(
                :"pl-PL",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PT_BR =
              T.let(
                :"pt-BR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            PT_PT =
              T.let(
                :"pt-PT",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            RO_RO =
              T.let(
                :"ro-RO",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            RU_RU =
              T.let(
                :"ru-RU",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SK_SK =
              T.let(
                :"sk-SK",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            SV_SE =
              T.let(
                :"sv-SE",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TA_IN =
              T.let(
                :"ta-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TE_IN =
              T.let(
                :"te-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TH_TH =
              T.let(
                :"th-TH",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TL_PH =
              T.let(
                :"tl-PH",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            TR_TR =
              T.let(
                :"tr-TR",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            UK_UA =
              T.let(
                :"uk-UA",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            UR_IN =
              T.let(
                :"ur-IN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            VI_VN =
              T.let(
                :"vi-VN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )
            ZH_CN =
              T.let(
                :"zh-CN",
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::LanguageBoost::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # ElevenLabs data residency stack that this entry's `api_key_ref` belongs to:
          # `global` or a two-letter region code (e.g. `eu`). Requires the entry's own
          # `api_key_ref`.
          module Region
            extend Telnyx::Internal::Type::Union

            Variants =
              T.type_alias do
                T.nilable(
                  T.any(
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::TaggedSymbol,
                    String
                  )
                )
              end

            sig do
              override.returns(
                T::Array[
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::Variants
                ]
              )
            end
            def self.variants
            end

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GLOBAL =
              T.let(
                :global,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::LanguageVoice::Region::TaggedSymbol
              )
          end
        end

        # Optional sound played to the caller while the assistant runs a tool (for example
        # a webhook or MCP tool). It replaces the background audio until the tool
        # responds, then the background audio resumes. Defaults to null, which plays no
        # sound; send `null` on update to clear it. Not played in conference calls.
        module ToolCallAudio
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia,
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL
              )
            end

          class PredefinedMedia < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia,
                  Telnyx::Internal::AnyHash
                )
              end

            # Select from predefined media options.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type::OrSymbol
              )
            end
            attr_accessor :type

            # The predefined media to use. `typing` plays a keyboard typing sound.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value::OrSymbol
              )
            end
            attr_accessor :value

            # Volume level for the predefined media. Supports values from 0.0 to 1.0 in 0.1
            # increments. `0.0` plays no sound.
            sig { returns(T.nilable(Float)) }
            attr_reader :volume

            sig { params(volume: Float).void }
            attr_writer :volume

            sig do
              params(
                type:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type::OrSymbol,
                value:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value::OrSymbol,
                volume: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # Select from predefined media options.
              type:,
              # The predefined media to use. `typing` plays a keyboard typing sound.
              value:,
              # Volume level for the predefined media. Supports values from 0.0 to 1.0 in 0.1
              # increments. `0.0` plays no sound.
              volume: nil
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type::OrSymbol,
                  value:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value::OrSymbol,
                  volume: Float
                }
              )
            end
            def to_hash
            end

            # Select from predefined media options.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREDEFINED_MEDIA =
                T.let(
                  :predefined_media,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # The predefined media to use. `typing` plays a keyboard typing sound.
            module Value
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TYPING =
                T.let(
                  :typing,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::PredefinedMedia::Value::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class MediaURL < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL,
                  Telnyx::Internal::AnyHash
                )
              end

            # Provide a direct URL to an MP3 file. The audio loops while the tool runs.
            sig do
              returns(
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type::OrSymbol
              )
            end
            attr_accessor :type

            # HTTPS URL to an MP3 file.
            sig { returns(String) }
            attr_accessor :value

            sig do
              params(
                type:
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type::OrSymbol,
                value: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Provide a direct URL to an MP3 file. The audio loops while the tool runs.
              type:,
              # HTTPS URL to an MP3 file.
              value:
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type::OrSymbol,
                  value: String
                }
              )
            end
            def to_hash
            end

            # Provide a direct URL to an MP3 file. The audio loops while the tool runs.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MEDIA_URL =
                T.let(
                  :media_url,
                  Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::MediaURL::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::InferenceEmbeddingVoiceSettings::ToolCallAudio::Variants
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
