# typed: strong

module Telnyx
  module Models
    module AI
      ConversationQuality = Conversations::ConversationQuality

      module Conversations
        class ConversationQuality < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Conversations::ConversationQuality,
                Telnyx::Internal::AnyHash
              )
            end

          # ID of the assistant that handled the call.
          sig { returns(String) }
          attr_accessor :assistant_id

          # Spoken assistant replies.
          sig { returns(Integer) }
          attr_accessor :assistant_turn_count

          # Assistant version the call ran, when known.
          sig { returns(T.nilable(String)) }
          attr_accessor :assistant_version_id

          # ID of the conversation.
          sig { returns(String) }
          attr_accessor :conversation_id

          # Call duration in milliseconds.
          sig { returns(Integer) }
          attr_accessor :duration_ms

          # Why the call ended. `timeout` covers both the user idle timeout and the maximum
          # call duration.
          sig do
            returns(
              Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
            )
          end
          attr_accessor :end_reason

          # When the call ended.
          sig { returns(Time) }
          attr_accessor :ended_at

          # Errors reported during the call, including the one that ended it.
          sig { returns(Integer) }
          attr_accessor :error_count

          # The language model failed at least once.
          sig { returns(T::Boolean) }
          attr_accessor :llm_failure

          # The assistant gave 3 or more near-identical replies in a row.
          sig { returns(T::Boolean) }
          attr_accessor :loop_detected

          # Longest run of consecutive near-identical assistant replies.
          sig { returns(Integer) }
          attr_accessor :max_repeated_replies

          # Median time from the end of the caller's speech to the start of the assistant's
          # reply; null without such a reply.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :response_latency_p50_ms

          # 95th percentile (nearest rank) of the same response latency; null without such a
          # reply.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :response_latency_p95_ms

          # User-silence timeouts hit: idle re-prompts plus the idle hangup.
          sig { returns(Integer) }
          attr_accessor :silence_timeout_count

          # When the assistant started.
          sig { returns(Time) }
          attr_accessor :started_at

          # Speech-to-text failed at least once.
          sig { returns(T::Boolean) }
          attr_accessor :stt_failure

          # From the conversation's latest completed insight whose result has a boolean
          # `task_success` field; null until such an insight exists.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :task_success

          # Time from the start request to the first assistant audio sent to the call; null
          # when not measured (the assistant never spoke, or a Realtime WebSocket session).
          sig { returns(T.nilable(Integer)) }
          attr_accessor :time_to_first_speech_ms

          # Text-to-speech failed at least once.
          sig { returns(T::Boolean) }
          attr_accessor :tts_failure

          # Caller utterances transcribed to non-empty text.
          sig { returns(Integer) }
          attr_accessor :user_turn_count

          # Per-call quality record of an AI Assistant voice call. See
          # [Call quality signals](https://developers.telnyx.com/docs/inference/ai-insights/call-quality)
          # for definitions.
          sig do
            params(
              assistant_id: String,
              assistant_turn_count: Integer,
              assistant_version_id: T.nilable(String),
              conversation_id: String,
              duration_ms: Integer,
              end_reason:
                Telnyx::AI::Conversations::ConversationQuality::EndReason::OrSymbol,
              ended_at: Time,
              error_count: Integer,
              llm_failure: T::Boolean,
              loop_detected: T::Boolean,
              max_repeated_replies: Integer,
              response_latency_p50_ms: T.nilable(Integer),
              response_latency_p95_ms: T.nilable(Integer),
              silence_timeout_count: Integer,
              started_at: Time,
              stt_failure: T::Boolean,
              task_success: T.nilable(T::Boolean),
              time_to_first_speech_ms: T.nilable(Integer),
              tts_failure: T::Boolean,
              user_turn_count: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the assistant that handled the call.
            assistant_id:,
            # Spoken assistant replies.
            assistant_turn_count:,
            # Assistant version the call ran, when known.
            assistant_version_id:,
            # ID of the conversation.
            conversation_id:,
            # Call duration in milliseconds.
            duration_ms:,
            # Why the call ended. `timeout` covers both the user idle timeout and the maximum
            # call duration.
            end_reason:,
            # When the call ended.
            ended_at:,
            # Errors reported during the call, including the one that ended it.
            error_count:,
            # The language model failed at least once.
            llm_failure:,
            # The assistant gave 3 or more near-identical replies in a row.
            loop_detected:,
            # Longest run of consecutive near-identical assistant replies.
            max_repeated_replies:,
            # Median time from the end of the caller's speech to the start of the assistant's
            # reply; null without such a reply.
            response_latency_p50_ms:,
            # 95th percentile (nearest rank) of the same response latency; null without such a
            # reply.
            response_latency_p95_ms:,
            # User-silence timeouts hit: idle re-prompts plus the idle hangup.
            silence_timeout_count:,
            # When the assistant started.
            started_at:,
            # Speech-to-text failed at least once.
            stt_failure:,
            # From the conversation's latest completed insight whose result has a boolean
            # `task_success` field; null until such an insight exists.
            task_success:,
            # Time from the start request to the first assistant audio sent to the call; null
            # when not measured (the assistant never spoke, or a Realtime WebSocket session).
            time_to_first_speech_ms:,
            # Text-to-speech failed at least once.
            tts_failure:,
            # Caller utterances transcribed to non-empty text.
            user_turn_count:
          )
          end

          sig do
            override.returns(
              {
                assistant_id: String,
                assistant_turn_count: Integer,
                assistant_version_id: T.nilable(String),
                conversation_id: String,
                duration_ms: Integer,
                end_reason:
                  Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol,
                ended_at: Time,
                error_count: Integer,
                llm_failure: T::Boolean,
                loop_detected: T::Boolean,
                max_repeated_replies: Integer,
                response_latency_p50_ms: T.nilable(Integer),
                response_latency_p95_ms: T.nilable(Integer),
                silence_timeout_count: Integer,
                started_at: Time,
                stt_failure: T::Boolean,
                task_success: T.nilable(T::Boolean),
                time_to_first_speech_ms: T.nilable(Integer),
                tts_failure: T::Boolean,
                user_turn_count: Integer
              }
            )
          end
          def to_hash
          end

          # Why the call ended. `timeout` covers both the user idle timeout and the maximum
          # call duration.
          module EndReason
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AI::Conversations::ConversationQuality::EndReason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER_HANGUP =
              T.let(
                :user_hangup,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )
            ASSISTANT_HANGUP =
              T.let(
                :assistant_hangup,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )
            TRANSFER =
              T.let(
                :transfer,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )
            ERROR =
              T.let(
                :error,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )
            TIMEOUT =
              T.let(
                :timeout,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AI::Conversations::ConversationQuality::EndReason::TaggedSymbol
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
end
