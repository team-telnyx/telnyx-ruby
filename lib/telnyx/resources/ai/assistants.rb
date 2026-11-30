# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      # Configure AI assistant specifications
      class Assistants
        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Tests]
        attr_reader :tests

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::CanaryDeploys]
        attr_reader :canary_deploys

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::ScheduledEvents]
        attr_reader :scheduled_events

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Tools]
        attr_reader :tools

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Versions]
        attr_reader :versions

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Tags]
        attr_reader :tags

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Instructions]
        attr_reader :instructions

        # Configure AI assistant specifications
        # @return [Telnyx::Resources::AI::Assistants::Deleted]
        attr_reader :deleted

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantCreateParams} for more details.
        #
        # Creates a new AI assistant from the provided configuration, including its model,
        # instructions, and attached tools, and returns the created assistant.
        #
        # @overload create(instructions:, name:, a2a_agents: nil, avatar_settings: nil, conversation_flow: nil, delegation_settings: nil, description: nil, dynamic_variables: nil, dynamic_variables_webhook_timeout_ms: nil, dynamic_variables_webhook_url: nil, enabled_features: nil, external_llm: nil, fallback_config: nil, greeting: nil, insight_settings: nil, integrations: nil, interruption_settings: nil, llm_api_key_ref: nil, mcp_servers: nil, messaging_settings: nil, model: nil, observability_settings: nil, post_conversation_settings: nil, privacy_settings: nil, tags: nil, telephony_settings: nil, tool_ids: nil, tools: nil, transcription: nil, voice_settings: nil, websocket_settings: nil, widget_settings: nil, idempotency_key: nil, request_options: {})
        #
        # @param instructions [String] Body param: System instructions for the assistant. These may be templated with [
        #
        # @param name [String] Body param
        #
        # @param a2a_agents [Array<Telnyx::Models::AI::AssistantA2AAgent>] Body param: A2A agents this assistant can delegate to. Tools are not stored here
        #
        # @param avatar_settings [Telnyx::Models::AI::AvatarSettingsRequest, nil] Body param: Configuration for the Telnyx open-source avatar provider. Use a stoc
        #
        # @param conversation_flow [Telnyx::Models::AI::ConversationFlowReq] Body param: Conversation flow as supplied by API clients (create / update).
        #
        # @param delegation_settings [Telnyx::Models::AI::DelegationSettings] Body param: Splits the conversation between a frontend model that talks to the c
        #
        # @param description [String] Body param
        #
        # @param dynamic_variables [Hash{Symbol=>Object}] Body param: Map of dynamic variables and their default values
        #
        # @param dynamic_variables_webhook_timeout_ms [Integer] Body param: Timeout in milliseconds for the dynamic variables webhook. Must be b
        #
        # @param dynamic_variables_webhook_url [String] Body param: If `dynamic_variables_webhook_url` is set, Telnyx sends a POST reque
        #
        # @param enabled_features [Array<Symbol, Telnyx::Models::AI::EnabledFeatures>] Body param
        #
        # @param external_llm [Telnyx::Models::AI::ExternalLlmReq] Body param
        #
        # @param fallback_config [Telnyx::Models::AI::FallbackConfigReq] Body param
        #
        # @param greeting [String] Body param: Text that the assistant will use to start the conversation. This may
        #
        # @param insight_settings [Telnyx::Models::AI::InsightSettings] Body param
        #
        # @param integrations [Array<Telnyx::Models::AI::AssistantIntegration>] Body param: Connected integrations attached to the assistant. The catalog of ava
        #
        # @param interruption_settings [Telnyx::Models::AI::InferenceEmbeddingInterruptionSettings] Body param: Settings for interruptions and how the assistant decides the user ha
        #
        # @param llm_api_key_ref [String] Body param: This is only needed when using third-party inference providers selec
        #
        # @param mcp_servers [Array<Telnyx::Models::AI::AssistantMcpServer>] Body param: MCP servers attached to the assistant. Create MCP servers with `/ai/
        #
        # @param messaging_settings [Telnyx::Models::AI::MessagingSettings] Body param
        #
        # @param model [String] Body param: ID of the model to use when `external_llm` is not set. You can use t
        #
        # @param observability_settings [Telnyx::Models::AI::ObservabilityReq] Body param
        #
        # @param post_conversation_settings [Telnyx::Models::AI::PostConversationSettingsReq] Body param: Configuration for post-conversation processing. When enabled, the as
        #
        # @param privacy_settings [Telnyx::Models::AI::PrivacySettings] Body param
        #
        # @param tags [Array<String>] Body param: Tags associated with the assistant. Tags can also be managed with th
        #
        # @param telephony_settings [Telnyx::Models::AI::TelephonySettings] Body param
        #
        # @param tool_ids [Array<String>] Body param: IDs of shared tools to attach to the assistant. New integrations sho
        #
        # @param tools [Array<Telnyx::Models::AI::AssistantTool::Function, Telnyx::Models::AI::InferenceEmbeddingWebhookToolParams, Telnyx::Models::AI::AssistantTool::ClientSideTool, Telnyx::Models::AI::RetrievalTool, Telnyx::Models::AI::AssistantTool::Handoff, Telnyx::Models::AI::AssistantTool::Hangup, Telnyx::Models::AI::AssistantTool::Transfer, Telnyx::Models::AI::AssistantTool::Invite, Telnyx::Models::AI::AssistantTool::Refer, Telnyx::Models::AI::AssistantTool::SendDtmf, Telnyx::Models::AI::AssistantTool::SendMessage, Telnyx::Models::AI::AssistantTool::SkipTurn, Telnyx::Models::AI::AssistantTool::Vision, Telnyx::Models::AI::AssistantTool::Pay, Telnyx::Models::AI::AssistantTool::UpdateDynamicVariables>] Body param: Deprecated for new integrations. Inline tool definitions available t
        #
        # @param transcription [Telnyx::Models::AI::TranscriptionSettings] Body param
        #
        # @param voice_settings [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings] Body param
        #
        # @param websocket_settings [Telnyx::Models::AI::WebsocketSettings] Body param: Streams conversation and telephony events to a WebSocket server you
        #
        # @param widget_settings [Telnyx::Models::AI::WidgetSettings] Body param: Configuration settings for the assistant's web widget.
        #
        # @param idempotency_key [String] Header param: Optional opaque, unquoted key for safely retrying the same logical
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::InferenceEmbedding]
        #
        # @see Telnyx::Models::AI::AssistantCreateParams
        def create(params)
          parsed, options = Telnyx::AI::AssistantCreateParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :post,
            path: "ai/assistants",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::AI::InferenceEmbedding,
            options: options
          )
        end

        # Retrieve an AI Assistant configuration by `assistant_id`.
        #
        # @overload retrieve(assistant_id, call_control_id: nil, fetch_dynamic_variables_from_webhook: nil, from: nil, to: nil, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param call_control_id [String] Filter results by call control id.
        #
        # @param fetch_dynamic_variables_from_webhook [Boolean] Whether to fetch dynamic variables from the configured webhook.
        #
        # @param from [String] Start of the filter range.
        #
        # @param to [String] End of the filter range.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::InferenceEmbedding]
        #
        # @see Telnyx::Models::AI::AssistantRetrieveParams
        def retrieve(assistant_id, params = {})
          parsed, options = Telnyx::AI::AssistantRetrieveParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["ai/assistants/%1$s", assistant_id],
            query: query,
            model: Telnyx::AI::InferenceEmbedding,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantUpdateParams} for more details.
        #
        # Updates the specified AI assistant's attributes and returns the updated
        # assistant. The request can also control how the change is promoted across
        # assistant versions. Every update saves a new version, and an assistant keeps at
        # most 10 versions: once it has more, the oldest versions are permanently deleted,
        # except the main version and any version referenced by a traffic distribution
        # rule.
        #
        # @overload update(assistant_id, a2a_agents: nil, avatar_settings: nil, conversation_flow: nil, delegation_settings: nil, description: nil, dynamic_variables: nil, dynamic_variables_webhook_timeout_ms: nil, dynamic_variables_webhook_url: nil, enabled_features: nil, external_llm: nil, fallback_config: nil, greeting: nil, insight_settings: nil, instructions: nil, integrations: nil, interruption_settings: nil, llm_api_key_ref: nil, mcp_servers: nil, messaging_settings: nil, model: nil, name: nil, observability_settings: nil, post_conversation_settings: nil, privacy_settings: nil, promote_to_main: nil, tags: nil, telephony_settings: nil, tool_ids: nil, tools: nil, transcription: nil, version_name: nil, voice_settings: nil, websocket_settings: nil, widget_settings: nil, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param a2a_agents [Array<Telnyx::Models::AI::AssistantA2AAgent>] A2A agents this assistant can delegate to. Tools are not stored here: at the sta
        #
        # @param avatar_settings [Telnyx::Models::AI::AvatarSettingsRequest, nil] Configuration for the Telnyx open-source avatar provider. Use a stock avatar or
        #
        # @param conversation_flow [Telnyx::Models::AI::ConversationFlowReq] Conversation flow as supplied by API clients (create / update).
        #
        # @param delegation_settings [Telnyx::Models::AI::DelegationSettings] Splits the conversation between a frontend model that talks to the caller and a
        #
        # @param description [String]
        #
        # @param dynamic_variables [Hash{Symbol=>Object}] Map of dynamic variables and their default values
        #
        # @param dynamic_variables_webhook_timeout_ms [Integer] Timeout in milliseconds for the dynamic variables webhook. Must be between 1 and
        #
        # @param dynamic_variables_webhook_url [String] If `dynamic_variables_webhook_url` is set, Telnyx sends a POST request to this U
        #
        # @param enabled_features [Array<Symbol, Telnyx::Models::AI::EnabledFeatures>]
        #
        # @param external_llm [Telnyx::Models::AI::ExternalLlmReq]
        #
        # @param fallback_config [Telnyx::Models::AI::FallbackConfigReq]
        #
        # @param greeting [String] Text that the assistant will use to start the conversation. This may be template
        #
        # @param insight_settings [Telnyx::Models::AI::InsightSettings]
        #
        # @param instructions [String] System instructions for the assistant. These may be templated with [dynamic vari
        #
        # @param integrations [Array<Telnyx::Models::AI::AssistantIntegration>] Connected integrations attached to the assistant. The catalog of available integ
        #
        # @param interruption_settings [Telnyx::Models::AI::InferenceEmbeddingInterruptionSettings] Settings for interruptions and how the assistant decides the user has finished s
        #
        # @param llm_api_key_ref [String] This is only needed when using third-party inference providers selected by `mode
        #
        # @param mcp_servers [Array<Telnyx::Models::AI::AssistantMcpServer>] MCP servers attached to the assistant. Create MCP servers with `/ai/mcp_servers`
        #
        # @param messaging_settings [Telnyx::Models::AI::MessagingSettings]
        #
        # @param model [String] ID of the model to use when `external_llm` is not set. You can use the [Get mode
        #
        # @param name [String]
        #
        # @param observability_settings [Telnyx::Models::AI::ObservabilityReq]
        #
        # @param post_conversation_settings [Telnyx::Models::AI::PostConversationSettingsReq] Configuration for post-conversation processing. When enabled, the assistant rece
        #
        # @param privacy_settings [Telnyx::Models::AI::PrivacySettings]
        #
        # @param promote_to_main [Boolean] Indicates whether the assistant should be promoted to the main version. Defaults
        #
        # @param tags [Array<String>] Tags associated with the assistant. Tags can also be managed with the assistant
        #
        # @param telephony_settings [Telnyx::Models::AI::TelephonySettings]
        #
        # @param tool_ids [Array<String>] IDs of shared tools to attach to the assistant. New integrations should prefer `
        #
        # @param tools [Array<Telnyx::Models::AI::AssistantTool::Function, Telnyx::Models::AI::InferenceEmbeddingWebhookToolParams, Telnyx::Models::AI::AssistantTool::ClientSideTool, Telnyx::Models::AI::RetrievalTool, Telnyx::Models::AI::AssistantTool::Handoff, Telnyx::Models::AI::AssistantTool::Hangup, Telnyx::Models::AI::AssistantTool::Transfer, Telnyx::Models::AI::AssistantTool::Invite, Telnyx::Models::AI::AssistantTool::Refer, Telnyx::Models::AI::AssistantTool::SendDtmf, Telnyx::Models::AI::AssistantTool::SendMessage, Telnyx::Models::AI::AssistantTool::SkipTurn, Telnyx::Models::AI::AssistantTool::Vision, Telnyx::Models::AI::AssistantTool::Pay, Telnyx::Models::AI::AssistantTool::UpdateDynamicVariables>] Deprecated for new integrations. Inline tool definitions available to the assist
        #
        # @param transcription [Telnyx::Models::AI::TranscriptionSettings]
        #
        # @param version_name [String] Human-readable name for the assistant version.
        #
        # @param voice_settings [Telnyx::Models::AI::InferenceEmbeddingVoiceSettings]
        #
        # @param websocket_settings [Telnyx::Models::AI::WebsocketSettings] Streams conversation and telephony events to a WebSocket server you host, and ac
        #
        # @param widget_settings [Telnyx::Models::AI::WidgetSettings] Configuration settings for the assistant's web widget.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::InferenceEmbedding]
        #
        # @see Telnyx::Models::AI::AssistantUpdateParams
        def update(assistant_id, params = {})
          parsed, options = Telnyx::AI::AssistantUpdateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s", assistant_id],
            body: parsed,
            model: Telnyx::AI::InferenceEmbedding,
            options: options
          )
        end

        # Retrieve a list of all AI Assistants configured by the user.
        #
        # @overload list(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantsList]
        #
        # @see Telnyx::Models::AI::AssistantListParams
        def list(params = {})
          @client.request(
            method: :get,
            path: "ai/assistants",
            model: Telnyx::AI::AssistantsList,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantDeleteParams} for more details.
        #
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
        #
        # @overload delete(assistant_id, hard_delete: nil, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param hard_delete [Boolean] Permanently delete the assistant immediately instead of soft-deleting it to the
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantDeleteResponse]
        #
        # @see Telnyx::Models::AI::AssistantDeleteParams
        def delete(assistant_id, params = {})
          parsed, options = Telnyx::AI::AssistantDeleteParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :delete,
            path: ["ai/assistants/%1$s", assistant_id],
            query: query,
            model: Telnyx::Models::AI::AssistantDeleteResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantChatParams} for more details.
        #
        # This endpoint allows a client to send a chat message to a specific AI Assistant.
        # The assistant processes the message and returns a relevant reply based on the
        # current conversation context. Refer to the Conversation API to
        # [create a conversation](https://developers.telnyx.com/api-reference/conversations/create-a-conversation),
        # [filter existing conversations](https://developers.telnyx.com/api-reference/conversations/list-conversations),
        # [fetch messages for a conversation](https://developers.telnyx.com/api-reference/conversations/get-conversation-messages),
        # and
        # [manually add messages to a conversation](https://developers.telnyx.com/api-reference/conversations/create-message).
        #
        # @overload chat(assistant_id, content:, conversation_id:, name: nil, stream: nil, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param content [String] The message content sent by the client to the assistant
        #
        # @param conversation_id [String] A unique identifier for the conversation thread, used to maintain context
        #
        # @param name [String] The optional display name of the user sending the message
        #
        # @param stream [Boolean] When true, the response is streamed as Server-Sent Events (`text/event-stream`):
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantChatResponse]
        #
        # @see Telnyx::Models::AI::AssistantChatParams
        def chat(assistant_id, params)
          parsed, options = Telnyx::AI::AssistantChatParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s/chat", assistant_id],
            body: parsed,
            model: Telnyx::Models::AI::AssistantChatResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantCloneParams} for more details.
        #
        # Clone an existing assistant, excluding telephony and messaging settings.
        #
        # @overload clone_(assistant_id, idempotency_key: nil, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param idempotency_key [String] Optional opaque, unquoted key for safely retrying the same logical request. Keys
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::InferenceEmbedding]
        #
        # @see Telnyx::Models::AI::AssistantCloneParams
        def clone_(assistant_id, params = {})
          parsed, options = Telnyx::AI::AssistantCloneParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s/clone", assistant_id],
            headers: parsed.transform_keys(idempotency_key: "idempotency-key"),
            model: Telnyx::AI::InferenceEmbedding,
            options: options
          )
        end

        # Get an assistant texml by `assistant_id`.
        #
        # @overload get_texml(assistant_id, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [String]
        #
        # @see Telnyx::Models::AI::AssistantGetTexmlParams
        def get_texml(assistant_id, params = {})
          @client.request(
            method: :get,
            path: ["ai/assistants/%1$s/texml", assistant_id],
            model: String,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantImportsParams} for more details.
        #
        # Import assistants from external providers. Any assistant that has already been
        # imported will be overwritten with its latest version from the importing
        # provider.
        #
        # @overload imports(api_key_ref:, provider:, import_ids: nil, idempotency_key: nil, request_options: {})
        #
        # @param api_key_ref [String] Body param: Integration secret pointer that refers to the API key for the extern
        #
        # @param provider [Symbol, Telnyx::Models::AI::AssistantImportsParams::Provider] Body param: The external provider to import assistants from.
        #
        # @param import_ids [Array<String>] Body param: Optional list of assistant IDs to import from the external provider.
        #
        # @param idempotency_key [String] Header param: Optional opaque, unquoted key for safely retrying the same logical
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantsList]
        #
        # @see Telnyx::Models::AI::AssistantImportsParams
        def imports(params)
          parsed, options = Telnyx::AI::AssistantImportsParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :post,
            path: "ai/assistants/import",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::AI::AssistantsList,
            options: options
          )
        end

        # Restore a soft-deleted assistant from the Recently Deleted list.
        #
        # The assistant becomes fully active again with its versions and TeXML application
        # as they were at deletion time. Restoring does not re-enable numbers or
        # connections that were released separately after the deletion.
        #
        # @overload restore(assistant_id, request_options: {})
        #
        # @param assistant_id [String] Unique identifier of the assistant.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::InferenceEmbedding]
        #
        # @see Telnyx::Models::AI::AssistantRestoreParams
        def restore(assistant_id, params = {})
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s/restore", assistant_id],
            model: Telnyx::AI::InferenceEmbedding,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantSendSMSParams} for more details.
        #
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
        #
        # @overload send_sms(assistant_id, from:, to:, conversation_metadata: nil, should_create_conversation: nil, text: nil, idempotency_key: nil, request_options: {})
        #
        # @param assistant_id [String] Path param: Unique identifier of the assistant.
        #
        # @param from [String] Body param
        #
        # @param to [String] Body param
        #
        # @param conversation_metadata [Hash{Symbol=>String, Integer, Boolean}] Body param
        #
        # @param should_create_conversation [Boolean] Body param
        #
        # @param text [String] Body param
        #
        # @param idempotency_key [String] Header param: Optional opaque, unquoted key for safely retrying the same logical
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantSendSMSResponse]
        #
        # @see Telnyx::Models::AI::AssistantSendSMSParams
        def send_sms(assistant_id, params)
          parsed, options = Telnyx::AI::AssistantSendSMSParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s/chat/sms", assistant_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::Models::AI::AssistantSendSMSResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::AssistantWhatsappParams} for more details.
        #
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
        #
        # @overload whatsapp(assistant_id, content:, from:, to:, conversation_metadata: nil, idempotency_key: nil, request_options: {})
        #
        # @param assistant_id [String] Path param: Unique identifier of the assistant. Must be the assistant configured
        #
        # @param content [String] Body param: Instruction for the assistant, including the values for the template
        #
        # @param from [String] Body param: WhatsApp number on your account to send from, in E.164 format. Its m
        #
        # @param to [String] Body param: Customer to message, as an E.164 phone number or a WhatsApp business
        #
        # @param conversation_metadata [Hash{Symbol=>String, Integer, Boolean}] Body param: Metadata stored on the conversation. Keys starting with `telnyx_` an
        #
        # @param idempotency_key [String] Header param: Optional opaque, unquoted key for safely retrying the same logical
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::AssistantWhatsappResponse]
        #
        # @see Telnyx::Models::AI::AssistantWhatsappParams
        def whatsapp(assistant_id, params)
          parsed, options = Telnyx::AI::AssistantWhatsappParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :post,
            path: ["ai/assistants/%1$s/chat/whatsapp", assistant_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::Models::AI::AssistantWhatsappResponse,
            options: options
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @tests = Telnyx::Resources::AI::Assistants::Tests.new(client: client)
          @canary_deploys = Telnyx::Resources::AI::Assistants::CanaryDeploys.new(client: client)
          @scheduled_events = Telnyx::Resources::AI::Assistants::ScheduledEvents.new(client: client)
          @tools = Telnyx::Resources::AI::Assistants::Tools.new(client: client)
          @versions = Telnyx::Resources::AI::Assistants::Versions.new(client: client)
          @tags = Telnyx::Resources::AI::Assistants::Tags.new(client: client)
          @instructions = Telnyx::Resources::AI::Assistants::Instructions.new(client: client)
          @deleted = Telnyx::Resources::AI::Assistants::Deleted.new(client: client)
        end
      end
    end
  end
end
