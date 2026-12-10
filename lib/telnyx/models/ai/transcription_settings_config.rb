# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class TranscriptionSettingsConfig < Telnyx::Internal::Type::BaseModel
        # @!attribute context
        #   Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
        #   comma-separated list of terms to boost for recognition during transcription, for
        #   staff names, building names, or other domain-specific vocabulary. This field may
        #   be templated with
        #   [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        #   using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
        #   resolved at call time before the value is sent to Soniox.
        #
        #   @return [String, nil]
        optional :context, String

        # @!attribute eager_eot_threshold
        #   Available only for deepgram/flux. Confidence threshold for eager end of turn
        #   detection. Must be lower than or equal to eot_threshold. Setting this equal to
        #   eot_threshold effectively disables eager end of turn.
        #
        #   @return [Float, nil]
        optional :eager_eot_threshold, Float

        # @!attribute enable_endpoint_detection
        #   Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        #   When true, Soniox emits end-of-utterance events at the cadence configured by
        #   `max_endpoint_delay_ms`.
        #
        #   @return [Boolean, nil]
        optional :enable_endpoint_detection, Telnyx::Internal::Type::Boolean

        # @!attribute end_of_turn_confidence_threshold
        #   @deprecated Ignored. Configure AssemblyAI turn detection with min_turn_silence and
        #   max_turn_silence instead.
        #
        #   Deprecated and ignored. Accepted for backwards compatibility. AssemblyAI turn
        #   detection is configured with min_turn_silence and max_turn_silence.
        #
        #   @return [Float, nil]
        optional :end_of_turn_confidence_threshold, Float

        # @!attribute eot_threshold
        #   Available only for deepgram/flux. Confidence required to trigger an end of turn.
        #   Higher values = more reliable turn detection but slightly increased latency.
        #
        #   @return [Float, nil]
        optional :eot_threshold, Float

        # @!attribute eot_timeout_ms
        #   Available only for deepgram/flux. Maximum milliseconds of silence before forcing
        #   an end of turn, regardless of confidence. Telnyx passes this value to Deepgram
        #   Flux, which applies it only after it has detected the start of a turn: it caps
        #   the silence that follows speech inside that turn. It does not bound silence when
        #   no turn was detected, for example when the caller has not spoken.
        #
        #   @return [Integer, nil]
        optional :eot_timeout_ms, Integer

        # @!attribute interim_results
        #   Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        #   When true, Soniox streams interim (non-final) results in addition to finalized
        #   transcripts.
        #
        #   @return [Boolean, nil]
        optional :interim_results, Telnyx::Internal::Type::Boolean

        # @!attribute keyterm
        #   A comma-separated list of key terms to boost for recognition during
        #   transcription, used by Deepgram, Reson8, Speechmatics Linden 1, AssemblyAI and
        #   Fish Audio fish/transcribe-stream-2 models. Helps improve accuracy for
        #   domain-specific terminology, proper nouns, or uncommon words. At most 1000
        #   characters in total. For assemblyai/stt-3-7-realtime-agent (and its legacy
        #   aliases assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        #   assemblyai/universal-streaming), also at most 100 terms of up to 50 characters
        #   each. For fish/transcribe-stream-2, the first 100 distinct terms are used, each
        #   shortened to 32 characters. This field may be templated with
        #   [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        #   using mustache syntax (e.g. `Telnyx,{{customer_name}},VoIP`). Variables are
        #   resolved at call time before the value is sent to the speech-to-text engine.
        #
        #   @return [String, nil]
        optional :keyterm, String

        # @!attribute language_hints
        #   Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A
        #   list of ISO 639-1 language codes (e.g. `["nl", "fr"]`) to pin recognition to
        #   multiple languages at once, overriding the single hint derived from `language`.
        #
        #   @return [Array<String>, nil]
        optional :language_hints, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute max_endpoint_delay_ms
        #   Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6.
        #   Maximum silence (in milliseconds) before Soniox emits an end-of-utterance event.
        #   Only honored when `enable_endpoint_detection` is true.
        #
        #   @return [Integer, nil]
        optional :max_endpoint_delay_ms, Integer

        # @!attribute max_turn_silence
        #   Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        #   assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        #   assemblyai/universal-streaming). Maximum duration of silence in milliseconds
        #   before forcing an end of turn.
        #
        #   @return [Integer, nil]
        optional :max_turn_silence, Integer

        # @!attribute min_turn_silence
        #   Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        #   assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        #   assemblyai/universal-streaming). Minimum duration of silence in milliseconds
        #   before a turn can end. Must be less than or equal to max_turn_silence.
        #
        #   @return [Integer, nil]
        optional :min_turn_silence, Integer

        # @!attribute numerals
        #
        #   @return [Boolean, nil]
        optional :numerals, Telnyx::Internal::Type::Boolean

        # @!attribute prompt
        #   Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases
        #   assemblyai/universal-3-6-pro, assemblyai/universal-3-5-pro, and
        #   assemblyai/universal-streaming). Context about the conversation (domain, names,
        #   terms) to improve transcription; describe the content, do not give instructions.
        #   Leave empty unless needed. At most 1750 characters.
        #
        #   @return [String, nil]
        optional :prompt, String

        # @!attribute remove_disfluencies
        #   Available only for speechmatics/linden-1. When true, filler words such as "um"
        #   and "uh" are removed from the transcript. Disfluency removal is supported only
        #   for `ar`, `cmn`, `da`, `de`, `el`, `en`, `es`, `fr`, `he`, `hi`, `hu`, `it`,
        #   `ja`, `nl`, `pl`, `pt`, and `ru`, determined by the base language (so `en-US`,
        #   `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant` are supported); for other
        #   languages, filler words remain in the transcript.
        #
        #   @return [Boolean, nil]
        optional :remove_disfluencies, Telnyx::Internal::Type::Boolean

        # @!attribute smart_format
        #
        #   @return [Boolean, nil]
        optional :smart_format, Telnyx::Internal::Type::Boolean

        # @!method initialize(context: nil, eager_eot_threshold: nil, enable_endpoint_detection: nil, end_of_turn_confidence_threshold: nil, eot_threshold: nil, eot_timeout_ms: nil, interim_results: nil, keyterm: nil, language_hints: nil, max_endpoint_delay_ms: nil, max_turn_silence: nil, min_turn_silence: nil, numerals: nil, prompt: nil, remove_disfluencies: nil, smart_format: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::TranscriptionSettingsConfig} for more details.
        #
        #   @param context [String] Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A c
        #
        #   @param eager_eot_threshold [Float] Available only for deepgram/flux. Confidence threshold for eager end of turn det
        #
        #   @param enable_endpoint_detection [Boolean] Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. Whe
        #
        #   @param end_of_turn_confidence_threshold [Float] Deprecated and ignored. Accepted for backwards compatibility. AssemblyAI turn de
        #
        #   @param eot_threshold [Float] Available only for deepgram/flux. Confidence required to trigger an end of turn.
        #
        #   @param eot_timeout_ms [Integer] Available only for deepgram/flux. Maximum milliseconds of silence before forcing
        #
        #   @param interim_results [Boolean] Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. Whe
        #
        #   @param keyterm [String] A comma-separated list of key terms to boost for recognition during transcriptio
        #
        #   @param language_hints [Array<String>] Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. A l
        #
        #   @param max_endpoint_delay_ms [Integer] Available only for soniox/stt-rt-v4, soniox/stt-rt-v5, and soniox/stt-rt-v6. Max
        #
        #   @param max_turn_silence [Integer] Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases ass
        #
        #   @param min_turn_silence [Integer] Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases ass
        #
        #   @param numerals [Boolean]
        #
        #   @param prompt [String] Available only for assemblyai/stt-3-7-realtime-agent (and its legacy aliases ass
        #
        #   @param remove_disfluencies [Boolean] Available only for speechmatics/linden-1. When true, filler words such as "um" a
        #
        #   @param smart_format [Boolean]
      end
    end
  end
end
