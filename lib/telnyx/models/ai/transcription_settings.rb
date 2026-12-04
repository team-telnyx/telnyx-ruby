# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class TranscriptionSettings < Telnyx::Internal::Type::BaseModel
        # @!attribute api_key_ref
        #   Integration secret identifier for the key the transcription provider is called
        #   with. Required with a community STT engine, whose key belongs to that engine
        #   (switching engines needs the new engine's key). Also used for Azure
        #   transcription regions that require a customer-provided API key.
        #
        #   @return [String, nil]
        optional :api_key_ref, String

        # @!attribute challenger
        #   A second speech-to-text model that transcribes alongside `transcription.model`,
        #   and the rule that decides which transcript the assistant uses.
        #
        #   @return [Telnyx::Models::AI::TranscriptionChallenger, nil]
        optional :challenger, -> { Telnyx::AI::TranscriptionChallenger }, nil?: true

        # @!attribute fallback_models
        #   Up to 3 streaming models that take over transcription, in this order, when the
        #   model in use fails, at the start of a call or mid-call. `model` must be a
        #   streaming model too, and must support `language` alongside other models. On
        #   update, a list replaces the stored one: omit the field to keep the stored list,
        #   or send `null` or `[]` to remove it. When an update changes `model` or
        #   `language`, stored fallbacks that no longer fit are removed without an error.
        #   Can't be combined with `challenger`, the language booster; to replace a stored
        #   language booster, send `challenger: null` in the same request.
        #
        #   @return [Array<Telnyx::Models::AI::TranscriptionFallbackModel>, nil]
        optional :fallback_models,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::TranscriptionFallbackModel] },
                 nil?: true

        # @!attribute language
        #   The language of the audio to be transcribed. If not set, or if set to `auto`,
        #   supported models will automatically detect the language. For `deepgram/flux`,
        #   supported values are: `auto` (Telnyx language detection controls the language
        #   hint), `multi` (no language hint), and language-specific hints `en`, `es`, `fr`,
        #   `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For `soniox/stt-rt-v4`,
        #   `soniox/stt-rt-v5`, and `soniox/stt-rt-v6`, `auto` omits the language hint and
        #   lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
        #   that language; `settings.language_hints` can pin multiple languages at once
        #   instead. For `humain/realtime`, supported values are `ar`, `en`, `codeswitch`
        #   (Arabic/English code-switching), and `auto` (resolves server-side to
        #   code-switching). Unlike other models, `humain/realtime` does not fall back to
        #   `auto` when `language` is omitted — omitting it applies `en` instead. For
        #   `reson8/turns`, supported values are `auto` (or unset) for automatic language
        #   detection, and the language codes `nl`, `en`, `fr`, `fy`, `de`, `it`, `pl`,
        #   `pt`, `es`, and `sv` to fix the transcription language. For `cohere/ar-stt`,
        #   supported values are `ar` and `en`; unlike other models, this model does not
        #   auto-detect and defaults to `ar` when `language` is omitted. For
        #   `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
        #   Realtime language list (67 language codes, including `es-bilingual-en` for
        #   Spanish and English bilingual, and the spelling and script variants `en-US`,
        #   `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`; `en` alone uses the default
        #   spelling); unset defaults to `en`, while an explicit `auto`, `auto_beta`, or
        #   `multi` is rejected with a 400. For `fish/transcribe-stream-2`, supported values
        #   are `auto` (the default) and `ar`, `cs`, `da`, `de`, `el`, `en`, `es`, `fa`,
        #   `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`,
        #   `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh`; Fish Audio detects the language
        #   of each turn, so a code is validated but does not change recognition.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute model
        #   The speech to text model to be used by the voice assistant. All Deepgram models
        #   are run on-premise.
        #
        #   - `deepgram/flux` is optimized for turn-taking with multilingual language hints.
        #   - `deepgram/nova-3` is multilingual with automatic language detection.
        #   - `deepgram/nova-2` is Deepgram's previous-generation multilingual model.
        #   - `speechmatics/standard` is a Speechmatics model self-hosted by Telnyx; it
        #     supports a fixed set of language packs (including bilingual packs such as
        #     `ar_en`) and defaults to `en`.
        #   - `speechmatics/linden-1` (preview) is a vendor-hosted streaming model with no
        #     auto-detect; set `language` from Speechmatics' Realtime language list
        #     (defaults to `en`).
        #   - `azure/fast` is a multilingual Azure transcription model.
        #   - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) is a
        #     multilingual streaming model with configurable turn detection. The legacy
        #     aliases `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #     `assemblyai/universal-streaming` are still accepted and run the same model.
        #   - `xai/grok-stt` is a multilingual Grok STT model.
        #   - `soniox/stt-rt-v4`, `soniox/stt-rt-v5`, and `soniox/stt-rt-v6` are
        #     multilingual streaming models with automatic language detection, configurable
        #     endpointing, term biasing (`context`), and `language_hints`.
        #   - `nvidia/parakeet-v3` is a multilingual transcription model with automatic
        #     language detection.
        #   - `omi-health/omi-med-stt-v1` is an English-only medical transcription model
        #     (Parakeet-based).
        #   - `humain/realtime` is a streaming model with native Arabic and Arabic/English
        #     code-switching support.
        #   - `reson8/turns` is a turn-based streaming model covering 10 European languages
        #     with automatic language detection.
        #   - `fish/transcribe-stream-2` is a vendor-hosted turn-based streaming model that
        #     detects the language of each turn across 29 languages.
        #   - `cohere/ar-stt` is a non-streaming Arabic and English transcription model.
        #   - `telnyx/basira` is a non-streaming Arabic transcription model.
        #   - Any other `model` is the name of a community STT engine published by another
        #     organization or registered by you (its default model is used), or
        #     `<engine>/<model>` for one of that engine's own models, called with your own
        #     key (`api_key_ref`, required). See
        #     [Community STT engines](/docs/voice/stt/community-engines) and the
        #     [Community STT Engines API](/api-reference/community-stt-engines/register-a-community-stt-engine).
        #
        #   @return [Symbol, String, Telnyx::Models::AI::TranscriptionSettings::Model, nil]
        optional :model, union: -> { Telnyx::AI::TranscriptionSettings::Model }

        # @!attribute region
        #   Region on third party cloud providers (currently Azure) if using one of their
        #   models. Some regions require `api_key_ref`.
        #
        #   @return [String, nil]
        optional :region, String

        # @!attribute settings
        #
        #   @return [Telnyx::Models::AI::TranscriptionSettingsConfig, nil]
        optional :settings, -> { Telnyx::AI::TranscriptionSettingsConfig }

        # @!method initialize(api_key_ref: nil, challenger: nil, fallback_models: nil, language: nil, model: nil, region: nil, settings: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::TranscriptionSettings} for more details.
        #
        #   @param api_key_ref [String] Integration secret identifier for the key the transcription provider is called w
        #
        #   @param challenger [Telnyx::Models::AI::TranscriptionChallenger, nil] A second speech-to-text model that transcribes alongside `transcription.model`,
        #
        #   @param fallback_models [Array<Telnyx::Models::AI::TranscriptionFallbackModel>, nil] Up to 3 streaming models that take over transcription, in this order, when the m
        #
        #   @param language [String] The language of the audio to be transcribed. If not set, or if set to `auto`, su
        #
        #   @param model [Symbol, String, Telnyx::Models::AI::TranscriptionSettings::Model] The speech to text model to be used by the voice assistant. All Deepgram models
        #
        #   @param region [String] Region on third party cloud providers (currently Azure) if using one of their mo
        #
        #   @param settings [Telnyx::Models::AI::TranscriptionSettingsConfig]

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
        #
        # @see Telnyx::Models::AI::TranscriptionSettings#model
        module Model
          extend Telnyx::Internal::Type::Union

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::DEEPGRAM_FLUX }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::DEEPGRAM_NOVA_3 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::DEEPGRAM_NOVA_2 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::SPEECHMATICS_STANDARD }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::SPEECHMATICS_LINDEN_1 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::AZURE_FAST }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::ASSEMBLYAI_STT_3_7_REALTIME_AGENT }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::ASSEMBLYAI_UNIVERSAL_3_6_PRO }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::ASSEMBLYAI_UNIVERSAL_3_5_PRO }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::ASSEMBLYAI_UNIVERSAL_STREAMING }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::XAI_GROK_STT }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::SONIOX_STT_RT_V4 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::SONIOX_STT_RT_V5 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::SONIOX_STT_RT_V6 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::NVIDIA_PARAKEET_V3 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::OMI_HEALTH_OMI_MED_STT_V1 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::HUMAIN_REALTIME }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::RESON8_TURNS }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::FISH_TRANSCRIBE_STREAM_2 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::COHERE_AR_STT }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::TELNYX_BASIRA }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::DISTIL_WHISPER_DISTIL_LARGE_V2 }

          variant const: -> { Telnyx::Models::AI::TranscriptionSettings::Model::OPENAI_WHISPER_LARGE_V3_TURBO }

          # A name that is not a built-in model's provider is a community engine: its registered name (its default model is used), or `<engine>/<model>` for one of its own models as listed in its `models`, the way a built-in model is `<provider>/<model>`. Requires `api_key_ref`.
          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(Telnyx::AI::TranscriptionSettings::Model::TaggedSymbol, String) }
          end

          # @!group

          DEEPGRAM_FLUX = :"deepgram/flux"
          DEEPGRAM_NOVA_3 = :"deepgram/nova-3"
          DEEPGRAM_NOVA_2 = :"deepgram/nova-2"
          SPEECHMATICS_STANDARD = :"speechmatics/standard"
          SPEECHMATICS_LINDEN_1 = :"speechmatics/linden-1"
          AZURE_FAST = :"azure/fast"
          ASSEMBLYAI_STT_3_7_REALTIME_AGENT = :"assemblyai/stt-3-7-realtime-agent"
          ASSEMBLYAI_UNIVERSAL_3_6_PRO = :"assemblyai/universal-3-6-pro"
          ASSEMBLYAI_UNIVERSAL_3_5_PRO = :"assemblyai/universal-3-5-pro"
          ASSEMBLYAI_UNIVERSAL_STREAMING = :"assemblyai/universal-streaming"
          XAI_GROK_STT = :"xai/grok-stt"
          SONIOX_STT_RT_V4 = :"soniox/stt-rt-v4"
          SONIOX_STT_RT_V5 = :"soniox/stt-rt-v5"
          SONIOX_STT_RT_V6 = :"soniox/stt-rt-v6"
          NVIDIA_PARAKEET_V3 = :"nvidia/parakeet-v3"
          OMI_HEALTH_OMI_MED_STT_V1 = :"omi-health/omi-med-stt-v1"
          HUMAIN_REALTIME = :"humain/realtime"
          RESON8_TURNS = :"reson8/turns"
          FISH_TRANSCRIBE_STREAM_2 = :"fish/transcribe-stream-2"
          COHERE_AR_STT = :"cohere/ar-stt"
          TELNYX_BASIRA = :"telnyx/basira"
          DISTIL_WHISPER_DISTIL_LARGE_V2 = :"distil-whisper/distil-large-v2"
          OPENAI_WHISPER_LARGE_V3_TURBO = :"openai/whisper-large-v3-turbo"

          # @!endgroup
        end
      end
    end
  end
end
