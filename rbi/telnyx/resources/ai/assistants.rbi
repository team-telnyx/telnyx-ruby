# typed: strong

module Telnyx
  module Resources
    class AI
      # Configure AI assistant specifications
      class Assistants
        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Tests) }
        attr_reader :tests

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::CanaryDeploys) }
        attr_reader :canary_deploys

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::ScheduledEvents) }
        attr_reader :scheduled_events

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Tools) }
        attr_reader :tools

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Versions) }
        attr_reader :versions

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Tags) }
        attr_reader :tags

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Instructions) }
        attr_reader :instructions

        # Configure AI assistant specifications
        sig { returns(Telnyx::Resources::AI::Assistants::Deleted) }
        attr_reader :deleted

        # Creates a new AI assistant from the provided configuration, including its model,
        # instructions, and attached tools, and returns the created assistant.
        sig do
          params(
            instructions: String,
            name: String,
            a2a_agents: T::Array[Telnyx::AI::AssistantA2AAgent::OrHash],
            avatar_settings:
              T.nilable(Telnyx::AI::AvatarSettingsRequest::OrHash),
            conversation_flow: Telnyx::AI::ConversationFlowReq::OrHash,
            delegation_settings: Telnyx::AI::DelegationSettings::OrHash,
            description: String,
            dynamic_variables: T::Hash[Symbol, T.anything],
            dynamic_variables_webhook_timeout_ms: Integer,
            dynamic_variables_webhook_url: String,
            enabled_features: T::Array[Telnyx::AI::EnabledFeatures::OrSymbol],
            external_llm: Telnyx::AI::ExternalLlmReq::OrHash,
            fallback_config: Telnyx::AI::FallbackConfigReq::OrHash,
            greeting: String,
            insight_settings: Telnyx::AI::InsightSettings::OrHash,
            integrations: T::Array[Telnyx::AI::AssistantIntegration::OrHash],
            interruption_settings:
              Telnyx::AI::InferenceEmbeddingInterruptionSettings::OrHash,
            llm_api_key_ref: String,
            mcp_servers: T::Array[Telnyx::AI::AssistantMcpServer::OrHash],
            messaging_settings: Telnyx::AI::MessagingSettings::OrHash,
            model: String,
            observability_settings: Telnyx::AI::ObservabilityReq::OrHash,
            post_conversation_settings:
              Telnyx::AI::PostConversationSettingsReq::OrHash,
            privacy_settings: Telnyx::AI::PrivacySettings::OrHash,
            tags: T::Array[String],
            telephony_settings: Telnyx::AI::TelephonySettings::OrHash,
            tool_ids: T::Array[String],
            tools:
              T::Array[
                T.any(
                  Telnyx::AI::AssistantTool::Function::OrHash,
                  Telnyx::AI::InferenceEmbeddingWebhookToolParams::OrHash,
                  Telnyx::AI::AssistantTool::ClientSideTool::OrHash,
                  Telnyx::AI::RetrievalTool::OrHash,
                  Telnyx::AI::AssistantTool::Handoff::OrHash,
                  Telnyx::AI::AssistantTool::Hangup::OrHash,
                  Telnyx::AI::AssistantTool::Transfer::OrHash,
                  Telnyx::AI::AssistantTool::Invite::OrHash,
                  Telnyx::AI::AssistantTool::Refer::OrHash,
                  Telnyx::AI::AssistantTool::SendDtmf::OrHash,
                  Telnyx::AI::AssistantTool::SendMessage::OrHash,
                  Telnyx::AI::AssistantTool::SkipTurn::OrHash,
                  Telnyx::AI::AssistantTool::Vision::OrHash,
                  Telnyx::AI::AssistantTool::Pay::OrHash,
                  Telnyx::AI::AssistantTool::UpdateDynamicVariables::OrHash
                )
              ],
            transcription: Telnyx::AI::TranscriptionSettings::OrHash,
            voice_settings: Telnyx::AI::InferenceEmbeddingVoiceSettings::OrHash,
            websocket_settings: Telnyx::AI::WebsocketSettings::OrHash,
            widget_settings: Telnyx::AI::WidgetSettings::OrHash,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::InferenceEmbedding)
        end
        def create(
          # Body param: System instructions for the assistant. These may be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          instructions:,
          # Body param
          name:,
          # Body param: A2A agents this assistant can delegate to. Tools are not stored
          # here: at the start of every conversation each agent's card is fetched and one
          # tool is derived per skill the card advertises, named `a2a_<name>_<skill_id>`.
          # The following limits are not enforced when the assistant is saved, and anything
          # past them is dropped when the conversation starts: 64 agents per assistant, 64
          # skills per card, 128 derived tools per assistant, and a 6 second budget for all
          # card fetches combined. An agent whose card cannot be fetched costs the assistant
          # that capability for the conversation; it does not fail the call.
          a2a_agents: nil,
          # Body param: Configuration for the Telnyx open-source avatar provider. Use a
          # stock avatar or an organization-owned custom avatar returned by the Avatars API.
          # Discover the available stock catalog with GET /v2/ai/avatars and
          # filter[avatar_type]=stock; follow meta.total_pages to load every page. Set
          # exactly one non-null background selector: `background_id` for a preset, or
          # `background_color` for a solid color. Omit the unused selector or set it to
          # null. Both set, neither set, or an invalid color returns HTTP 400. Saved
          # configurations return only the selected background field. The selected
          # background is composited behind the avatar across the full video frame before
          # video encoding; it applies when a new avatar session starts. Updating the saved
          # configuration does not change an active session.
          avatar_settings: nil,
          # Body param: Conversation flow as supplied by API clients (create / update).
          #
          # A directed graph of `FlowNodeReq` connected by `FlowEdge`s. Validation enforces
          # unique node/edge IDs, that `start_node_id` references a real node, and that
          # every edge's endpoints reference real nodes.
          conversation_flow: nil,
          # Body param: Splits the conversation between a frontend model that talks to the
          # caller and a backend model that does the work. On the GPT-Live route the
          # frontend model cannot call tools at all — when it needs something done it raises
          # a delegation and waits. On the chat completion route the frontend keeps a single
          # `delegate` tool that returns immediately, so the conversation carries on while
          # the backend works. Either way the backend's answer is spoken as commentary or
          # kept as silent context, depending on `speak_results`.
          delegation_settings: nil,
          # Body param
          description: nil,
          # Body param: Map of dynamic variables and their default values
          dynamic_variables: nil,
          # Body param: Timeout in milliseconds for the dynamic variables webhook. Must be
          # between 1 and 10000 ms. If the webhook does not respond within this timeout, the
          # call proceeds with default values. See the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          dynamic_variables_webhook_timeout_ms: nil,
          # Body param: If `dynamic_variables_webhook_url` is set, Telnyx sends a POST
          # request to this URL at the start of the conversation to resolve dynamic
          # variables. **Gotcha:** the webhook response must wrap variables under a
          # top-level `dynamic_variables` object, e.g.
          # `{"dynamic_variables": {"customer_name": "Jane"}}`. Returning a flat object will
          # be ignored and variables will fall back to their defaults. See the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # for the full request/response format and timeout behavior.
          dynamic_variables_webhook_url: nil,
          # Body param
          enabled_features: nil,
          # Body param
          external_llm: nil,
          # Body param
          fallback_config: nil,
          # Body param: Text that the assistant will use to start the conversation. This may
          # be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          # Use an empty string to have the assistant wait for the user to speak first. Use
          # the special value `<assistant-speaks-first-with-model-generated-message>` to
          # have the assistant generate the greeting based on the system instructions.
          greeting: nil,
          # Body param
          insight_settings: nil,
          # Body param: Connected integrations attached to the assistant. The catalog of
          # available integrations is at `/ai/integrations`; the user's connected
          # integrations are at `/ai/integrations/connections`. Each item references a
          # catalog integration by `integration_id`.
          integrations: nil,
          # Body param: Settings for interruptions and how the assistant decides the user
          # has finished speaking. These timings are most relevant when using non
          # turn-taking transcription models. For turn-taking models like `deepgram/flux`,
          # end-of-turn behavior is controlled by the transcription end-of-turn settings
          # under `transcription.settings` (`eot_threshold`, `eot_timeout_ms`,
          # `eager_eot_threshold`).
          interruption_settings: nil,
          # Body param: This is only needed when using third-party inference providers
          # selected by `model`. The `identifier` for an integration secret
          # [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
          # that refers to your LLM provider's API key. For bring-your-own endpoint
          # authentication, use `external_llm.llm_api_key_ref` instead. Warning: Free plans
          # are unlikely to work with this integration.
          llm_api_key_ref: nil,
          # Body param: MCP servers attached to the assistant. Create MCP servers with
          # `/ai/mcp_servers`, then reference them by `id` here.
          mcp_servers: nil,
          # Body param
          messaging_settings: nil,
          # Body param: ID of the model to use when `external_llm` is not set. You can use
          # the
          # [Get models API](https://developers.telnyx.com/api-reference/openai-chat/get-available-models-openai-compatible)
          # to see available models. If `external_llm` is provided, the assistant uses
          # `external_llm` instead of this field. If neither `model` nor `external_llm` is
          # provided, Telnyx applies the default model.
          model: nil,
          # Body param
          observability_settings: nil,
          # Body param: Configuration for post-conversation processing. When enabled, the
          # assistant receives one additional LLM turn after the conversation ends, allowing
          # it to execute final tool calls such as sending a summary or updating a record
          # via webhook or function tools. Integration and MCP server tools are not
          # available post-conversation; call-control tools (e.g. hangup, transfer) are also
          # unavailable.
          post_conversation_settings: nil,
          # Body param
          privacy_settings: nil,
          # Body param: Tags associated with the assistant. Tags can also be managed with
          # the assistant tag endpoints.
          tags: nil,
          # Body param
          telephony_settings: nil,
          # Body param: IDs of shared tools to attach to the assistant. New integrations
          # should prefer `tool_ids` over inline `tools`. Single-instance tool types are
          # counted across inline `tools` and `tool_ids` combined, so attaching a shared
          # tool of such a type when an instance already exists returns HTTP 400 with error
          # code 10015.
          tool_ids: nil,
          # Body param: Deprecated for new integrations. Inline tool definitions available
          # to the assistant. Prefer `tool_ids` to attach shared tools created with the AI
          # Tools endpoints. Each tool type except `function`, `webhook`, and
          # `client_side_tool` allows at most one instance per assistant, counted across
          # inline `tools` and shared `tool_ids` combined — sending a duplicate of such a
          # type returns HTTP 400 with error code 10015.
          tools: nil,
          # Body param
          transcription: nil,
          # Body param
          voice_settings: nil,
          # Body param: Streams conversation and telephony events to a WebSocket server you
          # host, and accepts messages injected back into the conversation. Telnyx opens the
          # connection as a client, once per conversation. Delivery is best effort
          # throughout: while the connection is down events are dropped rather than queued,
          # and no socket failure is ever allowed to affect the call.
          websocket_settings: nil,
          # Body param: Configuration settings for the assistant's web widget.
          widget_settings: nil,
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

        # Retrieve an AI Assistant configuration by `assistant_id`.
        sig do
          params(
            assistant_id: String,
            call_control_id: String,
            fetch_dynamic_variables_from_webhook: T::Boolean,
            from: String,
            to: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::InferenceEmbedding)
        end
        def retrieve(
          # Unique identifier of the assistant.
          assistant_id,
          # Filter results by call control id.
          call_control_id: nil,
          # Whether to fetch dynamic variables from the configured webhook.
          fetch_dynamic_variables_from_webhook: nil,
          # Start of the filter range.
          from: nil,
          # End of the filter range.
          to: nil,
          request_options: {}
        )
        end

        # Updates the specified AI assistant's attributes and returns the updated
        # assistant. The request can also control how the change is promoted across
        # assistant versions. Every update saves a new version, and an assistant keeps at
        # most 10 versions: once it has more, the oldest versions are permanently deleted,
        # except the main version and any version referenced by a traffic distribution
        # rule.
        sig do
          params(
            assistant_id: String,
            a2a_agents: T::Array[Telnyx::AI::AssistantA2AAgent::OrHash],
            avatar_settings:
              T.nilable(Telnyx::AI::AvatarSettingsRequest::OrHash),
            conversation_flow: Telnyx::AI::ConversationFlowReq::OrHash,
            delegation_settings: Telnyx::AI::DelegationSettings::OrHash,
            description: String,
            dynamic_variables: T::Hash[Symbol, T.anything],
            dynamic_variables_webhook_timeout_ms: Integer,
            dynamic_variables_webhook_url: String,
            enabled_features: T::Array[Telnyx::AI::EnabledFeatures::OrSymbol],
            external_llm: Telnyx::AI::ExternalLlmReq::OrHash,
            fallback_config: Telnyx::AI::FallbackConfigReq::OrHash,
            greeting: String,
            insight_settings: Telnyx::AI::InsightSettings::OrHash,
            instructions: String,
            integrations: T::Array[Telnyx::AI::AssistantIntegration::OrHash],
            interruption_settings:
              Telnyx::AI::InferenceEmbeddingInterruptionSettings::OrHash,
            llm_api_key_ref: String,
            mcp_servers: T::Array[Telnyx::AI::AssistantMcpServer::OrHash],
            messaging_settings: Telnyx::AI::MessagingSettings::OrHash,
            model: String,
            name: String,
            observability_settings: Telnyx::AI::ObservabilityReq::OrHash,
            post_conversation_settings:
              Telnyx::AI::PostConversationSettingsReq::OrHash,
            privacy_settings: Telnyx::AI::PrivacySettings::OrHash,
            promote_to_main: T::Boolean,
            tags: T::Array[String],
            telephony_settings: Telnyx::AI::TelephonySettings::OrHash,
            tool_ids: T::Array[String],
            tools:
              T::Array[
                T.any(
                  Telnyx::AI::AssistantTool::Function::OrHash,
                  Telnyx::AI::InferenceEmbeddingWebhookToolParams::OrHash,
                  Telnyx::AI::AssistantTool::ClientSideTool::OrHash,
                  Telnyx::AI::RetrievalTool::OrHash,
                  Telnyx::AI::AssistantTool::Handoff::OrHash,
                  Telnyx::AI::AssistantTool::Hangup::OrHash,
                  Telnyx::AI::AssistantTool::Transfer::OrHash,
                  Telnyx::AI::AssistantTool::Invite::OrHash,
                  Telnyx::AI::AssistantTool::Refer::OrHash,
                  Telnyx::AI::AssistantTool::SendDtmf::OrHash,
                  Telnyx::AI::AssistantTool::SendMessage::OrHash,
                  Telnyx::AI::AssistantTool::SkipTurn::OrHash,
                  Telnyx::AI::AssistantTool::Vision::OrHash,
                  Telnyx::AI::AssistantTool::Pay::OrHash,
                  Telnyx::AI::AssistantTool::UpdateDynamicVariables::OrHash
                )
              ],
            transcription: Telnyx::AI::TranscriptionSettings::OrHash,
            version_name: String,
            voice_settings: Telnyx::AI::InferenceEmbeddingVoiceSettings::OrHash,
            websocket_settings: Telnyx::AI::WebsocketSettings::OrHash,
            widget_settings: Telnyx::AI::WidgetSettings::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::InferenceEmbedding)
        end
        def update(
          # Unique identifier of the assistant.
          assistant_id,
          # A2A agents this assistant can delegate to. Tools are not stored here: at the
          # start of every conversation each agent's card is fetched and one tool is derived
          # per skill the card advertises, named `a2a_<name>_<skill_id>`. The following
          # limits are not enforced when the assistant is saved, and anything past them is
          # dropped when the conversation starts: 64 agents per assistant, 64 skills per
          # card, 128 derived tools per assistant, and a 6 second budget for all card
          # fetches combined. An agent whose card cannot be fetched costs the assistant that
          # capability for the conversation; it does not fail the call. Omit this field to
          # leave the assistant's agents unchanged; send an empty array to remove them all.
          a2a_agents: nil,
          # Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
          # an organization-owned custom avatar returned by the Avatars API. Discover the
          # available stock catalog with GET /v2/ai/avatars and filter[avatar_type]=stock;
          # follow meta.total_pages to load every page. Set exactly one non-null background
          # selector: `background_id` for a preset, or `background_color` for a solid color.
          # Omit the unused selector or set it to null. Both set, neither set, or an invalid
          # color returns HTTP 400. Saved configurations return only the selected background
          # field. The selected background is composited behind the avatar across the full
          # video frame before video encoding; it applies when a new avatar session starts.
          # Updating the saved configuration does not change an active session.
          avatar_settings: nil,
          # Conversation flow as supplied by API clients (create / update).
          #
          # A directed graph of `FlowNodeReq` connected by `FlowEdge`s. Validation enforces
          # unique node/edge IDs, that `start_node_id` references a real node, and that
          # every edge's endpoints reference real nodes.
          conversation_flow: nil,
          # Splits the conversation between a frontend model that talks to the caller and a
          # backend model that does the work. On the GPT-Live route the frontend model
          # cannot call tools at all — when it needs something done it raises a delegation
          # and waits. On the chat completion route the frontend keeps a single `delegate`
          # tool that returns immediately, so the conversation carries on while the backend
          # works. Either way the backend's answer is spoken as commentary or kept as silent
          # context, depending on `speak_results`.
          delegation_settings: nil,
          description: nil,
          # Map of dynamic variables and their default values
          dynamic_variables: nil,
          # Timeout in milliseconds for the dynamic variables webhook. Must be between 1 and
          # 10000 ms. If the webhook does not respond within this timeout, the call proceeds
          # with default values. See the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          dynamic_variables_webhook_timeout_ms: nil,
          # If `dynamic_variables_webhook_url` is set, Telnyx sends a POST request to this
          # URL at the start of the conversation to resolve dynamic variables. **Gotcha:**
          # the webhook response must wrap variables under a top-level `dynamic_variables`
          # object, e.g. `{"dynamic_variables": {"customer_name": "Jane"}}`. Returning a
          # flat object will be ignored and variables will fall back to their defaults. See
          # the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # for the full request/response format and timeout behavior.
          dynamic_variables_webhook_url: nil,
          enabled_features: nil,
          external_llm: nil,
          fallback_config: nil,
          # Text that the assistant will use to start the conversation. This may be
          # templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          # Use an empty string to have the assistant wait for the user to speak first. Use
          # the special value `<assistant-speaks-first-with-model-generated-message>` to
          # have the assistant generate the greeting based on the system instructions.
          greeting: nil,
          insight_settings: nil,
          # System instructions for the assistant. These may be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          instructions: nil,
          # Connected integrations attached to the assistant. The catalog of available
          # integrations is at `/ai/integrations`; the user's connected integrations are at
          # `/ai/integrations/connections`. Each item references a catalog integration by
          # `integration_id`.
          integrations: nil,
          # Settings for interruptions and how the assistant decides the user has finished
          # speaking. These timings are most relevant when using non turn-taking
          # transcription models. For turn-taking models like `deepgram/flux`, end-of-turn
          # behavior is controlled by the transcription end-of-turn settings under
          # `transcription.settings` (`eot_threshold`, `eot_timeout_ms`,
          # `eager_eot_threshold`).
          interruption_settings: nil,
          # This is only needed when using third-party inference providers selected by
          # `model`. The `identifier` for an integration secret
          # [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
          # that refers to your LLM provider's API key. For bring-your-own endpoint
          # authentication, use `external_llm.llm_api_key_ref` instead. Warning: Free plans
          # are unlikely to work with this integration.
          llm_api_key_ref: nil,
          # MCP servers attached to the assistant. Create MCP servers with
          # `/ai/mcp_servers`, then reference them by `id` here.
          mcp_servers: nil,
          messaging_settings: nil,
          # ID of the model to use when `external_llm` is not set. You can use the
          # [Get models API](https://developers.telnyx.com/api-reference/openai-chat/get-available-models-openai-compatible)
          # to see available models. If `external_llm` is provided, the assistant uses
          # `external_llm` instead of this field. If neither `model` nor `external_llm` is
          # provided, Telnyx applies the default model.
          model: nil,
          name: nil,
          observability_settings: nil,
          # Configuration for post-conversation processing. When enabled, the assistant
          # receives one additional LLM turn after the conversation ends, allowing it to
          # execute final tool calls such as sending a summary or updating a record via
          # webhook or function tools. Integration and MCP server tools are not available
          # post-conversation; call-control tools (e.g. hangup, transfer) are also
          # unavailable.
          post_conversation_settings: nil,
          privacy_settings: nil,
          # Indicates whether the assistant should be promoted to the main version. Defaults
          # to true.
          promote_to_main: nil,
          # Tags associated with the assistant. Tags can also be managed with the assistant
          # tag endpoints.
          tags: nil,
          telephony_settings: nil,
          # IDs of shared tools to attach to the assistant. New integrations should prefer
          # `tool_ids` over inline `tools`. On update, a sent `tool_ids` array fully
          # replaces the assistant's attached shared tools; omit the field to leave them
          # unchanged. Single-instance tool types are counted across inline `tools` and
          # `tool_ids` combined, so attaching a shared tool of such a type when an instance
          # already exists returns HTTP 400 with error code 10015.
          tool_ids: nil,
          # Deprecated for new integrations. Inline tool definitions available to the
          # assistant. Prefer `tool_ids` to attach shared tools created with the AI Tools
          # endpoints. On update, a sent `tools` array fully replaces the assistant's inline
          # tools; omit the field to leave the inline tools unchanged. Each tool type except
          # `function`, `webhook`, and `client_side_tool` allows at most one instance per
          # assistant, counted across inline `tools` and shared `tool_ids` combined —
          # sending a duplicate of such a type returns HTTP 400 with error code 10015.
          # Responses merge shared tools into `tools` with `shared: true`; when updating,
          # omit those tools from the `tools` array and manage them through `tool_ids`
          # instead.
          tools: nil,
          transcription: nil,
          # Human-readable name for the assistant version.
          version_name: nil,
          voice_settings: nil,
          # Streams conversation and telephony events to a WebSocket server you host, and
          # accepts messages injected back into the conversation. Telnyx opens the
          # connection as a client, once per conversation. Delivery is best effort
          # throughout: while the connection is down events are dropped rather than queued,
          # and no socket failure is ever allowed to affect the call.
          websocket_settings: nil,
          # Configuration settings for the assistant's web widget.
          widget_settings: nil,
          request_options: {}
        )
        end

        # Retrieve a list of all AI Assistants configured by the user.
        sig do
          params(request_options: Telnyx::RequestOptions::OrHash).returns(
            Telnyx::AI::AssistantsList
          )
        end
        def list(request_options: {})
        end

        # Delete an AI Assistant by `assistant_id`.
        #
        # By default this performs a soft delete: the assistant moves to the Recently
        # Deleted list and stays restorable for 30 days, after which it is permanently
        # deleted automatically. The assistant's versions and TeXML application are
        # preserved during the retention window.
        #
        # Pass `hard_delete=true` to skip the retention window and permanently delete the
        # assistant immediately. A hard delete erases the assistant and all of its
        # versions, and deletes its TeXML application unless phone numbers are still
        # assigned to it. It does not delete conversations, recordings, shared tools the
        # assistant referenced, or knowledge-base embeddings.
        #
        # Deletion fails with `400` if other assistants reference this one through a
        # handoff tool or a conversation-flow edge — remove those references first.
        sig do
          params(
            assistant_id: String,
            hard_delete: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::AssistantDeleteResponse)
        end
        def delete(
          # Unique identifier of the assistant.
          assistant_id,
          # Permanently delete the assistant immediately instead of soft-deleting it to the
          # Recently Deleted list, where it stays restorable for 30 days.
          hard_delete: nil,
          request_options: {}
        )
        end

        # This endpoint allows a client to send a chat message to a specific AI Assistant.
        # The assistant processes the message and returns a relevant reply based on the
        # current conversation context. Refer to the Conversation API to
        # [create a conversation](https://developers.telnyx.com/api-reference/conversations/create-a-conversation),
        # [filter existing conversations](https://developers.telnyx.com/api-reference/conversations/list-conversations),
        # [fetch messages for a conversation](https://developers.telnyx.com/api-reference/conversations/get-conversation-messages),
        # and
        # [manually add messages to a conversation](https://developers.telnyx.com/api-reference/conversations/create-message).
        sig do
          params(
            assistant_id: String,
            content: String,
            conversation_id: String,
            name: String,
            stream: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::AssistantChatResponse)
        end
        def chat(
          # Unique identifier of the assistant.
          assistant_id,
          # The message content sent by the client to the assistant
          content:,
          # A unique identifier for the conversation thread, used to maintain context
          conversation_id:,
          # The optional display name of the user sending the message
          name: nil,
          # When true, the response is streamed as Server-Sent Events (`text/event-stream`):
          # `delta` events carry content fragments as they are generated, a final `done`
          # event carries the full content plus `whatsapp_template`, and a terminal `error`
          # event reports failures that happen after streaming started. When false
          # (default), the response is a single JSON object.
          stream: nil,
          request_options: {}
        )
        end

        # Clone an existing assistant, excluding telephony and messaging settings.
        sig do
          params(
            assistant_id: String,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::InferenceEmbedding)
        end
        def clone_(
          # Unique identifier of the assistant.
          assistant_id,
          # Optional opaque, unquoted key for safely retrying the same logical request. Keys
          # must contain 1 to 255 letters, numbers, hyphens, or underscores. Generate a
          # unique UUID v4 for each operation and reuse it only when retrying that operation
          # with the same request. Invalid headers—including duplicate, empty, malformed, or
          # overlong values—return 400 with error code 10015. A request already in progress
          # with the same key returns 409; reusing the key with a different request
          # returns 422. Only successful responses are replayed, for up to 24 hours. Do not
          # include sensitive data in the key.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # Get an assistant texml by `assistant_id`.
        sig do
          params(
            assistant_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(String)
        end
        def get_texml(
          # Unique identifier of the assistant.
          assistant_id,
          request_options: {}
        )
        end

        # Import assistants from external providers. Any assistant that has already been
        # imported will be overwritten with its latest version from the importing
        # provider.
        sig do
          params(
            api_key_ref: String,
            provider: Telnyx::AI::AssistantImportsParams::Provider::OrSymbol,
            import_ids: T::Array[String],
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::AssistantsList)
        end
        def imports(
          # Body param: Integration secret pointer that refers to the API key for the
          # external provider. This should be an identifier for an integration secret
          # created via /v2/integration_secrets.
          api_key_ref:,
          # Body param: The external provider to import assistants from.
          provider:,
          # Body param: Optional list of assistant IDs to import from the external provider.
          # If not provided, all assistants will be imported.
          import_ids: nil,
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

        # Restore a soft-deleted assistant from the Recently Deleted list.
        #
        # The assistant becomes fully active again with its versions and TeXML application
        # as they were at deletion time. Restoring does not re-enable numbers or
        # connections that were released separately after the deletion.
        sig do
          params(
            assistant_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::InferenceEmbedding)
        end
        def restore(
          # Unique identifier of the assistant.
          assistant_id,
          request_options: {}
        )
        end

        # Send an SMS message for an assistant. This endpoint:
        #
        # 1. Validates the assistant exists and has messaging profile configured
        # 2. If should_create_conversation is true, creates a new conversation with
        #    metadata
        # 3. Sends the SMS message (If `text` is set, this will be sent. Otherwise, if
        #    this is the first message in the conversation and the assistant has a
        #    `greeting` configured, this will be sent. Otherwise the assistant will
        #    generate the text to send.)
        # 4. Updates conversation metadata if provided
        # 5. Returns the conversation ID
        sig do
          params(
            assistant_id: String,
            from: String,
            to: String,
            conversation_metadata:
              T::Hash[
                Symbol,
                Telnyx::AI::AssistantSendSMSParams::ConversationMetadata::Variants
              ],
            should_create_conversation: T::Boolean,
            text: String,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::AssistantSendSMSResponse)
        end
        def send_sms(
          # Path param: Unique identifier of the assistant.
          assistant_id,
          # Body param
          from:,
          # Body param
          to:,
          # Body param
          conversation_metadata: nil,
          # Body param
          should_create_conversation: nil,
          # Body param
          text: nil,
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

        # Start a WhatsApp conversation with a customer from the business side. This
        # endpoint:
        #
        # 1. Validates that `from` is a WhatsApp number on your account whose messaging
        #    profile has this assistant configured
        # 2. Creates a new `whatsapp_chat` conversation with the provided metadata
        # 3. Asks the assistant to pick one of its approved WhatsApp templates and fill
        #    its variables from `content`
        # 4. Sends the template from `from` to `to`
        # 5. Returns the conversation ID and the message ID
        #
        # When the customer replies, the reply is routed to the same conversation and the
        # assistant answers within the 24-hour customer service window. The assistant
        # needs a `whatsapp_template` tool with at least one approved template, data
        # retention enabled and PII redaction disabled.
        sig do
          params(
            assistant_id: String,
            content: String,
            from: String,
            to: String,
            conversation_metadata:
              T::Hash[
                Symbol,
                Telnyx::AI::AssistantWhatsappParams::ConversationMetadata::Variants
              ],
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::AssistantWhatsappResponse)
        end
        def whatsapp(
          # Path param: Unique identifier of the assistant. Must be the assistant configured
          # on the messaging profile of the `from` number.
          assistant_id,
          # Body param: Instruction for the assistant, including the values for the template
          # variables, e.g. `Send the login verification code 482913 to the customer.`
          content:,
          # Body param: WhatsApp number on your account to send from, in E.164 format. Its
          # messaging profile must have this assistant configured.
          from:,
          # Body param: Customer to message, as an E.164 phone number or a WhatsApp
          # business-scoped user ID (BSUID).
          to:,
          # Body param: Metadata stored on the conversation. Keys starting with `telnyx_`
          # and the `assistant_id` key are reserved.
          conversation_metadata: nil,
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

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
