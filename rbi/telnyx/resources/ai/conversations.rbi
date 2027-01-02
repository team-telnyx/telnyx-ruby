# typed: strong

module Telnyx
  module Resources
    class AI
      # Manage historical AI assistant conversations
      class Conversations
        # Manage historical AI assistant conversations
        sig { returns(Telnyx::Resources::AI::Conversations::InsightGroups) }
        attr_reader :insight_groups

        # Manage historical AI assistant conversations
        sig { returns(Telnyx::Resources::AI::Conversations::Insights) }
        attr_reader :insights

        # Manage historical AI assistant conversations
        sig { returns(Telnyx::Resources::AI::Conversations::Messages) }
        attr_reader :messages

        # Manage historical AI assistant conversations
        sig do
          returns(Telnyx::Resources::AI::Conversations::ConversationInsights)
        end
        attr_reader :conversation_insights

        # Manage historical AI assistant conversations
        sig { returns(Telnyx::Resources::AI::Conversations::Quality) }
        attr_reader :quality

        # Creates a new AI conversation, the container for messages exchanged with an
        # assistant, and returns the created conversation.
        sig do
          params(
            metadata: T::Hash[Symbol, String],
            name: String,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::Conversation)
        end
        def create(
          # Body param: Metadata associated with the conversation. Set `ai_disabled` to
          # `true` to create the conversation with AI message responses disabled.
          metadata: nil,
          # Body param
          name: nil,
          # Header param: Optional opaque, unquoted key for safely retrying the same logical
          # request. Keys must contain 1 to 255 letters, numbers, hyphens, or underscores.
          # Generate a unique UUID v4 for each operation and reuse it only when retrying
          # that operation with the same request. Invalid headers—including duplicate,
          # empty, malformed, or overlong values—return 400 with error code 10015. A request
          # already in progress with the same key returns 409; reusing the key with a
          # different request returns 422. Only successful responses are replayed, for up to
          # 24 hours. Do not include sensitive data in the key.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # Retrieve a specific AI conversation by its ID.
        sig do
          params(
            conversation_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::ConversationRetrieveResponse)
        end
        def retrieve(
          # The ID of the conversation to retrieve
          conversation_id,
          request_options: {}
        )
        end

        # Update metadata for a specific conversation.
        sig do
          params(
            conversation_id: String,
            metadata: T::Hash[Symbol, String],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::ConversationUpdateResponse)
        end
        def update(
          # The ID of the conversation to update
          conversation_id,
          # Metadata associated with the conversation. Set `ai_disabled` to `true` to stop
          # AI from responding to messages (e.g., when a human agent takes over). Set to
          # `false` to re-enable AI responses.
          metadata: nil,
          request_options: {}
        )
        end

        # Retrieve a list of all AI conversations configured by the user. Supports
        # [PostgREST-style query parameters](https://postgrest.org/en/stable/api.html#horizontal-filtering-rows)
        # for filtering. Examples are included for the standard metadata fields, but you
        # can filter on any field in the metadata JSON object. For example, to filter by a
        # custom field `metadata->custom_field`, use `metadata->custom_field=eq.value`.
        sig do
          params(
            id: String,
            created_at: String,
            last_message_at: String,
            limit: Integer,
            metadata_assistant_id: String,
            metadata_assistant_version_id: String,
            metadata_call_control_id: String,
            metadata_telnyx_agent_target: String,
            metadata_telnyx_conversation_channel: String,
            metadata_telnyx_end_user_target: String,
            name: String,
            or_: String,
            order: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::ConversationListResponse)
        end
        def list(
          # Filter by conversation ID (e.g. id=eq.123)
          id: nil,
          # Filter by creation datetime (e.g., `created_at=gte.2025-01-01`)
          created_at: nil,
          # Filter by last message datetime (e.g., `last_message_at=lte.2025-06-01`)
          last_message_at: nil,
          # Limit the number of returned conversations (e.g., `limit=10`)
          limit: nil,
          # Filter by assistant ID (e.g., `metadata->assistant_id=eq.assistant-123`)
          metadata_assistant_id: nil,
          # Filter by assistant version ID (e.g.,
          # `metadata->assistant_version_id=eq.20250812T114318034399`). The version that
          # handled the conversation is stored in metadata when the conversation starts;
          # conversations created before this field was tracked, or that never resolved a
          # version, have no `assistant_version_id` and do not match this filter.
          metadata_assistant_version_id: nil,
          # Filter by call control ID (e.g., `metadata->call_control_id=eq.v3:123`)
          metadata_call_control_id: nil,
          # Filter by the phone number, SIP URI, or other identifier for the agent (e.g.,
          # `metadata->telnyx_agent_target=eq.+13128675309`)
          metadata_telnyx_agent_target: nil,
          # Filter by conversation channel (e.g.,
          # `metadata->telnyx_conversation_channel=eq.phone_call`)
          metadata_telnyx_conversation_channel: nil,
          # Filter by the phone number, SIP URI, or other identifier for the end user (e.g.,
          # `metadata->telnyx_end_user_target=eq.+13128675309`)
          metadata_telnyx_end_user_target: nil,
          # Filter by conversation Name (e.g. `name=like.Voice%`)
          name: nil,
          # Apply OR conditions using PostgREST syntax (e.g.,
          # `or=(created_at.gte.2025-04-01,last_message_at.gte.2025-04-01)`)
          or_: nil,
          # Order the results by specific fields (e.g., `order=created_at.desc` or
          # `order=last_message_at.asc`)
          order: nil,
          request_options: {}
        )
        end

        # Delete a specific conversation by its ID. Permanently deletes the conversation
        # and its associated data: the conversation's messages, its insight generation
        # results, any conversation memories, and its webhook request logs. Recordings are
        # not deleted — recordings are managed separately through the /v2/recordings
        # endpoints. This action cannot be undone.
        sig do
          params(
            conversation_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def delete(
          # The ID of the conversation to delete
          conversation_id,
          request_options: {}
        )
        end

        # Add a new message to the conversation. Used to insert a new messages to a
        # conversation manually ( without using chat endpoint )
        sig do
          params(
            conversation_id: String,
            role: String,
            content: String,
            ended_at: T.nilable(Time),
            metadata:
              T::Hash[
                Symbol,
                Telnyx::AI::ConversationAddMessageParams::Metadata::Variants
              ],
            name: String,
            sent_at: Time,
            tool_call_id: String,
            tool_calls: T::Array[T::Hash[Symbol, T.anything]],
            tool_choice:
              Telnyx::AI::ConversationAddMessageParams::ToolChoice::Variants,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def add_message(
          # Path param: The ID of the conversation
          conversation_id,
          # Body param
          role:,
          # Body param
          content: nil,
          # Body param: When the message turn ended. On user messages, the time
          # end-of-speech was detected; on assistant messages, the time the response
          # finished. Optional on message create; null while the message has not ended.
          ended_at: nil,
          # Body param
          metadata: nil,
          # Body param
          name: nil,
          # Body param
          sent_at: nil,
          # Body param
          tool_call_id: nil,
          # Body param
          tool_calls: nil,
          # Body param
          tool_choice: nil,
          # Header param: Optional opaque, unquoted key for safely retrying the same logical
          # request. Keys must contain 1 to 255 letters, numbers, hyphens, or underscores.
          # Generate a unique UUID v4 for each operation and reuse it only when retrying
          # that operation with the same request. Invalid headers—including duplicate,
          # empty, malformed, or overlong values—return 400 with error code 10015. A request
          # already in progress with the same key returns 409; reusing the key with a
          # different request returns 422. Only successful responses are replayed, for up to
          # 24 hours. Do not include sensitive data in the key.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # Delete one insight generation request for a conversation. Generation results are
        # stored per conversation and per insight template; deleting a request permanently
        # removes the stored result but does not stop insight generation from running
        # again. To remove every insight result for the conversation, delete the
        # conversation itself. A successful delete returns an empty response.
        sig do
          params(
            insight_id: String,
            conversation_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def delete_delete(
          # Unique identifier of the insight generation request to delete, as returned as
          # `data.id` by the insight generation and insights-list operations. Note that the
          # nested `conversation_insights[].insight_id` field returned in the insights-list
          # response is the insight template ID, not the ID accepted here.
          insight_id,
          # Unique identifier of the conversation.
          conversation_id:,
          request_options: {}
        )
        end

        # Retrieve insights for a specific conversation
        sig do
          params(
            conversation_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Models::AI::ConversationRetrieveConversationsInsightsResponse
          )
        end
        def retrieve_conversations_insights(
          # Unique identifier of the conversation.
          conversation_id,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
