# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AI::Conversations::QualityTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.ai.conversations.quality.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AI::Conversations::ConversationQuality
    end

    assert_pattern do
      row => {
        assistant_id: String,
        assistant_turn_count: Integer,
        assistant_version_id: String | nil,
        conversation_id: String,
        duration_ms: Integer,
        end_reason: Telnyx::AI::Conversations::ConversationQuality::EndReason,
        ended_at: Time,
        error_count: Integer,
        llm_failure: Telnyx::Internal::Type::Boolean,
        loop_detected: Telnyx::Internal::Type::Boolean,
        max_repeated_replies: Integer,
        response_latency_p50_ms: Integer | nil,
        response_latency_p95_ms: Integer | nil,
        silence_timeout_count: Integer,
        started_at: Time,
        stt_failure: Telnyx::Internal::Type::Boolean,
        task_success: Telnyx::Internal::Type::Boolean | nil,
        time_to_first_speech_ms: Integer | nil,
        tts_failure: Telnyx::Internal::Type::Boolean,
        user_turn_count: Integer
      }
    end
  end

  def test_get
    skip("Mock server tests are disabled")

    response = @telnyx.ai.conversations.quality.get("1d3c7b9a-5e2f-4a61-8b0d-7c9e2f4a6b13")

    assert_pattern do
      response => Telnyx::Models::AI::Conversations::QualityGetResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Conversations::ConversationQuality
      }
    end
  end
end
