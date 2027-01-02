# typed: strong

module Telnyx
  module Models
    module AI
      class TranscriptionSettingsConfig < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AI::TranscriptionSettingsConfig,
              Telnyx::Internal::AnyHash
            )
          end

        # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
        # comma-separated list of terms to boost for recognition during transcription, for
        # staff names, building names, or other domain-specific vocabulary. This field may
        # be templated with
        # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        # using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
        # resolved at call time before the value is sent to Soniox.
        sig { returns(T.nilable(String)) }
        attr_reader :context

        sig { params(context: String).void }
        attr_writer :context

        # Available only for deepgram/flux. Confidence threshold for eager end of turn
        # detection. Must be lower than or equal to eot_threshold. Setting this equal to
        # eot_threshold effectively disables eager end of turn.
        sig { returns(T.nilable(Float)) }
        attr_reader :eager_eot_threshold

        sig { params(eager_eot_threshold: Float).void }
        attr_writer :eager_eot_threshold

        # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        # When true, Soniox emits end-of-utterance events at the cadence configured by
        # `max_endpoint_delay_ms`.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :enable_endpoint_detection

        sig { params(enable_endpoint_detection: T::Boolean).void }
        attr_writer :enable_endpoint_detection

        # Deprecated and ignored. Accepted for backwards compatibility. AssemblyAI turn
        # detection is configured with min_turn_silence and max_turn_silence.
        sig { returns(T.nilable(Float)) }
        attr_reader :end_of_turn_confidence_threshold

        sig { params(end_of_turn_confidence_threshold: Float).void }
        attr_writer :end_of_turn_confidence_threshold

        # Available only for deepgram/flux. Confidence required to trigger an end of turn.
        # Higher values = more reliable turn detection but slightly increased latency.
        sig { returns(T.nilable(Float)) }
        attr_reader :eot_threshold

        sig { params(eot_threshold: Float).void }
        attr_writer :eot_threshold

        # Available only for deepgram/flux. Maximum milliseconds of silence before forcing
        # an end of turn, regardless of confidence. Telnyx passes this value to Deepgram
        # Flux, which applies it only after it has detected the start of a turn: it caps
        # the silence that follows speech inside that turn. It does not bound silence when
        # no turn was detected, for example when the caller has not spoken.
        sig { returns(T.nilable(Integer)) }
        attr_reader :eot_timeout_ms

        sig { params(eot_timeout_ms: Integer).void }
        attr_writer :eot_timeout_ms

        # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        # When true, Soniox streams interim (non-final) results in addition to finalized
        # transcripts.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :interim_results

        sig { params(interim_results: T::Boolean).void }
        attr_writer :interim_results

        # A comma-separated list of key terms to boost for recognition during
        # transcription, used by Deepgram, Reson8, Speechmatics Linden 1, AssemblyAI and
        # Fish Audio fish/transcribe-stream-2 models. Helps improve accuracy for
        # domain-specific terminology, proper nouns, or uncommon words. At most 1000
        # characters in total. For assemblyai/stt-3-7-realtime-agent (and its legacy
        # aliases assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        # assemblyai/universal-streaming), also at most 100 terms of up to 50 characters
        # each. For fish/transcribe-stream-2, the first 100 distinct terms are used, each
        # shortened to 32 characters. This field may be templated with
        # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        # using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
        # resolved at call time before the value is sent to the speech-to-text engine.
        sig { returns(T.nilable(String)) }
        attr_reader :keyterm

        sig { params(keyterm: String).void }
        attr_writer :keyterm

        # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
        # list of ISO 639-1 language codes (e.g. `["nl", "fr"]`) to pin recognition to
        # multiple languages at once, overriding the single hint derived from `language`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :language_hints

        sig { params(language_hints: T::Array[String]).void }
        attr_writer :language_hints

        # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        # Maximum silence (in milliseconds) before Soniox emits an end-of-utterance event.
        # Only honored when `enable_endpoint_detection` is true.
        sig { returns(T.nilable(Integer)) }
        attr_reader :max_endpoint_delay_ms

        sig { params(max_endpoint_delay_ms: Integer).void }
        attr_writer :max_endpoint_delay_ms

        # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        # assemblyai/universal-streaming). Maximum duration of silence in milliseconds
        # before forcing an end of turn.
        sig { returns(T.nilable(Integer)) }
        attr_reader :max_turn_silence

        sig { params(max_turn_silence: Integer).void }
        attr_writer :max_turn_silence

        # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        # assemblyai/universal-streaming). Minimum duration of silence in milliseconds
        # before a turn can end. Must be less than or equal to max_turn_silence.
        sig { returns(T.nilable(Integer)) }
        attr_reader :min_turn_silence

        sig { params(min_turn_silence: Integer).void }
        attr_writer :min_turn_silence

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :numerals

        sig { params(numerals: T::Boolean).void }
        attr_writer :numerals

        # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        # assemblyai/universal-streaming). Context about the conversation (domain, names,
        # terms) to improve transcription; describe the content, do not give instructions.
        # Leave empty unless needed. At most 1750 characters.
        sig { returns(T.nilable(String)) }
        attr_reader :prompt

        sig { params(prompt: String).void }
        attr_writer :prompt

        # Available only for speechmatics/linden-1. When true, filler words such as "um"
        # and "uh" are removed from the transcript. Disfluency removal is supported only
        # for `ar`, `cmn`, `da`, `de`, `el`, `en`, `es`, `fr`, `he`, `hi`, `hu`, `it`,
        # `ja`, `nl`, `pl`, `pt`, and `ru`, determined by the base language (so `en-US`,
        # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant` are supported); for other
        # languages, filler words remain in the transcript.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :remove_disfluencies

        sig { params(remove_disfluencies: T::Boolean).void }
        attr_writer :remove_disfluencies

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :smart_format

        sig { params(smart_format: T::Boolean).void }
        attr_writer :smart_format

        sig do
          params(
            context: String,
            eager_eot_threshold: Float,
            enable_endpoint_detection: T::Boolean,
            end_of_turn_confidence_threshold: Float,
            eot_threshold: Float,
            eot_timeout_ms: Integer,
            interim_results: T::Boolean,
            keyterm: String,
            language_hints: T::Array[String],
            max_endpoint_delay_ms: Integer,
            max_turn_silence: Integer,
            min_turn_silence: Integer,
            numerals: T::Boolean,
            prompt: String,
            remove_disfluencies: T::Boolean,
            smart_format: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
          # comma-separated list of terms to boost for recognition during transcription, for
          # staff names, building names, or other domain-specific vocabulary. This field may
          # be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
          # resolved at call time before the value is sent to Soniox.
          context: nil,
          # Available only for deepgram/flux. Confidence threshold for eager end of turn
          # detection. Must be lower than or equal to eot_threshold. Setting this equal to
          # eot_threshold effectively disables eager end of turn.
          eager_eot_threshold: nil,
          # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
          # When true, Soniox emits end-of-utterance events at the cadence configured by
          # `max_endpoint_delay_ms`.
          enable_endpoint_detection: nil,
          # Deprecated and ignored. Accepted for backwards compatibility. AssemblyAI turn
          # detection is configured with min_turn_silence and max_turn_silence.
          end_of_turn_confidence_threshold: nil,
          # Available only for deepgram/flux. Confidence required to trigger an end of turn.
          # Higher values = more reliable turn detection but slightly increased latency.
          eot_threshold: nil,
          # Available only for deepgram/flux. Maximum milliseconds of silence before forcing
          # an end of turn, regardless of confidence. Telnyx passes this value to Deepgram
          # Flux, which applies it only after it has detected the start of a turn: it caps
          # the silence that follows speech inside that turn. It does not bound silence when
          # no turn was detected, for example when the caller has not spoken.
          eot_timeout_ms: nil,
          # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
          # When true, Soniox streams interim (non-final) results in addition to finalized
          # transcripts.
          interim_results: nil,
          # A comma-separated list of key terms to boost for recognition during
          # transcription, used by Deepgram, Reson8, Speechmatics Linden 1, AssemblyAI and
          # Fish Audio fish/transcribe-stream-2 models. Helps improve accuracy for
          # domain-specific terminology, proper nouns, or uncommon words. At most 1000
          # characters in total. For assemblyai/stt-3-7-realtime-agent (and its legacy
          # aliases assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
          # assemblyai/universal-streaming), also at most 100 terms of up to 50 characters
          # each. For fish/transcribe-stream-2, the first 100 distinct terms are used, each
          # shortened to 32 characters. This field may be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
          # resolved at call time before the value is sent to the speech-to-text engine.
          keyterm: nil,
          # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
          # list of ISO 639-1 language codes (e.g. `["nl", "fr"]`) to pin recognition to
          # multiple languages at once, overriding the single hint derived from `language`.
          language_hints: nil,
          # Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
          # Maximum silence (in milliseconds) before Soniox emits an end-of-utterance event.
          # Only honored when `enable_endpoint_detection` is true.
          max_endpoint_delay_ms: nil,
          # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
          # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
          # assemblyai/universal-streaming). Maximum duration of silence in milliseconds
          # before forcing an end of turn.
          max_turn_silence: nil,
          # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
          # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
          # assemblyai/universal-streaming). Minimum duration of silence in milliseconds
          # before a turn can end. Must be less than or equal to max_turn_silence.
          min_turn_silence: nil,
          numerals: nil,
          # Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
          # assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
          # assemblyai/universal-streaming). Context about the conversation (domain, names,
          # terms) to improve transcription; describe the content, do not give instructions.
          # Leave empty unless needed. At most 1750 characters.
          prompt: nil,
          # Available only for speechmatics/linden-1. When true, filler words such as "um"
          # and "uh" are removed from the transcript. Disfluency removal is supported only
          # for `ar`, `cmn`, `da`, `de`, `el`, `en`, `es`, `fr`, `he`, `hi`, `hu`, `it`,
          # `ja`, `nl`, `pl`, `pt`, and `ru`, determined by the base language (so `en-US`,
          # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant` are supported); for other
          # languages, filler words remain in the transcript.
          remove_disfluencies: nil,
          smart_format: nil
        )
        end

        sig do
          override.returns(
            {
              context: String,
              eager_eot_threshold: Float,
              enable_endpoint_detection: T::Boolean,
              end_of_turn_confidence_threshold: Float,
              eot_threshold: Float,
              eot_timeout_ms: Integer,
              interim_results: T::Boolean,
              keyterm: String,
              language_hints: T::Array[String],
              max_endpoint_delay_ms: Integer,
              max_turn_silence: Integer,
              min_turn_silence: Integer,
              numerals: T::Boolean,
              prompt: String,
              remove_disfluencies: T::Boolean,
              smart_format: T::Boolean
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
