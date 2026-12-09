# typed: strong

module Telnyx
  module Models
    module Calls
      class TranscriptionConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Calls::TranscriptionConfig, Telnyx::Internal::AnyHash)
          end

        # Integration secret identifier for the key the transcription provider is called
        # with. Required with a community STT engine, whose key belongs to that engine.
        # Also used for Azure transcription regions that require a customer-provided key.
        sig { returns(T.nilable(String)) }
        attr_reader :api_key_ref

        sig { params(api_key_ref: String).void }
        attr_writer :api_key_ref

        # The language of the audio to be transcribed. If not set, or if set to `auto`,
        # supported models will automatically detect the language. Supported and
        # meaningful values depend on the selected transcription `model`. For
        # `deepgram/flux`, supported values are: `auto` (Telnyx language detection
        # controls the language hint), `multi` (no language hint), and language-specific
        # hints `en`, `es`, `fr`, `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For
        # `soniox/stt-rt-v4` and `soniox/stt-rt-v6`, `auto` omits the language hint and
        # lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
        # that language. For `assemblyai/stt-3-7-realtime-agent` (and its legacy aliases
        # `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
        # `assemblyai/universal-streaming`), `auto` (or unset) enables native multilingual
        # code-switching; language codes (`en`, `es`, `de`, `fr`, `pt`, `it`, `tr`, `nl`,
        # `sv`, `no`, `da`, `fi`, `hi`, `vi`, `ar`, `he`, `ja`, `zh`, `ur`, `ru`, `ko`,
        # `ca`, `gl`, `ro`, `et`, `fa`, `yue`, `af`, `mr`, `zu`, `xh`, `nn`) bias the
        # session to that language. For `humain/realtime`, supported values are `ar`,
        # `en`, `codeswitch` (Arabic/English code-switching), and `auto` (resolves
        # server-side to code-switching). Unlike other models, `humain/realtime` does not
        # fall back to `auto` when `language` is omitted — omitting it applies `en`
        # instead. For `reson8/turns`, supported values are `auto` (or unset) for
        # automatic language detection, and the language codes `nl`, `en`, `fr`, `fy`,
        # `de`, `it`, `pl`, `pt`, `es`, and `sv` to fix the transcription language. For
        # `cohere/ar-stt`, supported values are `ar` and `en`; unlike other models, this
        # model does not auto-detect and defaults to `ar` when `language` is omitted. For
        # `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
        # Realtime language list (see `SpeechmaticsTranscriptionLanguage`); unset defaults
        # to `en`, while an explicit `auto`, `auto_beta`, or `multi` is rejected (unlike
        # `speechmatics/standard`, which defaults to `en`). For
        # `fish/transcribe-stream-2`, supported values are `auto` (or unset) and `ar`,
        # `cs`, `da`, `de`, `el`, `en`, `es`, `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`,
        # `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`,
        # `vi`, `zh`; Fish Audio detects the language of each turn, so a code is validated
        # but does not change recognition.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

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
        sig do
          returns(
            T.nilable(
              T.any(Telnyx::Calls::TranscriptionConfig::Model::OrSymbol, String)
            )
          )
        end
        attr_reader :model

        sig do
          params(
            model:
              T.any(Telnyx::Calls::TranscriptionConfig::Model::OrSymbol, String)
          ).void
        end
        attr_writer :model

        # The settings associated with speech to text for the voice assistant. This is
        # only relevant if the assistant uses a text-to-text language model. Any assistant
        # using a model with native audio support (e.g. `fixie-ai/ultravox-v0_4`) will
        # ignore this field.
        sig do
          params(
            api_key_ref: String,
            language: String,
            model:
              T.any(Telnyx::Calls::TranscriptionConfig::Model::OrSymbol, String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Integration secret identifier for the key the transcription provider is called
          # with. Required with a community STT engine, whose key belongs to that engine.
          # Also used for Azure transcription regions that require a customer-provided key.
          api_key_ref: nil,
          # The language of the audio to be transcribed. If not set, or if set to `auto`,
          # supported models will automatically detect the language. Supported and
          # meaningful values depend on the selected transcription `model`. For
          # `deepgram/flux`, supported values are: `auto` (Telnyx language detection
          # controls the language hint), `multi` (no language hint), and language-specific
          # hints `en`, `es`, `fr`, `de`, `hi`, `ru`, `pt`, `ja`, `it`, and `nl`. For
          # `soniox/stt-rt-v4` and `soniox/stt-rt-v6`, `auto` omits the language hint and
          # lets Soniox auto-detect; ISO 639-1 codes (e.g. `en`, `es`) bias detection toward
          # that language. For `assemblyai/stt-3-7-realtime-agent` (and its legacy aliases
          # `assemblyai/universal-3-6-pro`, `assemblyai/universal-3-5-pro`, and
          # `assemblyai/universal-streaming`), `auto` (or unset) enables native multilingual
          # code-switching; language codes (`en`, `es`, `de`, `fr`, `pt`, `it`, `tr`, `nl`,
          # `sv`, `no`, `da`, `fi`, `hi`, `vi`, `ar`, `he`, `ja`, `zh`, `ur`, `ru`, `ko`,
          # `ca`, `gl`, `ro`, `et`, `fa`, `yue`, `af`, `mr`, `zu`, `xh`, `nn`) bias the
          # session to that language. For `humain/realtime`, supported values are `ar`,
          # `en`, `codeswitch` (Arabic/English code-switching), and `auto` (resolves
          # server-side to code-switching). Unlike other models, `humain/realtime` does not
          # fall back to `auto` when `language` is omitted — omitting it applies `en`
          # instead. For `reson8/turns`, supported values are `auto` (or unset) for
          # automatic language detection, and the language codes `nl`, `en`, `fr`, `fy`,
          # `de`, `it`, `pl`, `pt`, `es`, and `sv` to fix the transcription language. For
          # `cohere/ar-stt`, supported values are `ar` and `en`; unlike other models, this
          # model does not auto-detect and defaults to `ar` when `language` is omitted. For
          # `speechmatics/linden-1`, there is no auto-detect; set a code from Speechmatics'
          # Realtime language list (see `SpeechmaticsTranscriptionLanguage`); unset defaults
          # to `en`, while an explicit `auto`, `auto_beta`, or `multi` is rejected (unlike
          # `speechmatics/standard`, which defaults to `en`). For
          # `fish/transcribe-stream-2`, supported values are `auto` (or unset) and `ar`,
          # `cs`, `da`, `de`, `el`, `en`, `es`, `fa`, `fi`, `fr`, `hi`, `hu`, `id`, `it`,
          # `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`, `ro`, `ru`, `sv`, `th`, `tl`, `tr`,
          # `vi`, `zh`; Fish Audio detects the language of each turn, so a code is validated
          # but does not change recognition.
          language: nil,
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
          model: nil
        )
        end

        sig do
          override.returns(
            {
              api_key_ref: String,
              language: String,
              model:
                T.any(
                  Telnyx::Calls::TranscriptionConfig::Model::OrSymbol,
                  String
                )
            }
          )
        end
        def to_hash
        end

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
        module Model
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol,
                String
              )
            end

          sig do
            override.returns(
              T::Array[Telnyx::Calls::TranscriptionConfig::Model::Variants]
            )
          end
          def self.variants
          end

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::TranscriptionConfig::Model)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DEEPGRAM_FLUX =
            T.let(
              :"deepgram/flux",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          FLUX =
            T.let(
              :flux,
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_3 =
            T.let(
              :"deepgram/nova-3",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_2 =
            T.let(
              :"deepgram/nova-2",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          SPEECHMATICS_STANDARD =
            T.let(
              :"speechmatics/standard",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          SPEECHMATICS_ENHANCED =
            T.let(
              :"speechmatics/enhanced",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          SPEECHMATICS_LINDEN_1 =
            T.let(
              :"speechmatics/linden-1",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          ASSEMBLYAI_STT_3_7_REALTIME_AGENT =
            T.let(
              :"assemblyai/stt-3-7-realtime-agent",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_3_6_PRO =
            T.let(
              :"assemblyai/universal-3-6-pro",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_3_5_PRO =
            T.let(
              :"assemblyai/universal-3-5-pro",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          ASSEMBLYAI_UNIVERSAL_STREAMING =
            T.let(
              :"assemblyai/universal-streaming",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          XAI_GROK_STT =
            T.let(
              :"xai/grok-stt",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          SONIOX_STT_RT_V4 =
            T.let(
              :"soniox/stt-rt-v4",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          SONIOX_STT_RT_V6 =
            T.let(
              :"soniox/stt-rt-v6",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          NVIDIA_PARAKEET_V3 =
            T.let(
              :"nvidia/parakeet-v3",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          OMI_HEALTH_OMI_MED_STT_V1 =
            T.let(
              :"omi-health/omi-med-stt-v1",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          HUMAIN_REALTIME =
            T.let(
              :"humain/realtime",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          RESON8_TURNS =
            T.let(
              :"reson8/turns",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          FISH_TRANSCRIBE_STREAM_2 =
            T.let(
              :"fish/transcribe-stream-2",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          COHERE_AR_STT =
            T.let(
              :"cohere/ar-stt",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          AZURE_FAST =
            T.let(
              :"azure/fast",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          AZURE_REALTIME =
            T.let(
              :"azure/realtime",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          GOOGLE_LATEST_LONG =
            T.let(
              :"google/latest_long",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          DISTIL_WHISPER_DISTIL_LARGE_V2 =
            T.let(
              :"distil-whisper/distil-large-v2",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
          OPENAI_WHISPER_LARGE_V3_TURBO =
            T.let(
              :"openai/whisper-large-v3-turbo",
              Telnyx::Calls::TranscriptionConfig::Model::TaggedSymbol
            )
        end
      end
    end
  end
end
