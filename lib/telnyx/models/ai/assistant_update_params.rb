# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Assistants#update
      class AssistantUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute assistant_id
        #
        #   @return [String]
        required :assistant_id, String

        # @!attribute a2a_agents
        #   A2A agents this assistant can delegate to. Tools are not stored here: at the
        #   start of every conversation each agent's card is fetched and one tool is derived
        #   per skill the card advertises, named `a2a_<name>_<skill_id>`. The following
        #   limits are not enforced when the assistant is saved, and anything past them is
        #   dropped when the conversation starts: 64 agents per assistant, 64 skills per
        #   card, 128 derived tools per assistant, and a 6 second budget for all card
        #   fetches combined. An agent whose card cannot be fetched costs the assistant that
        #   capability for the conversation; it does not fail the call. Omit this field to
        #   leave the assistant's agents unchanged; send an empty array to remove them all.
        #
        #   @return [Array<Telnyx::Models::AI::AssistantA2AAgent>, nil]
        optional :a2a_agents, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::AssistantA2AAgent] }

        # @!attribute avatar_settings
        #   Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
        #   an organization-owned custom avatar returned by the Avatars API. Discover the
        #   available stock catalog with GET /v2/ai/avatars and filter[avatar_type]=stock;
        #   follow meta.total_pages to load every page. Set exactly one non-null background
        #   selector: `background_id` for a preset, or `background_color` for a solid color.
        #   Omit the unused selector or set it to null. Both set, neither set, or an invalid
        #   color returns HTTP 400. Saved configurations return only the selected background
        #   field. The selected background is composited behind the avatar across the full
        #   video frame before video encoding; it applies when a new avatar session starts.
        #   Updating the saved configuration does not change an active session.
        #
        #   @return [Telnyx::Models::AI::AvatarSettingsRequest, nil]
        optional :avatar_settings, -> { Telnyx::AI::AvatarSettingsRequest }, nil?: true

        # @!attribute conversation_flow
        #   Conversation flow as supplied by API clients (create / update).
        #
        #   A directed graph of `FlowNodeReq` connected by `FlowEdge`s. Validation enforces
        #   unique node/edge IDs, that `start_node_id` references a real node, and that
        #   every edge's endpoints reference real nodes.
        #
        #   @return [Telnyx::Models::AI::ConversationFlowReq, nil]
        optional :conversation_flow, -> { Telnyx::AI::ConversationFlowReq }

        # @!attribute delegation_settings
        #   Splits the conversation between a frontend model that talks to the caller and a
        #   backend model that does the work. On the GPT-Live route the frontend model
        #   cannot call tools at all — when it needs something done it raises a delegation
        #   and waits. On the chat completion route the frontend keeps a single `delegate`
        #   tool that returns immediately, so the conversation carries on while the backend
        #   works. Either way the backend's answer is spoken as commentary or kept as silent
        #   context, depending on `speak_results`.
        #
        #   @return [Telnyx::Models::AI::DelegationSettings, nil]
        optional :delegation_settings, -> { Telnyx::AI::DelegationSettings }

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute dynamic_variables
        #   Map of dynamic variables and their default values
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :dynamic_variables, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

        # @!attribute dynamic_variables_webhook_timeout_ms
        #   Timeout in milliseconds for the dynamic variables webhook. Must be between 1 and
        #   10000 ms. If the webhook does not respond within this timeout, the call proceeds
        #   with default values. See the
        #   [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
        #
        #   @return [Integer, nil]
        optional :dynamic_variables_webhook_timeout_ms, Integer

        # @!attribute dynamic_variables_webhook_url
        #   If `dynamic_variables_webhook_url` is set, Telnyx sends a POST request to this
        #   URL at the start of the conversation to resolve dynamic variables. **Gotcha:**
        #   the webhook response must wrap variables under a top-level `dynamic_variables`
        #   object, e.g. `{"dynamic_variables": {"customer_name": "Jane"}}`. Returning a
        #   flat object will be ignored and variables will fall back to their defaults. See
        #   the
        #   [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        #   for the full request/response format and timeout behavior.
        #
        #   @return [String, nil]
        optional :dynamic_variables_webhook_url, String

        # @!attribute enabled_features
        #
        #   @return [Array<Symbol, Telnyx::Models::AI::EnabledFeatures>, nil]
        optional :enabled_features, -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::AI::EnabledFeatures] }

        # @!attribute external_llm
        #
        #   @return [Telnyx::Models::AI::ExternalLlmReq, nil]
        optional :external_llm, -> { Telnyx::AI::ExternalLlmReq }

        # @!attribute fallback_config
        #
        #   @return [Telnyx::Models::AI::FallbackConfigReq, nil]
        optional :fallback_config, -> { Telnyx::AI::FallbackConfigReq }

        # @!attribute greeting
        #   Text that the assistant will use to start the conversation. This may be
        #   templated with
        #   [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
        #   Use an empty string to have the assistant wait for the user to speak first. Use
        #   the special value `<assistant-speaks-first-with-model-generated-message>` to
        #   have the assistant generate the greeting based on the system instructions.
        #
        #   @return [String, nil]
        optional :greeting, String

        # @!attribute insight_settings
        #
        #   @return [Telnyx::Models::AI::InsightSettings, nil]
        optional :insight_settings, -> { Telnyx::AI::InsightSettings }

        # @!attribute instructions
        #   System instructions for the assistant. These may be templated with
        #   [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
        #
        #   @return [String, nil]
        optional :instructions, String

        # @!attribute integrations
        #   Connected integrations attached to the assistant. The catalog of available
        #   integrations is at `/ai/integrations`; the user's connected integrations are at
        #   `/ai/integrations/connections`. Each item references a catalog integration by
        #   `integration_id`.
        #
        #   @return [Array<Telnyx::Models::AI::AssistantIntegration>, nil]
        optional :integrations, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::AssistantIntegration] }

        # @!attribute interruption_settings
        #   Settings for interruptions and how the assistant decides the user has finished
        #   speaking. These timings are most relevant when using non turn-taking
        #   transcription models. For turn-taking models like `deepgram/flux`, end-of-turn
        #   behavior is controlled by the transcription end-of-turn settings under
        #   `transcription.settings` (`eot_threshold`, `eot_timeout_ms`,
        #   `eager_eot_threshold`).
        #
        #   @return [Telnyx::Models::AI::InferenceEmbeddingInterruptionSettings, nil]
        optional :interruption_settings, -> { Telnyx::AI::InferenceEmbeddingInterruptionSettings }

        # @!attribute llm_api_key_ref
        #   This is only needed when using third-party inference providers selected by
        #   `model`. The `identifier` for an integration secret
        #   [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
        #   that refers to your LLM provider's API key. For bring-your-own endpoint
        #   authentication, use `external_llm.llm_api_key_ref` instead. Warning: Free plans
        #   are unlikely to work with this integration.
        #
        #   @return [String, nil]
        optional :llm_api_key_ref, String

        # @!attribute mcp_servers
        #   MCP servers attached to the assistant. Create MCP servers with
        #   `/ai/mcp_servers`, then reference them by `id` here.
        #
        #   @return [Array<Telnyx::Models::AI::AssistantMcpServer>, nil]
        optional :mcp_servers, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::AssistantMcpServer] }

        # @!attribute messaging_settings
        #
        #   @return [Telnyx::Models::AI::MessagingSettings, nil]
        optional :messaging_settings, -> { Telnyx::AI::MessagingSettings }

        # @!attribute model
        #   ID of the model to use when `external_llm` is not set. You can use the
        #   [Get models API](https://developers.telnyx.com/api-reference/openai-chat/get-available-models-openai-compatible)
        #   to see available models. If `external_llm` is provided, the assistant uses
        #   `external_llm` instead of this field. If neither `model` nor `external_llm` is
        #   provided, Telnyx applies the default model.
        #
        #   @return [String, nil]
        optional :model, String

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute observability_settings
        #
        #   @return [Telnyx::Models::AI::ObservabilityReq, nil]
        optional :observability_settings, -> { Telnyx::AI::ObservabilityReq }

        # @!attribute post_conversation_settings
        #   Configuration for post-conversation processing. When enabled, the assistant
        #   receives one additional LLM turn after the conversation ends, allowing it to
        #   execute final tool calls such as sending a summary or updating a record via
        #   webhook or function tools. Integration and MCP server tools are not available
        #   post-conversation; call-control tools (e.g. hangup, transfer) are also
        #   unavailable.
        #
        #   @return [Telnyx::Models::AI::PostConversationSettingsReq, nil]
        optional :post_conversation_settings, -> { Telnyx::AI::PostConversationSettingsReq }

        # @!attribute privacy_settings
        #
        #   @return [Telnyx::Models::AI::PrivacySettings, nil]
        optional :privacy_settings, -> { Telnyx::AI::PrivacySettings }

        # @!attribute promote_to_main
        #   Indicates whether the assistant should be promoted to the main version. Defaults
        #   to true.
        #
        #   @return [Boolean, nil]
        optional :promote_to_main, Telnyx::Internal::Type::Boolean

        # @!attribute tags
        #   Tags associated with the assistant. Tags can also be managed with the assistant
        #   tag endpoints.
        #
        #   @return [Array<String>, nil]
        optional :tags, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute telephony_settings
        #
        #   @return [Telnyx::Models::AI::TelephonySettings, nil]
        optional :telephony_settings, -> { Telnyx::AI::TelephonySettings }

        # @!attribute tool_ids
        #   IDs of shared tools to attach to the assistant. New integrations should prefer
        #   `tool_ids` over inline `tools`. On update, a sent `tool_ids` array fully
        #   replaces the assistant's attached shared tools; omit the field to leave them
        #   unchanged. Single-instance tool types are counted across inline `tools` and
        #   `tool_ids` combined, so attaching a shared tool of such a type when an instance
        #   already exists returns HTTP 400 with error code 10015.
        #
        #   @return [Array<String>, nil]
        optional :tool_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute tools
        #   Deprecated for new integrations. Inline tool definitions available to the
        #   assistant. Prefer `tool_ids` to attach shared tools created with the AI Tools
        #   endpoints. On update, a sent `tools` array fully replaces the assistant's inline
        #   tools; omit the field to leave the inline tools unchanged. Each tool type except
        #   `function`, `webhook`, and `client_side_tool` allows at most one instance per
        #   assistant, counted across inline `tools` and shared `tool_ids` combined —
        #   sending a duplicate of such a type returns HTTP 400 with error code 10015.
        #   Responses merge shared tools into `tools` with `shared: true`; when updating,
        #   omit those tools from the `tools` array and manage them through `tool_ids`
        #   instead.
        #
        #   @return [Array<Telnyx::Models::AI::AssistantTool::Function, Telnyx::Models::AI::InferenceEmbeddingWebhookToolParams, Telnyx::Models::AI::AssistantTool::ClientSideTool, Telnyx::Models::AI::RetrievalTool, Telnyx::Models::AI::AssistantTool::Handoff, Telnyx::Models::AI::AssistantTool::Hangup, Telnyx::Models::AI::AssistantTool::Transfer, Telnyx::Models::AI::AssistantTool::Invite, Telnyx::Models::AI::AssistantTool::Refer, Telnyx::Models::AI::AssistantTool::SendDtmf, Telnyx::Models::AI::AssistantTool::SendMessage, Telnyx::Models::AI::AssistantTool::SkipTurn, Telnyx::Models::AI::AssistantTool::Vision, Telnyx::Models::AI::AssistantTool::Pay, Telnyx::Models::AI::AssistantTool::UpdateDynamicVariables>, nil]
        optional :tools, -> { Telnyx::Internal::Type::ArrayOf[union: Telnyx::AI::AssistantTool] }

        # @!attribute transcription
        #
        #   @return [Telnyx::Models::AI::TranscriptionSettings, nil]
        optional :transcription, -> { Telnyx::AI::TranscriptionSettings }

        # @!attribute version_name
        #   Human-readable name for the assistant version.
        #
        #   @return [String, nil]
        optional :version_name, String

        # @!attribute voice_settings
        #
        #   @return [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings, nil]
        optional :voice_settings, -> { Telnyx::AI::InferenceEmbeddingVoiceSettings }

        # @!attribute websocket_settings
        #   Streams conversation and telephony events to a WebSocket server you host, and
        #   accepts messages injected back into the conversation. Telnyx opens the
        #   connection as a client, once per conversation. Delivery is best effort
        #   throughout: while the connection is down events are dropped rather than queued,
        #   and no socket failure is ever allowed to affect the call.
        #
        #   @return [Telnyx::Models::AI::WebsocketSettings, nil]
        optional :websocket_settings, -> { Telnyx::AI::WebsocketSettings }

        # @!attribute widget_settings
        #   Configuration settings for the assistant's web widget.
        #
        #   @return [Telnyx::Models::AI::WidgetSettings, nil]
        optional :widget_settings, -> { Telnyx::AI::WidgetSettings }

        # @!method initialize(assistant_id:, a2a_agents: nil, avatar_settings: nil, conversation_flow: nil, delegation_settings: nil, description: nil, dynamic_variables: nil, dynamic_variables_webhook_timeout_ms: nil, dynamic_variables_webhook_url: nil, enabled_features: nil, external_llm: nil, fallback_config: nil, greeting: nil, insight_settings: nil, instructions: nil, integrations: nil, interruption_settings: nil, llm_api_key_ref: nil, mcp_servers: nil, messaging_settings: nil, model: nil, name: nil, observability_settings: nil, post_conversation_settings: nil, privacy_settings: nil, promote_to_main: nil, tags: nil, telephony_settings: nil, tool_ids: nil, tools: nil, transcription: nil, version_name: nil, voice_settings: nil, websocket_settings: nil, widget_settings: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::AssistantUpdateParams} for more details.
        #
        #   @param assistant_id [String]
        #
        #   @param a2a_agents [Array<Telnyx::Models::AI::AssistantA2AAgent>] A2A agents this assistant can delegate to. Tools are not stored here: at the sta
        #
        #   @param avatar_settings [Telnyx::Models::AI::AvatarSettingsRequest, nil] Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
        #
        #   @param conversation_flow [Telnyx::Models::AI::ConversationFlowReq] Conversation flow as supplied by API clients (create / update).
        #
        #   @param delegation_settings [Telnyx::Models::AI::DelegationSettings] Splits the conversation between a frontend model that talks to the caller and a
        #
        #   @param description [String]
        #
        #   @param dynamic_variables [Hash{Symbol=>Object}] Map of dynamic variables and their default values
        #
        #   @param dynamic_variables_webhook_timeout_ms [Integer] Timeout in milliseconds for the dynamic variables webhook. Must be between 1 and
        #
        #   @param dynamic_variables_webhook_url [String] If `dynamic_variables_webhook_url` is set, Telnyx sends a POST request to this U
        #
        #   @param enabled_features [Array<Symbol, Telnyx::Models::AI::EnabledFeatures>]
        #
        #   @param external_llm [Telnyx::Models::AI::ExternalLlmReq]
        #
        #   @param fallback_config [Telnyx::Models::AI::FallbackConfigReq]
        #
        #   @param greeting [String] Text that the assistant will use to start the conversation. This may be template
        #
        #   @param insight_settings [Telnyx::Models::AI::InsightSettings]
        #
        #   @param instructions [String] System instructions for the assistant. These may be templated with [dynamic vari
        #
        #   @param integrations [Array<Telnyx::Models::AI::AssistantIntegration>] Connected integrations attached to the assistant. The catalog of available integ
        #
        #   @param interruption_settings [Telnyx::Models::AI::InferenceEmbeddingInterruptionSettings] Settings for interruptions and how the assistant decides the user has finished s
        #
        #   @param llm_api_key_ref [String] This is only needed when using third-party inference providers selected by `mode
        #
        #   @param mcp_servers [Array<Telnyx::Models::AI::AssistantMcpServer>] MCP servers attached to the assistant. Create MCP servers with `/ai/mcp_servers`
        #
        #   @param messaging_settings [Telnyx::Models::AI::MessagingSettings]
        #
        #   @param model [String] ID of the model to use when `external_llm` is not set. You can use the [Get mode
        #
        #   @param name [String]
        #
        #   @param observability_settings [Telnyx::Models::AI::ObservabilityReq]
        #
        #   @param post_conversation_settings [Telnyx::Models::AI::PostConversationSettingsReq] Configuration for post-conversation processing. When enabled, the assistant rece
        #
        #   @param privacy_settings [Telnyx::Models::AI::PrivacySettings]
        #
        #   @param promote_to_main [Boolean] Indicates whether the assistant should be promoted to the main version. Defaults
        #
        #   @param tags [Array<String>] Tags associated with the assistant. Tags can also be managed with the assistant
        #
        #   @param telephony_settings [Telnyx::Models::AI::TelephonySettings]
        #
        #   @param tool_ids [Array<String>] IDs of shared tools to attach to the assistant. New integrations should prefer `
        #
        #   @param tools [Array<Telnyx::Models::AI::AssistantTool::Function, Telnyx::Models::AI::InferenceEmbeddingWebhookToolParams, Telnyx::Models::AI::AssistantTool::ClientSideTool, Telnyx::Models::AI::RetrievalTool, Telnyx::Models::AI::AssistantTool::Handoff, Telnyx::Models::AI::AssistantTool::Hangup, Telnyx::Models::AI::AssistantTool::Transfer, Telnyx::Models::AI::AssistantTool::Invite, Telnyx::Models::AI::AssistantTool::Refer, Telnyx::Models::AI::AssistantTool::SendDtmf, Telnyx::Models::AI::AssistantTool::SendMessage, Telnyx::Models::AI::AssistantTool::SkipTurn, Telnyx::Models::AI::AssistantTool::Vision, Telnyx::Models::AI::AssistantTool::Pay, Telnyx::Models::AI::AssistantTool::UpdateDynamicVariables>] Deprecated for new integrations. Inline tool definitions available to the assist
        #
        #   @param transcription [Telnyx::Models::AI::TranscriptionSettings]
        #
        #   @param version_name [String] Human-readable name for the assistant version.
        #
        #   @param voice_settings [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings]
        #
        #   @param websocket_settings [Telnyx::Models::AI::WebsocketSettings] Streams conversation and telephony events to a WebSocket server you host, and ac
        #
        #   @param widget_settings [Telnyx::Models::AI::WidgetSettings] Configuration settings for the assistant's web widget.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
