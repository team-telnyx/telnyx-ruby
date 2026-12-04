# typed: strong

module Telnyx
  module Models
    module AI
      UpdateAssistant = Assistants::UpdateAssistant

      module Assistants
        class UpdateAssistant < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Assistants::UpdateAssistant,
                Telnyx::Internal::AnyHash
              )
            end

          # A2A agents this assistant can delegate to. Tools are not stored here: at the
          # start of every conversation each agent's card is fetched and one tool is derived
          # per skill the card advertises, named `a2a_<name>_<skill_id>`. The following
          # limits are not enforced when the assistant is saved, and anything past them is
          # dropped when the conversation starts: 64 agents per assistant, 64 skills per
          # card, 128 derived tools per assistant, and a 6 second budget for all card
          # fetches combined. An agent whose card cannot be fetched costs the assistant that
          # capability for the conversation; it does not fail the call. Omit this field to
          # leave the assistant's agents unchanged; send an empty array to remove them all.
          sig { returns(T.nilable(T::Array[Telnyx::AI::AssistantA2AAgent])) }
          attr_reader :a2a_agents

          sig do
            params(
              a2a_agents: T::Array[Telnyx::AI::AssistantA2AAgent::OrHash]
            ).void
          end
          attr_writer :a2a_agents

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
          sig { returns(T.nilable(Telnyx::AI::AvatarSettingsRequest)) }
          attr_reader :avatar_settings

          sig do
            params(
              avatar_settings:
                T.nilable(Telnyx::AI::AvatarSettingsRequest::OrHash)
            ).void
          end
          attr_writer :avatar_settings

          # Conversation flow as supplied by API clients (create / update).
          #
          # A directed graph of `FlowNodeReq` connected by `FlowEdge`s. Validation enforces
          # unique node/edge IDs, that `start_node_id` references a real node, and that
          # every edge's endpoints reference real nodes.
          sig { returns(T.nilable(Telnyx::AI::ConversationFlowReq)) }
          attr_reader :conversation_flow

          sig do
            params(
              conversation_flow: Telnyx::AI::ConversationFlowReq::OrHash
            ).void
          end
          attr_writer :conversation_flow

          # Splits the conversation between a frontend model that talks to the caller and a
          # backend model that does the work. On the GPT-Live route the frontend model
          # cannot call tools at all — when it needs something done it raises a delegation
          # and waits. On the chat completion route the frontend keeps a single `delegate`
          # tool that returns immediately, so the conversation carries on while the backend
          # works. Either way the backend's answer is spoken as commentary or kept as silent
          # context, depending on `speak_results`.
          sig { returns(T.nilable(Telnyx::AI::DelegationSettings)) }
          attr_reader :delegation_settings

          sig do
            params(
              delegation_settings: Telnyx::AI::DelegationSettings::OrHash
            ).void
          end
          attr_writer :delegation_settings

          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          # Map of dynamic variables and their default values
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :dynamic_variables

          sig { params(dynamic_variables: T::Hash[Symbol, T.anything]).void }
          attr_writer :dynamic_variables

          # Timeout in milliseconds for the dynamic variables webhook. Must be between 1 and
          # 10000 ms. If the webhook does not respond within this timeout, the call proceeds
          # with default values. See the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          sig { returns(T.nilable(Integer)) }
          attr_reader :dynamic_variables_webhook_timeout_ms

          sig { params(dynamic_variables_webhook_timeout_ms: Integer).void }
          attr_writer :dynamic_variables_webhook_timeout_ms

          # If `dynamic_variables_webhook_url` is set, Telnyx sends a POST request to this
          # URL at the start of the conversation to resolve dynamic variables. **Gotcha:**
          # the webhook response must wrap variables under a top-level `dynamic_variables`
          # object, e.g. `{"dynamic_variables": {"customer_name": "Jane"}}`. Returning a
          # flat object will be ignored and variables will fall back to their defaults. See
          # the
          # [dynamic variables guide](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          # for the full request/response format and timeout behavior.
          sig { returns(T.nilable(String)) }
          attr_reader :dynamic_variables_webhook_url

          sig { params(dynamic_variables_webhook_url: String).void }
          attr_writer :dynamic_variables_webhook_url

          sig do
            returns(T.nilable(T::Array[Telnyx::AI::EnabledFeatures::OrSymbol]))
          end
          attr_reader :enabled_features

          sig do
            params(
              enabled_features: T::Array[Telnyx::AI::EnabledFeatures::OrSymbol]
            ).void
          end
          attr_writer :enabled_features

          sig { returns(T.nilable(Telnyx::AI::ExternalLlmReq)) }
          attr_reader :external_llm

          sig { params(external_llm: Telnyx::AI::ExternalLlmReq::OrHash).void }
          attr_writer :external_llm

          sig { returns(T.nilable(Telnyx::AI::FallbackConfigReq)) }
          attr_reader :fallback_config

          sig do
            params(fallback_config: Telnyx::AI::FallbackConfigReq::OrHash).void
          end
          attr_writer :fallback_config

          # Text that the assistant will use to start the conversation. This may be
          # templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables).
          # Use an empty string to have the assistant wait for the user to speak first. Use
          # the special value `<assistant-speaks-first-with-model-generated-message>` to
          # have the assistant generate the greeting based on the system instructions.
          sig { returns(T.nilable(String)) }
          attr_reader :greeting

          sig { params(greeting: String).void }
          attr_writer :greeting

          sig { returns(T.nilable(Telnyx::AI::InsightSettings)) }
          attr_reader :insight_settings

          sig do
            params(insight_settings: Telnyx::AI::InsightSettings::OrHash).void
          end
          attr_writer :insight_settings

          # System instructions for the assistant. These may be templated with
          # [dynamic variables](https://developers.telnyx.com/docs/inference/ai-assistants/dynamic-variables)
          sig { returns(T.nilable(String)) }
          attr_reader :instructions

          sig { params(instructions: String).void }
          attr_writer :instructions

          # Connected integrations attached to the assistant. The catalog of available
          # integrations is at `/ai/integrations`; the user's connected integrations are at
          # `/ai/integrations/connections`. Each item references a catalog integration by
          # `integration_id`.
          sig { returns(T.nilable(T::Array[Telnyx::AI::AssistantIntegration])) }
          attr_reader :integrations

          sig do
            params(
              integrations: T::Array[Telnyx::AI::AssistantIntegration::OrHash]
            ).void
          end
          attr_writer :integrations

          # Settings for interruptions and how the assistant decides the user has finished
          # speaking. These timings are most relevant when using non turn-taking
          # transcription models. For turn-taking models like `deepgram/flux`, end-of-turn
          # behavior is controlled by the transcription end-of-turn settings under
          # `transcription.settings` (`eot_threshold`, `eot_timeout_ms`,
          # `eager_eot_threshold`).
          sig do
            returns(
              T.nilable(Telnyx::AI::InferenceEmbeddingInterruptionSettings)
            )
          end
          attr_reader :interruption_settings

          sig do
            params(
              interruption_settings:
                Telnyx::AI::InferenceEmbeddingInterruptionSettings::OrHash
            ).void
          end
          attr_writer :interruption_settings

          # This is only needed when using third-party inference providers selected by
          # `model`. The `identifier` for an integration secret
          # [/v2/integration_secrets](https://developers.telnyx.com/api-reference/integration-secrets/create-a-secret)
          # that refers to your LLM provider's API key. For bring-your-own endpoint
          # authentication, use `external_llm.llm_api_key_ref` instead. Warning: Free plans
          # are unlikely to work with this integration.
          sig { returns(T.nilable(String)) }
          attr_reader :llm_api_key_ref

          sig { params(llm_api_key_ref: String).void }
          attr_writer :llm_api_key_ref

          # MCP servers attached to the assistant. Create MCP servers with
          # `/ai/mcp_servers`, then reference them by `id` here.
          sig { returns(T.nilable(T::Array[Telnyx::AI::AssistantMcpServer])) }
          attr_reader :mcp_servers

          sig do
            params(
              mcp_servers: T::Array[Telnyx::AI::AssistantMcpServer::OrHash]
            ).void
          end
          attr_writer :mcp_servers

          sig { returns(T.nilable(Telnyx::AI::MessagingSettings)) }
          attr_reader :messaging_settings

          sig do
            params(
              messaging_settings: Telnyx::AI::MessagingSettings::OrHash
            ).void
          end
          attr_writer :messaging_settings

          # ID of the model to use when `external_llm` is not set. You can use the
          # [Get models API](https://developers.telnyx.com/api-reference/openai-chat/get-available-models-openai-compatible)
          # to see available models. If `external_llm` is provided, the assistant uses
          # `external_llm` instead of this field. If neither `model` nor `external_llm` is
          # provided, Telnyx applies the default model.
          sig { returns(T.nilable(String)) }
          attr_reader :model

          sig { params(model: String).void }
          attr_writer :model

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig { returns(T.nilable(Telnyx::AI::ObservabilityReq)) }
          attr_reader :observability_settings

          sig do
            params(
              observability_settings: Telnyx::AI::ObservabilityReq::OrHash
            ).void
          end
          attr_writer :observability_settings

          # Configuration for post-conversation processing. When enabled, the assistant
          # receives one additional LLM turn after the conversation ends, allowing it to
          # execute final tool calls such as sending a summary or updating a record via
          # webhook or function tools. Integration and MCP server tools are not available
          # post-conversation; call-control tools (e.g. hangup, transfer) are also
          # unavailable.
          sig { returns(T.nilable(Telnyx::AI::PostConversationSettingsReq)) }
          attr_reader :post_conversation_settings

          sig do
            params(
              post_conversation_settings:
                Telnyx::AI::PostConversationSettingsReq::OrHash
            ).void
          end
          attr_writer :post_conversation_settings

          sig { returns(T.nilable(Telnyx::AI::PrivacySettings)) }
          attr_reader :privacy_settings

          sig do
            params(privacy_settings: Telnyx::AI::PrivacySettings::OrHash).void
          end
          attr_writer :privacy_settings

          # Tags associated with the assistant. Tags can also be managed with the assistant
          # tag endpoints.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tags

          sig { params(tags: T::Array[String]).void }
          attr_writer :tags

          sig { returns(T.nilable(Telnyx::AI::TelephonySettings)) }
          attr_reader :telephony_settings

          sig do
            params(
              telephony_settings: Telnyx::AI::TelephonySettings::OrHash
            ).void
          end
          attr_writer :telephony_settings

          # IDs of shared tools to attach to the assistant. New integrations should prefer
          # `tool_ids` over inline `tools`. On update, a sent `tool_ids` array fully
          # replaces the assistant's attached shared tools; omit the field to leave them
          # unchanged. Single-instance tool types are counted across inline `tools` and
          # `tool_ids` combined, so attaching a shared tool of such a type when an instance
          # already exists returns HTTP 400 with error code 10015.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :tool_ids

          sig { params(tool_ids: T::Array[String]).void }
          attr_writer :tool_ids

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
          sig do
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    Telnyx::AI::AssistantTool::Function,
                    Telnyx::AI::InferenceEmbeddingWebhookToolParams,
                    Telnyx::AI::AssistantTool::ClientSideTool,
                    Telnyx::AI::RetrievalTool,
                    Telnyx::AI::AssistantTool::Handoff,
                    Telnyx::AI::AssistantTool::Hangup,
                    Telnyx::AI::AssistantTool::Transfer,
                    Telnyx::AI::AssistantTool::Invite,
                    Telnyx::AI::AssistantTool::Refer,
                    Telnyx::AI::AssistantTool::SendDtmf,
                    Telnyx::AI::AssistantTool::SendMessage,
                    Telnyx::AI::AssistantTool::SkipTurn,
                    Telnyx::AI::AssistantTool::Vision,
                    Telnyx::AI::AssistantTool::Pay,
                    Telnyx::AI::AssistantTool::UpdateDynamicVariables
                  )
                ]
              )
            )
          end
          attr_reader :tools

          sig do
            params(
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
                ]
            ).void
          end
          attr_writer :tools

          sig { returns(T.nilable(Telnyx::AI::TranscriptionSettings)) }
          attr_reader :transcription

          sig do
            params(
              transcription: Telnyx::AI::TranscriptionSettings::OrHash
            ).void
          end
          attr_writer :transcription

          # Human-readable name for the assistant version.
          sig { returns(T.nilable(String)) }
          attr_reader :version_name

          sig { params(version_name: String).void }
          attr_writer :version_name

          sig do
            returns(T.nilable(Telnyx::AI::InferenceEmbeddingVoiceSettings))
          end
          attr_reader :voice_settings

          sig do
            params(
              voice_settings:
                Telnyx::AI::InferenceEmbeddingVoiceSettings::OrHash
            ).void
          end
          attr_writer :voice_settings

          # Streams conversation and telephony events to a WebSocket server you host, and
          # accepts messages injected back into the conversation. Telnyx opens the
          # connection as a client, once per conversation. Delivery is best effort
          # throughout: while the connection is down events are dropped rather than queued,
          # and no socket failure is ever allowed to affect the call.
          sig { returns(T.nilable(Telnyx::AI::WebsocketSettings)) }
          attr_reader :websocket_settings

          sig do
            params(
              websocket_settings: Telnyx::AI::WebsocketSettings::OrHash
            ).void
          end
          attr_writer :websocket_settings

          # Configuration settings for the assistant's web widget.
          sig { returns(T.nilable(Telnyx::AI::WidgetSettings)) }
          attr_reader :widget_settings

          sig do
            params(widget_settings: Telnyx::AI::WidgetSettings::OrHash).void
          end
          attr_writer :widget_settings

          sig do
            params(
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
              voice_settings:
                Telnyx::AI::InferenceEmbeddingVoiceSettings::OrHash,
              websocket_settings: Telnyx::AI::WebsocketSettings::OrHash,
              widget_settings: Telnyx::AI::WidgetSettings::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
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
            widget_settings: nil
          )
          end

          sig do
            override.returns(
              {
                a2a_agents: T::Array[Telnyx::AI::AssistantA2AAgent],
                avatar_settings: T.nilable(Telnyx::AI::AvatarSettingsRequest),
                conversation_flow: Telnyx::AI::ConversationFlowReq,
                delegation_settings: Telnyx::AI::DelegationSettings,
                description: String,
                dynamic_variables: T::Hash[Symbol, T.anything],
                dynamic_variables_webhook_timeout_ms: Integer,
                dynamic_variables_webhook_url: String,
                enabled_features:
                  T::Array[Telnyx::AI::EnabledFeatures::OrSymbol],
                external_llm: Telnyx::AI::ExternalLlmReq,
                fallback_config: Telnyx::AI::FallbackConfigReq,
                greeting: String,
                insight_settings: Telnyx::AI::InsightSettings,
                instructions: String,
                integrations: T::Array[Telnyx::AI::AssistantIntegration],
                interruption_settings:
                  Telnyx::AI::InferenceEmbeddingInterruptionSettings,
                llm_api_key_ref: String,
                mcp_servers: T::Array[Telnyx::AI::AssistantMcpServer],
                messaging_settings: Telnyx::AI::MessagingSettings,
                model: String,
                name: String,
                observability_settings: Telnyx::AI::ObservabilityReq,
                post_conversation_settings:
                  Telnyx::AI::PostConversationSettingsReq,
                privacy_settings: Telnyx::AI::PrivacySettings,
                tags: T::Array[String],
                telephony_settings: Telnyx::AI::TelephonySettings,
                tool_ids: T::Array[String],
                tools:
                  T::Array[
                    T.any(
                      Telnyx::AI::AssistantTool::Function,
                      Telnyx::AI::InferenceEmbeddingWebhookToolParams,
                      Telnyx::AI::AssistantTool::ClientSideTool,
                      Telnyx::AI::RetrievalTool,
                      Telnyx::AI::AssistantTool::Handoff,
                      Telnyx::AI::AssistantTool::Hangup,
                      Telnyx::AI::AssistantTool::Transfer,
                      Telnyx::AI::AssistantTool::Invite,
                      Telnyx::AI::AssistantTool::Refer,
                      Telnyx::AI::AssistantTool::SendDtmf,
                      Telnyx::AI::AssistantTool::SendMessage,
                      Telnyx::AI::AssistantTool::SkipTurn,
                      Telnyx::AI::AssistantTool::Vision,
                      Telnyx::AI::AssistantTool::Pay,
                      Telnyx::AI::AssistantTool::UpdateDynamicVariables
                    )
                  ],
                transcription: Telnyx::AI::TranscriptionSettings,
                version_name: String,
                voice_settings: Telnyx::AI::InferenceEmbeddingVoiceSettings,
                websocket_settings: Telnyx::AI::WebsocketSettings,
                widget_settings: Telnyx::AI::WidgetSettings
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
