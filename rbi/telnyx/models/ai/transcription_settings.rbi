# typed: strong

module Telnyx
  module Models
    module AI
      class TranscriptionSettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::TranscriptionSettings, Telnyx::Internal::AnyHash)
          end

        # Integration secret identifier for the key the transcription provider is called
        # with. Required with a community STT engine, whose key belongs to that engine
        # (switching engines needs the new engine's key). Also used for Azure
        # transcription regions that require a customer-provided API key.
        sig { returns(T.nilable(String)) }
        attr_reader :api_key_ref

        sig { params(api_key_ref: String).void }
        attr_writer :api_key_ref

        # A second speech-to-text model that transcribes alongside `transcription.model`,
        # and the rule that decides which transcript the assistant uses.
        sig { returns(T.nilable(Telnyx::AI::TranscriptionChallenger)) }
        attr_reader :challenger

        sig do
          params(
            challenger: T.nilable(Telnyx::AI::TranscriptionChallenger::OrHash)
          ).void
        end
        attr_writer :challenger

        # Up to 3 streaming models that take over transcription, in this order, when the
        # model in use fails, at the start of a call or mid-call. `model` must be a
        # streaming model too, and must support `language` alongside other models. On
        # update, a list replaces the stored one: omit the field to keep the stored list,
        # or send `null` or `[]` to remove it. When an update changes `model` or
        # `language`, stored fallbacks that no longer fit are removed without an error.
        # Can't be combined with `challenger`, the language booster; to replace a stored
        # language booster, send `challenger: null` in the same request.
        sig do
          returns(T.nilable(T::Array[Telnyx::AI::TranscriptionFallbackModel]))
        end
        attr_accessor :fallback_models

        # The language of the audio to be transcribed. If not set, or if set to `auto`,
        # supported models will automatically detect the language. For `deepgram/flux`,
        # supported values are: `auto` (Telnyx language detection controls the language
        # hint), `multi` (no language hint), and language-specific hints `en`, `es`, `fr`,
        # `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For `soniox/stt-rt-v4`,
        # `soniox/stt-rt-v5`, and `soniox/stt-rt-v6`, `auto` omits the language hint and
        # lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
        # that language; `settings.language_hints` can pin multiple languages at once
        # instead. For `humain/realtime`, supported values are `ar`, `en`, `codeswitch`
        # (Arabic/English code-switching), and `auto` (resolves server-side to
        # code-switching). Unlike other models, `humain/realtime` does not fall back to
        # `auto` when `language` is omitted — omitting it applies `en` instead. For
        # `reson8/turns`, supported values are `auto` (or unset) for automatic language
        # detection, and the language codes `nl`, `en`, `fr`, `fy`, `de`, `it`, `pl`,
        # `pt`, `es`, and `sv` to fix the transcription language. For `cohere/ar-stt`,
        # supported values are `ar` and `en`; unlike other models, this model does not
        # auto-detect and defaults to `ar` when `language` is omitted. For
        # `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
        # Realtime language list (67 language codes, including `es-bilingual-en` for
        # Spanish and English bilingual, and the spelling and script variants `en-US`,
        # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`; `en` alone uses the default
        # spelling); unset defaults to `en`, while an explicit `auto`, `auto_beta`, or
        # `multi` is rejected with a 400. For `fish/transcribe-stream-2`, supported values
        # are `auto` (the default) and `ar`, `cs`, `da`, `de`, `el`, `en`, `es`, `fa`,
        # `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`,
        # `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`; Fish Audio detects the language
        # of each turn, so a code is validated but does not change recognition.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # The speech to text model to be used by the voice assistant. All Deepgram models
        # are run on-premise.
        #
        # - `deepgram/flux` is optimized for turn-taking with multilingual language hints.
        # - `deepgram/nova-3` is multilingual with automatic language detection.
        # - `deepgram/nova-2` is Deepgram's previous-generation multilingual model.
        # - `speechmatics/standard` is a Speechmatics model self-hosted by Telnyx; it
        #   supports a fixed set of language packs (including bilingual packs such as
        #   `ar_en`) and defaults to `en`.
        # - `speechmatics/linden-1` (preview) is a vendor-hosted streaming model with no
        #   auto-detect; set `language` from Speechmatics' Realtime language list
        #   (defaults to `en`).
        # - `azure/fast` is a multilingual Azure transcription model.
        # - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) is a
        #   multilingual streaming model with configurable turn detection. The legacy
        #   aliases `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #   `assemblyai/universal-streaming` are still accepted and run the same model.
        # - `xai/grok-stt` is a multilingual Grok STT model.
        # - `soniox/stt-rt-v4`, `soniox/stt-rt-v5`, and `soniox/stt-rt-v6` are
        #   multilingual streaming models with automatic language detection, configurable
        #   endpointing, term biasing (`context`), and `language_hints`.
        # - `nvidia/parakeet-v3` is a multilingual transcription model with automatic
        #   language detection.
        # - `omi-health/omi-med-stt-v1` is an English-only medical transcription model
        #   (Parakeet-based).
        # - `humain/realtime` is a streaming model with native Arabic and Arabic/English
        #   code-switching support.
        # - `reson8/turns` is a turn-based streaming model covering 10 European languages
        #   with automatic language detection.
        # - `fish/transcribe-stream-2` is a vendor-hosted turn-based streaming model that
        #   detects the language of each turn across 29 languages.
        # - `cohere/ar-stt` is a non-streaming Arabic and English transcription model.
        # - `telnyx/basira` is a non-streaming Arabic transcription model.
        # - Any other `model` is the name of a community STT engine published by another
        #   organization or registered by you (its default model is used), or
        #   `<engine>/<model>` for one of that engine's own models, called with your own
        #   key (`api_key_ref`, required). See
        #   [Community STT engines](/docs/voice/stt/community-engines) and the
        #   [Community STT Engines API](/api-reference/community-stt-engines/register-a-community-stt-engine).
        sig do
          returns(
            T.nilable(
              T.any(Telnyx::AI::TranscriptionSettings::Model::OrSymbol, String)
            )
          )
        end
        attr_reader :model

        sig do
          params(
            model:
              T.any(Telnyx::AI::TranscriptionSettings::Model::OrSymbol, String)
          ).void
        end
        attr_writer :model

        # Region on third party cloud providers (currently Azure) if using one of their
        # models. Some regions require `api_key_ref`.
        sig { returns(T.nilable(String)) }
        attr_reader :region

        sig { params(region: String).void }
        attr_writer :region

        sig { returns(T.nilable(Telnyx::AI::TranscriptionSettingsConfig)) }
        attr_reader :settings

        sig do
          params(settings: Telnyx::AI::TranscriptionSettingsConfig::OrHash).void
        end
        attr_writer :settings

        sig do
          params(
            api_key_ref: String,
            challenger: T.nilable(Telnyx::AI::TranscriptionChallenger::OrHash),
            fallback_models:
              T.nilable(
                T::Array[Telnyx::AI::TranscriptionFallbackModel::OrHash]
              ),
            language: String,
            model:
              T.any(Telnyx::AI::TranscriptionSettings::Model::OrSymbol, String),
            region: String,
            settings: Telnyx::AI::TranscriptionSettingsConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Integration secret identifier for the key the transcription provider is called
          # with. Required with a community STT engine, whose key belongs to that engine
          # (switching engines needs the new engine's key). Also used for Azure
          # transcription regions that require a customer-provided API key.
          api_key_ref: nil,
          # A second speech-to-text model that transcribes alongside `transcription.model`,
          # and the rule that decides which transcript the assistant uses.
          challenger: nil,
          # Up to 3 streaming models that take over transcription, in this order, when the
          # model in use fails, at the start of a call or mid-call. `model` must be a
          # streaming model too, and must support `language` alongside other models. On
          # update, a list replaces the stored one: omit the field to keep the stored list,
          # or send `null` or `[]` to remove it. When an update changes `model` or
          # `language`, stored fallbacks that no longer fit are removed without an error.
          # Can't be combined with `challenger`, the language booster; to replace a stored
          # language booster, send `challenger: null` in the same request.
          fallback_models: nil,
          # The language of the audio to be transcribed. If not set, or if set to `auto`,
          # supported models will automatically detect the language. For `deepgram/flux`,
          # supported values are: `auto` (Telnyx language detection controls the language
          # hint), `multi` (no language hint), and language-specific hints `en`, `es`, `fr`,
          # `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For `soniox/stt-rt-v4`,
          # `soniox/stt-rt-v5`, and `soniox/stt-rt-v6`, `auto` omits the language hint and
          # lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
          # that language; `settings.language_hints` can pin multiple languages at once
          # instead. For `humain/realtime`, supported values are `ar`, `en`, `codeswitch`
          # (Arabic/English code-switching), and `auto` (resolves server-side to
          # code-switching). Unlike other models, `humain/realtime` does not fall back to
          # `auto` when `language` is omitted — omitting it applies `en` instead. For
          # `reson8/turns`, supported values are `auto` (or unset) for automatic language
          # detection, and the language codes `nl`, `en`, `fr`, `fy`, `de`, `it`, `pl`,
          # `pt`, `es`, and `sv` to fix the transcription language. For `cohere/ar-stt`,
          # supported values are `ar` and `en`; unlike other models, this model does not
          # auto-detect and defaults to `ar` when `language` is omitted. For
          # `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
          # Realtime language list (67 language codes, including `es-bilingual-en` for
          # Spanish and English bilingual, and the spelling and script variants `en-US`,
          # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`; `en` alone uses the default
          # spelling); unset defaults to `en`, while an explicit `auto`, `auto_beta`, or
          # `multi` is rejected with a 400. For `fish/transcribe-stream-2`, supported values
          # are `auto` (the default) and `ar`, `cs`, `da`, `de`, `el`, `en`, `es`, `fa`,
          # `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`,
          # `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`; Fish Audio detects the language
          # of each turn, so a code is validated but does not change recognition.
          language: nil,
          # The speech to text model to be used by the voice assistant. All Deepgram models
          # are run on-premise.
          #
          # - `deepgram/flux` is optimized for turn-taking with multilingual language hints.
          # - `deepgram/nova-3` is multilingual with automatic language detection.
          # - `deepgram/nova-2` is Deepgram's previous-generation multilingual model.
          # - `speechmatics/standard` is a Speechmatics model self-hosted by Telnyx; it
          #   supports a fixed set of language packs (including bilingual packs such as
          #   `ar_en`) and defaults to `en`.
          # - `speechmatics/linden-1` (preview) is a vendor-hosted streaming model with no
          #   auto-detect; set `language` from Speechmatics' Realtime language list
          #   (defaults to `en`).
          # - `azure/fast` is a multilingual Azure transcription model.
          # - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) is a
          #   multilingual streaming model with configurable turn detection. The legacy
          #   aliases `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
          #   `assemblyai/universal-streaming` are still accepted and run the same model.
          # - `xai/grok-stt` is a multilingual Grok STT model.
          # - `soniox/stt-rt-v4`, `soniox/stt-rt-v5`, and `soniox/stt-rt-v6` are
          #   multilingual streaming models with automatic language detection, configurable
          #   endpointing, term biasing (`context`), and `language_hints`.
          # - `nvidia/parakeet-v3` is a multilingual transcription model with automatic
          #   language detection.
          # - `omi-health/omi-med-stt-v1` is an English-only medical transcription model
          #   (Parakeet-based).
          # - `humain/realtime` is a streaming model with native Arabic and Arabic/English
          #   code-switching support.
          # - `reson8/turns` is a turn-based streaming model covering 10 European languages
          #   with automatic language detection.
          # - `fish/transcribe-stream-2` is a vendor-hosted turn-based streaming model that
          #   detects the language of each turn across 29 languages.
          # - `cohere/ar-stt` is a non-streaming Arabic and English transcription model.
          # - `telnyx/basira` is a non-streaming Arabic transcription model.
          # - Any other `model` is the name of a community STT engine published by another
          #   organization or registered by you (its default model is used), or
          #   `<engine>/<model>` for one of that engine's own models, called with your own
          #   key (`api_key_ref`, required). See
          #   [Community STT engines](/docs/voice/stt/community-engines) and the
          #   [Community STT Engines API](/api-reference/community-stt-engines/register-a-community-stt-engine).
          model: nil,
          # Region on third party cloud providers (currently Azure) if using one of their
          # models. Some regions require `api_key_ref`.
          region: nil,
          settings: nil
        )
        end

        sig do
          override.returns(
            {
              api_key_ref: String,
              challenger: T.nilable(Telnyx::AI::TranscriptionChallenger),
              fallback_models:
                T.nilable(T::Array[Telnyx::AI::TranscriptionFallbackModel]),
              language: String,
              model:
                T.any(
                  Telnyx::AI::TranscriptionSettings::Model::OrSymbol,
                  String
                ),
              region: String,
              settings: Telnyx::AI::TranscriptionSettingsConfig
            }
          )
        end
        def to_hash
        end

        # The speech to text model to be used by the voice assistant. All Deepgram models
        # are run on-premise.
        #
        # - `deepgram/flux` is optimized for turn-taking with multilingual language hints.
        # - `deepgram/nova-3` is multilingual with automatic language detection.
        # - `deepgram/nova-2` is Deepgram's previous-generation multilingual model.
        # - `speechmatics/standard` is a Speechmatics model self-hosted by Telnyx; it
        #   supports a fixed set of language packs (including bilingual packs such as
        #   `ar_en`) and defaults to `en`.
        # - `speechmatics/linden-1` (preview) is a vendor-hosted streaming model with no
        #   auto-detect; set `language` from Speechmatics' Realtime language list
        #   (defaults to `en`).
        # - `azure/fast` is a multilingual Azure transcription model.
        # - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) is a
        #   multilingual streaming model with configurable turn detection. The legacy
        #   aliases `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #   `assemblyai/universal-streaming` are still accepted and run the same model.
        # - `xai/grok-stt` is a multilingual Grok STT model.
        # - `soniox/stt-rt-v4`, `soniox/stt-rt-v5`, and `soniox/stt-rt-v6` are
        #   multilingual streaming models with automatic language detection, configurable
        #   endpointing, term biasing (`context`), and `language_hints`.
        # - `nvidia/parakeet-v3` is a multilingual transcription model with automatic
        #   language detection.
        # - `omi-health/omi-med-stt-v1` is an English-only medical transcription model
        #   (Parakeet-based).
        # - `humain/realtime` is a streaming model with native Arabic and Arabic/English
        #   code-switching support.
        # - `reson8/turns` is a turn-based streaming model covering 10 European languages
        #   with automatic language detection.
        # - `fish/transcribe-stream-2` is a vendor-hosted turn-based streaming model that
        #   detects the language of each turn across 29 languages.
        # - `cohere/ar-stt` is a non-streaming Arabic and English transcription model.
        # - `telnyx/basira` is a non-streaming Arabic transcription model.
        # - Any other `model` is the name of a community STT engine published by another
        #   organization or registered by you (its default model is used), or
        #   `<engine>/<model>` for one of that engine's own models, called with your own
        #   key (`api_key_ref`, required). See
        #   [Community STT engines](/docs/voice/stt/community-engines) and the
        #   [Community STT Engines API](/api-reference/community-stt-engines/register-a-community-stt-engine).
        module Model
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol,
                String
              )
            end

          sig do
            override.returns(
              T::Array[Telnyx::AI::TranscriptionSettings::Model::Variants]
            )
          end
          def self.variants
          end

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::TranscriptionSettings::Model)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_FLUX =
            T.let(
              :"deepgram/flux",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_3 =
            T.let(
              :"deepgram/nova-3",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_2 =
            T.let(
              :"deepgram/nova-2",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          SPEECHMATICS_STANDARD =
            T.let(
              :"speechmatics/standard",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          SPEECHMATICS_LINDEN_1 =
            T.let(
              :"speechmatics/linden-1",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          AZURE_FAST =
            T.let(
              :"azure/fast",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          ASSEMBLYAI_STT_3_7_REALTIME_AGENT =
            T.let(
              :"assemblyai/stt-3-7-realtime-agent",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_3_6_PRO =
            T.let(
              :"assemblyai/universal-3-6-pro",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_3_5_PRO =
            T.let(
              :"assemblyai/universal-3-5-pro",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_STREAMING =
            T.let(
              :"assemblyai/universal-streaming",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          XAI_GROK_STT =
            T.let(
              :"xai/grok-stt",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          SONIOX_STT_RT_V4 =
            T.let(
              :"soniox/stt-rt-v4",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          SONIOX_STT_RT_V5 =
            T.let(
              :"soniox/stt-rt-v5",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          SONIOX_STT_RT_V6 =
            T.let(
              :"soniox/stt-rt-v6",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          NVIDIA_PARAKEET_V3 =
            T.let(
              :"nvidia/parakeet-v3",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          OMI_HEALTH_OMI_MED_STT_V1 =
            T.let(
              :"omi-health/omi-med-stt-v1",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          HUMAIN_REALTIME =
            T.let(
              :"humain/realtime",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          RESON8_TURNS =
            T.let(
              :"reson8/turns",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          FISH_TRANSCRIBE_STREAM_2 =
            T.let(
              :"fish/transcribe-stream-2",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          COHERE_AR_STT =
            T.let(
              :"cohere/ar-stt",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          TELNYX_BASIRA =
            T.let(
              :"telnyx/basira",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          DISTIL_WHISPER_DISTIL_LARGE_V2 =
            T.let(
              :"distil-whisper/distil-large-v2",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
          OPENAI_WHISPER_LARGE_V3_TURBO =
            T.let(
              :"openai/whisper-large-v3-turbo",
              Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol
            )
        end
      end
    end
  end
end
