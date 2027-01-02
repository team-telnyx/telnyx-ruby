# typed: strong

module Telnyx
  module Models
    module AI
      class AudioTranscribeParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::AudioTranscribeParams, Telnyx::Internal::AnyHash)
          end

        # ID of the model to use. `distil-whisper/distil-large-v2` is lower latency but
        # English-only. `openai/whisper-large-v3-turbo` is multi-lingual but slightly
        # higher latency. The `deepgram/*` models only accept mp3, wav, and webm files:
        # `deepgram/nova-3` covers ~49 languages plus `multi` and `deepgram/nova-2` covers
        # ~33, while the `-medical` variants are tuned for clinical vocabulary and accept
        # English only (`en` and its regional variants, e.g. `en-US`, `en-GB`).
        # `nvidia/parakeet-v3` is multilingual with automatic language detection;
        # `omi-health/omi-med-stt-v1` is a medical model, English only.
        # `reson8/prerecorded` covers 10 languages, returns word timestamps, and labels
        # speakers via `model_config`. `fish/transcribe-2-pro` (Fish Audio) covers 29
        # languages with automatic language detection, takes recordings up to 60 minutes
        # long (not raw `pcm` files), returns word timestamps, and labels speakers via
        # `model_config`.
        sig { returns(Telnyx::AI::AudioTranscribeParams::Model::OrSymbol) }
        attr_accessor :model

        # The audio file object to transcribe, in one of these formats: flac, mp3, mp4,
        # mpeg, mpga, m4a, oga, ogg, wav, or webm. File uploads are limited to 100 MB.
        # Cannot be used together with `file_url`. Note: the `deepgram/*` models only
        # support mp3, wav, and webm formats.
        sig { returns(T.nilable(Telnyx::Internal::FileInput)) }
        attr_reader :file

        sig { params(file: Telnyx::Internal::FileInput).void }
        attr_writer :file

        # Link to audio file in one of these formats: flac, mp3, mp4, mpeg, mpga, m4a,
        # oga, ogg, wav, or webm. Support for hosted files is limited to 100MB. Cannot be
        # used together with `file`. Note: the `deepgram/*` models only support mp3, wav,
        # and webm formats.
        sig { returns(T.nilable(String)) }
        attr_reader :file_url

        sig { params(file_url: String).void }
        attr_writer :file_url

        # The language of the audio to be transcribed. `deepgram/nova-3` supports ~49
        # languages plus `multi`, and `deepgram/nova-2` supports ~33 plus `multi`; the
        # `-medical` variants are English only (`en` and its regional variants, e.g.
        # `en-US`, `en-GB`). Deepgram models validate on the base language and forward the
        # full tag, so regional variants such as `de-CH` and `pt-BR` are accepted where
        # the base language is supported; an unsupported language returns a 400. For
        # `openai/whisper-large-v3-turbo`, supports multiple languages.
        # `distil-whisper/distil-large-v2` does not support language parameter.
        # `nvidia/parakeet-v3` detects the language automatically;
        # `omi-health/omi-med-stt-v1` is English only. `reson8/prerecorded` accepts `nl`,
        # `en`, `fr`, `fy`, `de`, `it`, `pl`, `pt`, `es` and `sv` (regional variants are
        # transcribed as the base language) and detects the language when it is omitted.
        # `fish/transcribe-2-pro` accepts `ar`, `cs`, `da`, `de`, `el`, `en`, `es`, `fa`,
        # `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`,
        # `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh` (regional variants are sent as
        # the base language) and detects the language when it is omitted or `auto`.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # Additional model-specific configuration parameters. Only allowed with the
        # `deepgram/*` models, `reson8/prerecorded`, `fish/transcribe-2-pro`, and the
        # Parakeet models (`nvidia/parakeet-v3`, `omi-health/omi-med-stt-v1`). Sent as a
        # JSON string in multipart requests; for the `deepgram/*` models it is passed
        # through to Deepgram as query parameters, while `reson8/prerecorded` accepts only
        # `diarize` (speaker labels) and `max_speakers` (1 to 8), the Parakeet models take
        # the same two options, and `fish/transcribe-2-pro` accepts only `diarize`
        # (speaker labels, default `false`) and `max_speakers` (1 or more, requires
        # `diarize`). Any other model with `model_config` returns 400. Can include
        # Deepgram-specific options such as `smart_format`, `punctuate`, `diarize`
        # (speaker labels), `multichannel` (transcribe each channel independently; billed
        # duration is file duration multiplied by the number of channels), `utterances`,
        # `numerals`, and `language`. If `language` is provided both as a top-level
        # parameter and in `model_config`, the top-level parameter takes precedence.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :model_config

        sig { params(model_config: T::Hash[Symbol, T.anything]).void }
        attr_writer :model_config

        # The format of the transcript output. Use `verbose_json` to take advantage of
        # timestamps.
        sig do
          returns(
            T.nilable(
              Telnyx::AI::AudioTranscribeParams::ResponseFormat::OrSymbol
            )
          )
        end
        attr_reader :response_format

        sig do
          params(
            response_format:
              Telnyx::AI::AudioTranscribeParams::ResponseFormat::OrSymbol
          ).void
        end
        attr_writer :response_format

        # The timestamp granularities to populate for this transcription.
        # `response_format` must be set verbose_json to use timestamp granularities.
        # Currently `segment` is supported.
        sig do
          returns(
            T.nilable(
              Telnyx::AI::AudioTranscribeParams::TimestampGranularities::OrSymbol
            )
          )
        end
        attr_reader :timestamp_granularities

        sig do
          params(
            timestamp_granularities:
              Telnyx::AI::AudioTranscribeParams::TimestampGranularities::OrSymbol
          ).void
        end
        attr_writer :timestamp_granularities

        sig do
          params(
            model: Telnyx::AI::AudioTranscribeParams::Model::OrSymbol,
            file: Telnyx::Internal::FileInput,
            file_url: String,
            language: String,
            model_config: T::Hash[Symbol, T.anything],
            response_format:
              Telnyx::AI::AudioTranscribeParams::ResponseFormat::OrSymbol,
            timestamp_granularities:
              Telnyx::AI::AudioTranscribeParams::TimestampGranularities::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the model to use. `distil-whisper/distil-large-v2` is lower latency but
          # English-only. `openai/whisper-large-v3-turbo` is multi-lingual but slightly
          # higher latency. The `deepgram/*` models only accept mp3, wav, and webm files:
          # `deepgram/nova-3` covers ~49 languages plus `multi` and `deepgram/nova-2` covers
          # ~33, while the `-medical` variants are tuned for clinical vocabulary and accept
          # English only (`en` and its regional variants, e.g. `en-US`, `en-GB`).
          # `nvidia/parakeet-v3` is multilingual with automatic language detection;
          # `omi-health/omi-med-stt-v1` is a medical model, English only.
          # `reson8/prerecorded` covers 10 languages, returns word timestamps, and labels
          # speakers via `model_config`. `fish/transcribe-2-pro` (Fish Audio) covers 29
          # languages with automatic language detection, takes recordings up to 60 minutes
          # long (not raw `pcm` files), returns word timestamps, and labels speakers via
          # `model_config`.
          model:,
          # The audio file object to transcribe, in one of these formats: flac, mp3, mp4,
          # mpeg, mpga, m4a, oga, ogg, wav, or webm. File uploads are limited to 100 MB.
          # Cannot be used together with `file_url`. Note: the `deepgram/*` models only
          # support mp3, wav, and webm formats.
          file: nil,
          # Link to audio file in one of these formats: flac, mp3, mp4, mpeg, mpga, m4a,
          # oga, ogg, wav, or webm. Support for hosted files is limited to 100MB. Cannot be
          # used together with `file`. Note: the `deepgram/*` models only support mp3, wav,
          # and webm formats.
          file_url: nil,
          # The language of the audio to be transcribed. `deepgram/nova-3` supports ~49
          # languages plus `multi`, and `deepgram/nova-2` supports ~33 plus `multi`; the
          # `-medical` variants are English only (`en` and its regional variants, e.g.
          # `en-US`, `en-GB`). Deepgram models validate on the base language and forward the
          # full tag, so regional variants such as `de-CH` and `pt-BR` are accepted where
          # the base language is supported; an unsupported language returns a 400. For
          # `openai/whisper-large-v3-turbo`, supports multiple languages.
          # `distil-whisper/distil-large-v2` does not support language parameter.
          # `nvidia/parakeet-v3` detects the language automatically;
          # `omi-health/omi-med-stt-v1` is English only. `reson8/prerecorded` accepts `nl`,
          # `en`, `fr`, `fy`, `de`, `it`, `pl`, `pt`, `es` and `sv` (regional variants are
          # transcribed as the base language) and detects the language when it is omitted.
          # `fish/transcribe-2-pro` accepts `ar`, `cs`, `da`, `de`, `el`, `en`, `es`, `fa`,
          # `fi`, `fr`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `mk`, `ms`, `nl`, `pl`, `pt`,
          # `ro`, `ru`, `sv`, `th`, `tl`, `tr`, `vi`, `zh` (regional variants are sent as
          # the base language) and detects the language when it is omitted or `auto`.
          language: nil,
          # Additional model-specific configuration parameters. Only allowed with the
          # `deepgram/*` models, `reson8/prerecorded`, `fish/transcribe-2-pro`, and the
          # Parakeet models (`nvidia/parakeet-v3`, `omi-health/omi-med-stt-v1`). Sent as a
          # JSON string in multipart requests; for the `deepgram/*` models it is passed
          # through to Deepgram as query parameters, while `reson8/prerecorded` accepts only
          # `diarize` (speaker labels) and `max_speakers` (1 to 8), the Parakeet models take
          # the same two options, and `fish/transcribe-2-pro` accepts only `diarize`
          # (speaker labels, default `false`) and `max_speakers` (1 or more, requires
          # `diarize`). Any other model with `model_config` returns 400. Can include
          # Deepgram-specific options such as `smart_format`, `punctuate`, `diarize`
          # (speaker labels), `multichannel` (transcribe each channel independently; billed
          # duration is file duration multiplied by the number of channels), `utterances`,
          # `numerals`, and `language`. If `language` is provided both as a top-level
          # parameter and in `model_config`, the top-level parameter takes precedence.
          model_config: nil,
          # The format of the transcript output. Use `verbose_json` to take advantage of
          # timestamps.
          response_format: nil,
          # The timestamp granularities to populate for this transcription.
          # `response_format` must be set verbose_json to use timestamp granularities.
          # Currently `segment` is supported.
          timestamp_granularities: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              model: Telnyx::AI::AudioTranscribeParams::Model::OrSymbol,
              file: Telnyx::Internal::FileInput,
              file_url: String,
              language: String,
              model_config: T::Hash[Symbol, T.anything],
              response_format:
                Telnyx::AI::AudioTranscribeParams::ResponseFormat::OrSymbol,
              timestamp_granularities:
                Telnyx::AI::AudioTranscribeParams::TimestampGranularities::OrSymbol,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        # ID of the model to use. `distil-whisper/distil-large-v2` is lower latency but
        # English-only. `openai/whisper-large-v3-turbo` is multi-lingual but slightly
        # higher latency. The `deepgram/*` models only accept mp3, wav, and webm files:
        # `deepgram/nova-3` covers ~49 languages plus `multi` and `deepgram/nova-2` covers
        # ~33, while the `-medical` variants are tuned for clinical vocabulary and accept
        # English only (`en` and its regional variants, e.g. `en-US`, `en-GB`).
        # `nvidia/parakeet-v3` is multilingual with automatic language detection;
        # `omi-health/omi-med-stt-v1` is a medical model, English only.
        # `reson8/prerecorded` covers 10 languages, returns word timestamps, and labels
        # speakers via `model_config`. `fish/transcribe-2-pro` (Fish Audio) covers 29
        # languages with automatic language detection, takes recordings up to 60 minutes
        # long (not raw `pcm` files), returns word timestamps, and labels speakers via
        # `model_config`.
        module Model
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::AudioTranscribeParams::Model)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DISTIL_WHISPER_DISTIL_LARGE_V2 =
            T.let(
              :"distil-whisper/distil-large-v2",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          OPENAI_WHISPER_LARGE_V3_TURBO =
            T.let(
              :"openai/whisper-large-v3-turbo",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_2 =
            T.let(
              :"deepgram/nova-2",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_2_MEDICAL =
            T.let(
              :"deepgram/nova-2-medical",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_3 =
            T.let(
              :"deepgram/nova-3",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          DEEPGRAM_NOVA_3_MEDICAL =
            T.let(
              :"deepgram/nova-3-medical",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          NVIDIA_PARAKEET_V3 =
            T.let(
              :"nvidia/parakeet-v3",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          OMI_HEALTH_OMI_MED_STT_V1 =
            T.let(
              :"omi-health/omi-med-stt-v1",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          RESON8_PRERECORDED =
            T.let(
              :"reson8/prerecorded",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )
          FISH_TRANSCRIBE_2_PRO =
            T.let(
              :"fish/transcribe-2-pro",
              Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::AI::AudioTranscribeParams::Model::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # The format of the transcript output. Use `verbose_json` to take advantage of
        # timestamps.
        module ResponseFormat
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::AudioTranscribeParams::ResponseFormat)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          JSON =
            T.let(
              :json,
              Telnyx::AI::AudioTranscribeParams::ResponseFormat::TaggedSymbol
            )
          VERBOSE_JSON =
            T.let(
              :verbose_json,
              Telnyx::AI::AudioTranscribeParams::ResponseFormat::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::AudioTranscribeParams::ResponseFormat::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The timestamp granularities to populate for this transcription.
        # `response_format` must be set verbose_json to use timestamp granularities.
        # Currently `segment` is supported.
        module TimestampGranularities
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::AI::AudioTranscribeParams::TimestampGranularities
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SEGMENT =
            T.let(
              :segment,
              Telnyx::AI::AudioTranscribeParams::TimestampGranularities::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::AI::AudioTranscribeParams::TimestampGranularities::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
