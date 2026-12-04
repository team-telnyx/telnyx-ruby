# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      class TranscriptionConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute api_key_ref
        #   Integration secret identifier for the key the transcription provider is called
        #   with. Required with a community STT engine, whose key belongs to that engine.
        #   Also used for Azure transcription regions that require a customer-provided key.
        #
        #   @return [String, nil]
        optional :api_key_ref, String

        # @!attribute language
        #   The language of the audio to be transcribed. If not set, or if set to `auto`,
        #   supported models will automatically detect the language. Supported and
        #   meaningful values depend on the selected transcription `model`. For
        #   `deepgram/flux`, supported values are: `auto` (Telnyx language detection
        #   controls the language hint), `multi` (no language hint), and language-specific
        #   hints `en`, `es`, `fr`, `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For
        #   `soniox/stt-rt-v4` and `soniox/stt-rt-v6`, `auto` omits the language hint and
        #   lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
        #   that language. For `assemblyai/stt-3-7-realtime-agent` (and its legacy aliases
        #   `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #   `assemblyai/universal-streaming`), `auto` (or unset) enables native multilingual
        #   code-switching; language codes (`en`, `es`, `de`, `fr`, `pt`, `it`, `tr`, `nl`,
        #   `sv`, `no`, `da`, `fi`, `hi`, `vi`, `ar`, `he`, `ja`, `zh`, `ur`, `ru`, `ko`,
        #   `ca`, `gl`, `ro`, `et`, `fa`, `yue`, `af`, `mr`, `zu`, `xh`, `nn`) bias the
        #   session to that language. For `humain/realtime`, supported values are `ar`,
        #   `en`, `codeswitch` (Arabic/English code-switching), and `auto` (resolves
        #   server-side to code-switching). Unlike other models, `humain/realtime` does not
        #   fall back to `auto` when `language` is omitted — omitting it applies `en`
        #   instead. For `reson8/turns`, supported values are `auto` (or unset) for
        #   automatic language detection, and the language codes `nl`, `en`, `fr`, `fy`,
        #   `de`, `it`, `pl`, `pt`, `es`, and `sv` to fix the transcription language. For
        #   `cohere/ar-stt`, supported values are `ar` and `en`; unlike other models, this
        #   model does not auto-detect and defaults to `ar` when `language` is omitted. For
        #   `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
        #   Realtime language list (see `SpeechmaticsTranscriptionLanguage`); unset defaults
        #   to `en`, while an explicit `auto`, `auto_beta`, or `multi` is rejected (unlike
        #   `speechmatics/standard`, which defaults to `en`). For
        #   `fish/transcribe-stream-2`, supported values are `auto` (or unset) and `ar`,
        #   `cs`, `da`, `de`, `el`, `en`, `es`, `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`,
        #   `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`,
        #   `vi`, `zh`; Fish Audio detects the language of each turn, so a code is validated
        #   but does not change recognition.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute model
        #   The speech to text model to be used by the voice assistant. Supported models
        #   include:
        #
        #   - `deepgram/flux` (or `flux`) for live streaming turn-taking.
        #   - `deepgram/nova-3` and `deepgram/nova-2` for live streaming transcription.
        #   - `speechmatics/standard` and `speechmatics/enhanced` for live streaming
        #     transcription.
        #   - `speechmatics/linden-1` (preview, vendor-hosted) for live streaming
        #     transcription; no auto-detect, so set `language` from Speechmatics' Realtime
        #     language list (defaults to `en`).
        #   - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) for
        #     live streaming transcription. The legacy aliases
        #     `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #     `assemblyai/universal-streaming` are still accepted and run the same STT-3.7
        #     Realtime Agent model.
        #   - `xai/grok-stt` for live streaming transcription.
        #   - `soniox/stt-rt-v4` and `soniox/stt-rt-v6` for live streaming multilingual
        #     transcription with automatic language detection.
        #   - `nvidia/parakeet-v3` for multilingual transcription with automatic language
        #     detection.
        #   - `omi-health/omi-med-stt-v1` for English-only medical transcription
        #     (Parakeet-based).
        #   - `humain/realtime` for live streaming transcription with native Arabic and
        #     Arabic/English code-switching support.
        #   - `reson8/turns` for live streaming turn-based transcription of 10 European
        #     languages with automatic language detection.
        #   - `fish/transcribe-stream-2` for live streaming turn-based transcription with
        #     automatic language detection across 29 languages.
        #   - `cohere/ar-stt` for non-streaming Arabic and English transcription.
        #   - `azure/fast` and `azure/realtime`; Azure models require `region`, and
        #     unsupported regions require `api_key_ref`.
        #   - `google/latest_long` for non-streaming multilingual transcription.
        #   - `distil-whisper/distil-large-v2` for lower-latency English-only non-streaming
        #     transcription.
        #   - `openai/whisper-large-v3-turbo` for multilingual non-streaming transcription
        #     with automatic language detection.
        #   - Any other `model` is the name of a community STT engine published by another
        #     organization or registered by you (its default model is used), or
        #     `<engine>/<model>` for one of that engine's own models, called with your own
        #     key (`api_key_ref`, required). See
        #     [Community STT engines](/docs/voice/stt/community-engines).
        #
        #   @return [Symbol, String, Telnyx::Models::Calls::TranscriptionConfig::Model, nil]
        optional :model, union: -> { Telnyx::Calls::TranscriptionConfig::Model }

        # @!method initialize(api_key_ref: nil, language: nil, model: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::TranscriptionConfig} for more details.
        #
        #   The settings associated with speech to text for the voice assistant. This is
        #   only relevant if the assistant uses a text-to-text language model. Any assistant
        #   using a model with native audio support (e.g. `fixie-ai/ultravox-v0_4`) will
        #   ignore this field.
        #
        #   @param api_key_ref [String] Integration secret identifier for the key the transcription provider is called w
        #
        #   @param language [String] The language of the audio to be transcribed. If not set, or if set to `auto`, su
        #
        #   @param model [Symbol, String, Telnyx::Models::Calls::TranscriptionConfig::Model] The speech to text model to be used by the voice assistant. Supported models inc

        # The speech to text model to be used by the voice assistant. Supported models
        # include:
        #
        # - `deepgram/flux` (or `flux`) for live streaming turn-taking.
        # - `deepgram/nova-3` and `deepgram/nova-2` for live streaming transcription.
        # - `speechmatics/standard` and `speechmatics/enhanced` for live streaming
        #   transcription.
        # - `speechmatics/linden-1` (preview, vendor-hosted) for live streaming
        #   transcription; no auto-detect, so set `language` from Speechmatics' Realtime
        #   language list (defaults to `en`).
        # - `assemblyai/stt-3-7-realtime-agent` (AssemblyAI STT-3.7 Realtime Agent) for
        #   live streaming transcription. The legacy aliases
        #   `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        #   `assemblyai/universal-streaming` are still accepted and run the same STT-3.7
        #   Realtime Agent model.
        # - `xai/grok-stt` for live streaming transcription.
        # - `soniox/stt-rt-v4` and `soniox/stt-rt-v6` for live streaming multilingual
        #   transcription with automatic language detection.
        # - `nvidia/parakeet-v3` for multilingual transcription with automatic language
        #   detection.
        # - `omi-health/omi-med-stt-v1` for English-only medical transcription
        #   (Parakeet-based).
        # - `humain/realtime` for live streaming transcription with native Arabic and
        #   Arabic/English code-switching support.
        # - `reson8/turns` for live streaming turn-based transcription of 10 European
        #   languages with automatic language detection.
        # - `fish/transcribe-stream-2` for live streaming turn-based transcription with
        #   automatic language detection across 29 languages.
        # - `cohere/ar-stt` for non-streaming Arabic and English transcription.
        # - `azure/fast` and `azure/realtime`; Azure models require `region`, and
        #   unsupported regions require `api_key_ref`.
        # - `google/latest_long` for non-streaming multilingual transcription.
        # - `distil-whisper/distil-large-v2` for lower-latency English-only non-streaming
        #   transcription.
        # - `openai/whisper-large-v3-turbo` for multilingual non-streaming transcription
        #   with automatic language detection.
        # - Any other `model` is the name of a community STT engine published by another
        #   organization or registered by you (its default model is used), or
        #   `<engine>/<model>` for one of that engine's own models, called with your own
        #   key (`api_key_ref`, required). See
        #   [Community STT engines](/docs/voice/stt/community-engines).
        #
        # @see Telnyx::Models::Calls::TranscriptionConfig#model
        module Model
          extend Telnyx::Internal::Type::Union

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::DEEPGRAM_FLUX }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::FLUX }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::DEEPGRAM_NOVA_3 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::DEEPGRAM_NOVA_2 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::SPEECHMATICS_STANDARD }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::SPEECHMATICS_ENHANCED }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::SPEECHMATICS_LINDEN_1 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::ASSEMBLYAI_STT_3_7_REALTIME_AGENT }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::ASSEMBLYAI_UNIVERSAL_3_6_PRO }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::ASSEMBLYAI_UNIVERSAL_3_5_PRO }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::ASSEMBLYAI_UNIVERSAL_STREAMING }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::XAI_GROK_STT }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::SONIOX_STT_RT_V4 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::SONIOX_STT_RT_V6 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::NVIDIA_PARAKEET_V3 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::OMI_HEALTH_OMI_MED_STT_V1 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::HUMAIN_REALTIME }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::RESON8_TURNS }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::FISH_TRANSCRIBE_STREAM_2 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::COHERE_AR_STT }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::AZURE_FAST }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::AZURE_REALTIME }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::GOOGLE_LATEST_LONG }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::DISTIL_WHISPER_DISTIL_LARGE_V2 }

          variant const: -> { Telnyx::Models::Calls::TranscriptionConfig::Model::OPENAI_WHISPER_LARGE_V3_TURBO }

          # A name that is not a built-in model's provider is a community engine: its registered name (its default model is used), or `<engine>/<model>` for one of its own models as listed in its `models`, the way a built-in model is `<provider>/<model>`. Requires `api_key_ref`.
          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol, String) }
          end

          # @!group

          DEEPGRAM_FLUX = :"deepgram/flux"
          FLUX = :flux
          DEEPGRAM_NOVA_3 = :"deepgram/nova-3"
          DEEPGRAM_NOVA_2 = :"deepgram/nova-2"
          SPEECHMATICS_STANDARD = :"speechmatics/standard"
          SPEECHMATICS_ENHANCED = :"speechmatics/enhanced"
          SPEECHMATICS_LINDEN_1 = :"speechmatics/linden-1"
          ASSEMBLYAI_STT_3_7_REALTIME_AGENT = :"assemblyai/stt-3-7-realtime-agent"
          ASSEMBLYAI_UNIVERSAL_3_6_PRO = :"assemblyai/universal-3-6-pro"
          ASSEMBLYAI_UNIVERSAL_3_5_PRO = :"assemblyai/universal-3-5-pro"
          ASSEMBLYAI_UNIVERSAL_STREAMING = :"assemblyai/universal-streaming"
          XAI_GROK_STT = :"xai/grok-stt"
          SONIOX_STT_RT_V4 = :"soniox/stt-rt-v4"
          SONIOX_STT_RT_V6 = :"soniox/stt-rt-v6"
          NVIDIA_PARAKEET_V3 = :"nvidia/parakeet-v3"
          OMI_HEALTH_OMI_MED_STT_V1 = :"omi-health/omi-med-stt-v1"
          HUMAIN_REALTIME = :"humain/realtime"
          RESON8_TURNS = :"reson8/turns"
          FISH_TRANSCRIBE_STREAM_2 = :"fish/transcribe-stream-2"
          COHERE_AR_STT = :"cohere/ar-stt"
          AZURE_FAST = :"azure/fast"
          AZURE_REALTIME = :"azure/realtime"
          GOOGLE_LATEST_LONG = :"google/latest_long"
          DISTIL_WHISPER_DISTIL_LARGE_V2 = :"distil-whisper/distil-large-v2"
          OPENAI_WHISPER_LARGE_V3_TURBO = :"openai/whisper-large-v3-turbo"

          # @!endgroup
        end
      end
    end
  end
end
