# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Conversations
        # @see Telnyx::Resources::AI::Conversations::Quality#list
        class ConversationQuality < Telnyx::Internal::Type::BaseModel
          # @!attribute assistant_id
          #   ID of the assistant that handled the call.
          #
          #   @return [String]
          required :assistant_id, String

          # @!attribute assistant_turn_count
          #   Spoken assistant replies.
          #
          #   @return [Integer]
          required :assistant_turn_count, Integer

          # @!attribute assistant_version_id
          #   Assistant version the call ran, when known.
          #
          #   @return [String, nil]
          required :assistant_version_id, String, nil?: true

          # @!attribute conversation_id
          #   ID of the conversation.
          #
          #   @return [String]
          required :conversation_id, String

          # @!attribute duration_ms
          #   Call duration in milliseconds.
          #
          #   @return [Integer]
          required :duration_ms, Integer

          # @!attribute end_reason
          #   Why the call ended. `timeout` covers both the user idle timeout and the maximum
          #   call duration.
          #
          #   @return [Symbol, Telnyx::Models::AI::Conversations::ConversationQuality::EndReason]
          required :end_reason, enum: -> { Telnyx::AI::Conversations::ConversationQuality::EndReason }

          # @!attribute ended_at
          #   When the call ended.
          #
          #   @return [Time]
          required :ended_at, Time

          # @!attribute error_count
          #   Errors reported during the call, including the one that ended it.
          #
          #   @return [Integer]
          required :error_count, Integer

          # @!attribute llm_failure
          #   The language model failed at least once.
          #
          #   @return [Boolean]
          required :llm_failure, Telnyx::Internal::Type::Boolean

          # @!attribute loop_detected
          #   The assistant gave 3 or more near-identical replies in a row.
          #
          #   @return [Boolean]
          required :loop_detected, Telnyx::Internal::Type::Boolean

          # @!attribute max_repeated_replies
          #   Longest run of consecutive near-identical assistant replies.
          #
          #   @return [Integer]
          required :max_repeated_replies, Integer

          # @!attribute response_latency_p50_ms
          #   Median time from the end of the caller's speech to the start of the assistant's
          #   reply; null without such a reply.
          #
          #   @return [Integer, nil]
          required :response_latency_p50_ms, Integer, nil?: true

          # @!attribute response_latency_p95_ms
          #   95th percentile (nearest rank) of the same response latency; null without such a
          #   reply.
          #
          #   @return [Integer, nil]
          required :response_latency_p95_ms, Integer, nil?: true

          # @!attribute silence_timeout_count
          #   User-silence timeouts hit: idle re-prompts plus the idle hangup.
          #
          #   @return [Integer]
          required :silence_timeout_count, Integer

          # @!attribute started_at
          #   When the assistant started.
          #
          #   @return [Time]
          required :started_at, Time

          # @!attribute stt_failure
          #   Speech-to-text failed at least once.
          #
          #   @return [Boolean]
          required :stt_failure, Telnyx::Internal::Type::Boolean

          # @!attribute task_success
          #   From the conversation's latest completed insight whose result has a boolean
          #   `task_success` field; null until such an insight exists.
          #
          #   @return [Boolean, nil]
          required :task_success, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute time_to_first_speech_ms
          #   Time from the start request to the first assistant audio sent to the call; null
          #   when not measured (the assistant never spoke, or a Realtime WebSocket session).
          #
          #   @return [Integer, nil]
          required :time_to_first_speech_ms, Integer, nil?: true

          # @!attribute tts_failure
          #   Text-to-speech failed at least once.
          #
          #   @return [Boolean]
          required :tts_failure, Telnyx::Internal::Type::Boolean

          # @!attribute user_turn_count
          #   Caller utterances transcribed to non-empty text.
          #
          #   @return [Integer]
          required :user_turn_count, Integer

          # @!method initialize(assistant_id:, assistant_turn_count:, assistant_version_id:, conversation_id:, duration_ms:, end_reason:, ended_at:, error_count:, llm_failure:, loop_detected:, max_repeated_replies:, response_latency_p50_ms:, response_latency_p95_ms:, silence_timeout_count:, started_at:, stt_failure:, task_success:, time_to_first_speech_ms:, tts_failure:, user_turn_count:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Conversations::ConversationQuality} for more details.
          #
          #   Per-call quality record of an AI Assistant voice call. See
          #   [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          #   for definitions.
          #
          #   @param assistant_id [String] ID of the assistant that handled the call.
          #
          #   @param assistant_turn_count [Integer] Spoken assistant replies.
          #
          #   @param assistant_version_id [String, nil] Assistant version the call ran, when known.
          #
          #   @param conversation_id [String] ID of the conversation.
          #
          #   @param duration_ms [Integer] Call duration in milliseconds.
          #
          #   @param end_reason [Symbol, Telnyx::Models::AI::Conversations::ConversationQuality::EndReason] Why the call ended. `timeout` covers both the user idle timeout and the maximum
          #
          #   @param ended_at [Time] When the call ended.
          #
          #   @param error_count [Integer] Errors reported during the call, including the one that ended it.
          #
          #   @param llm_failure [Boolean] The language model failed at least once.
          #
          #   @param loop_detected [Boolean] The assistant gave 3 or more near-identical replies in a row.
          #
          #   @param max_repeated_replies [Integer] Longest run of consecutive near-identical assistant replies.
          #
          #   @param response_latency_p50_ms [Integer, nil] Median time from the end of the caller's speech to the start of the assistant's
          #
          #   @param response_latency_p95_ms [Integer, nil] 95th percentile (nearest rank) of the same response latency; null without such a
          #
          #   @param silence_timeout_count [Integer] User-silence timeouts hit: idle re-prompts plus the idle hangup.
          #
          #   @param started_at [Time] When the assistant started.
          #
          #   @param stt_failure [Boolean] Speech-to-text failed at least once.
          #
          #   @param task_success [Boolean, nil] From the conversation's latest completed insight whose result has a boolean `tas
          #
          #   @param time_to_first_speech_ms [Integer, nil] Time from the start request to the first assistant audio sent to the call; null
          #
          #   @param tts_failure [Boolean] Text-to-speech failed at least once.
          #
          #   @param user_turn_count [Integer] Caller utterances transcribed to non-empty text.

          # Why the call ended. `timeout` covers both the user idle timeout and the maximum
          # call duration.
          #
          # @see Telnyx::Models::AI::Conversations::ConversationQuality#end_reason
          module EndReason
            extend Telnyx::Internal::Type::Enum

            USER_HANGUP = :user_hangup
            ASSISTANT_HANGUP = :assistant_hangup
            TRANSFER = :transfer
            ERROR = :error
            TIMEOUT = :timeout
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      ConversationQuality = Conversations::ConversationQuality
    end
  end
end
