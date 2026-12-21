# frozen_string_literal: true

module Telnyx
  module Models
    class CallConversationMessagesAddedWebhookEvent < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   Sent once per conversation turn with the messages added since the previous one,
      #   when the AI assistant has `telephony_settings.send_conversation_message_events`
      #   enabled. A lighter alternative to `call.ai_gather.message_history_updated`,
      #   which carries the full history each time.
      #
      #   @return [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data, nil]
      optional :data, -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data }

      # @!method initialize(data: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::CallConversationMessagesAddedWebhookEvent} for more details.
      #
      #   @param data [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data] Sent once per conversation turn with the messages added since the previous one,

      # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Identifies the type of resource.
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute event_type
        #   The type of event being delivered.
        #
        #   @return [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::EventType, nil]
        optional :event_type, enum: -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType }

        # @!attribute occurred_at
        #   ISO 8601 datetime of when the event occurred.
        #
        #   @return [Time, nil]
        optional :occurred_at, Time

        # @!attribute payload
        #
        #   @return [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload, nil]
        optional :payload, -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload }

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::RecordType, nil]
        optional :record_type, enum: -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType }

        # @!method initialize(id: nil, event_type: nil, occurred_at: nil, payload: nil, record_type: nil)
        #   Sent once per conversation turn with the messages added since the previous one,
        #   when the AI assistant has `telephony_settings.send_conversation_message_events`
        #   enabled. A lighter alternative to `call.ai_gather.message_history_updated`,
        #   which carries the full history each time.
        #
        #   @param id [String] Identifies the type of resource.
        #
        #   @param event_type [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::EventType] The type of event being delivered.
        #
        #   @param occurred_at [Time] ISO 8601 datetime of when the event occurred.
        #
        #   @param payload [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload]
        #
        #   @param record_type [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::RecordType] Identifies the type of the resource.

        # The type of event being delivered.
        #
        # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data#event_type
        module EventType
          extend Telnyx::Internal::Type::Enum

          CALL_CONVERSATION_MESSAGES_ADDED = :"call.conversation.messages_added"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data#payload
        class Payload < Telnyx::Internal::Type::BaseModel
          # @!attribute call_control_id
          #   Call ID used to issue commands via Call Control API.
          #
          #   @return [String, nil]
          optional :call_control_id, String

          # @!attribute call_leg_id
          #   ID that is unique to the call and can be used to correlate webhook events.
          #
          #   @return [String, nil]
          optional :call_leg_id, String

          # @!attribute call_session_id
          #   ID that is unique to the call session and can be used to correlate webhook
          #   events. Call session is a group of related call legs that logically belong to
          #   the same phone call, e.g. an inbound and outbound leg of a transferred call.
          #
          #   @return [String, nil]
          optional :call_session_id, String

          # @!attribute client_state
          #   State received from a command.
          #
          #   @return [String, nil]
          optional :client_state, String

          # @!attribute connection_id
          #   Telnyx connection ID used in the call.
          #
          #   @return [String, nil]
          optional :connection_id, String

          # @!attribute conversation_id
          #   ID of the AI assistant conversation. The same ID is sent in
          #   `call.conversation.created` and `call.conversation.ended`.
          #
          #   @return [String, nil]
          optional :conversation_id, String

          # @!attribute from
          #   Number or SIP URI placing the call.
          #
          #   @return [String, nil]
          optional :from, String

          # @!attribute messages
          #   The messages added to the conversation since the previous
          #   `call.conversation.messages_added` webhook, in order. The webhook is only sent
          #   when data retention is enabled for the assistant.
          #
          #   @return [Array<Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message>, nil]
          optional :messages,
                   -> { Telnyx::Internal::Type::ArrayOf[Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message] }

          # @!attribute to
          #   Destination number or SIP URI of the call.
          #
          #   @return [String, nil]
          optional :to, String

          # @!method initialize(call_control_id: nil, call_leg_id: nil, call_session_id: nil, client_state: nil, connection_id: nil, conversation_id: nil, from: nil, messages: nil, to: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload} for
          #   more details.
          #
          #   @param call_control_id [String] Call ID used to issue commands via Call Control API.
          #
          #   @param call_leg_id [String] ID that is unique to the call and can be used to correlate webhook events.
          #
          #   @param call_session_id [String] ID that is unique to the call session and can be used to correlate webhook event
          #
          #   @param client_state [String] State received from a command.
          #
          #   @param connection_id [String] Telnyx connection ID used in the call.
          #
          #   @param conversation_id [String] ID of the AI assistant conversation. The same ID is sent in `call.conversation.c
          #
          #   @param from [String] Number or SIP URI placing the call.
          #
          #   @param messages [Array<Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message>] The messages added to the conversation since the previous `call.conversation.mes
          #
          #   @param to [String] Destination number or SIP URI of the call.

          class Message < Telnyx::Internal::Type::BaseModel
            # @!attribute content
            #   The text of the message. Absent on an assistant message that only calls tools.
            #
            #   @return [String, nil]
            optional :content, String

            # @!attribute metadata
            #   Per-message details such as the speech-to-text model or latency measurements.
            #   Informational: its keys are not a stable contract.
            #
            #   @return [Hash{Symbol=>Object}, nil]
            optional :metadata, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

            # @!attribute role
            #   The author of the message.
            #
            #   @return [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role, nil]
            optional :role,
                     enum: -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role }

            # @!attribute tool_call_id
            #   The `id` of the tool call this message answers. Only present on `tool` messages.
            #
            #   @return [String, nil]
            optional :tool_call_id, String

            # @!attribute tool_calls
            #   Tools the assistant called. Only present on `assistant` messages that call
            #   tools.
            #
            #   @return [Array<Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall>, nil]
            optional :tool_calls,
                     -> { Telnyx::Internal::Type::ArrayOf[Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall] }

            # @!method initialize(content: nil, metadata: nil, role: nil, tool_call_id: nil, tool_calls: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message}
            #   for more details.
            #
            #   @param content [String] The text of the message. Absent on an assistant message that only calls tools.
            #
            #   @param metadata [Hash{Symbol=>Object}] Per-message details such as the speech-to-text model or latency measurements. In
            #
            #   @param role [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role] The author of the message.
            #
            #   @param tool_call_id [String] The `id` of the tool call this message answers. Only present on `tool` messages.
            #
            #   @param tool_calls [Array<Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall>] Tools the assistant called. Only present on `assistant` messages that call tools

            # The author of the message.
            #
            # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message#role
            module Role
              extend Telnyx::Internal::Type::Enum

              USER = :user
              ASSISTANT = :assistant
              TOOL = :tool

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            class ToolCall < Telnyx::Internal::Type::BaseModel
              # @!attribute id
              #   Identifier of the tool call, referenced by the matching tool result's
              #   `tool_call_id`.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute function
              #
              #   @return [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function, nil]
              optional :function,
                       -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function }

              # @!attribute type
              #   The type of tool call.
              #
              #   @return [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type, nil]
              optional :type,
                       enum: -> { Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type }

              # @!method initialize(id: nil, function: nil, type: nil)
              #   Some parameter documentations has been truncated, see
              #   {Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall}
              #   for more details.
              #
              #   @param id [String] Identifier of the tool call, referenced by the matching tool result's `tool_call
              #
              #   @param function [Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function]
              #
              #   @param type [Symbol, Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type] The type of tool call.

              # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall#function
              class Function < Telnyx::Internal::Type::BaseModel
                # @!attribute arguments
                #   The arguments passed to the tool, as a JSON-encoded string.
                #
                #   @return [String, nil]
                optional :arguments, String

                # @!attribute name
                #   The name of the tool that was called.
                #
                #   @return [String, nil]
                optional :name, String

                # @!method initialize(arguments: nil, name: nil)
                #   @param arguments [String] The arguments passed to the tool, as a JSON-encoded string.
                #
                #   @param name [String] The name of the tool that was called.
              end

              # The type of tool call.
              #
              # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall#type
              module Type
                extend Telnyx::Internal::Type::Enum

                FUNCTION = :function

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::CallConversationMessagesAddedWebhookEvent::Data#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          EVENT = :event

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
