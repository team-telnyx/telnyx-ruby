# typed: strong

module Telnyx
  module Models
    class CallConversationMessagesAddedWebhookEvent < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::CallConversationMessagesAddedWebhookEvent,
            Telnyx::Internal::AnyHash
          )
        end

      # Sent once per conversation turn with the messages added since the previous one,
      # when the AI assistant has `telephony_settings.send_conversation_message_events`
      # enabled. A lighter alternative to `call.ai_gather.message_history_updated`,
      # which carries the full history each time.
      sig do
        returns(
          T.nilable(Telnyx::CallConversationMessagesAddedWebhookEvent::Data)
        )
      end
      attr_reader :data

      sig do
        params(
          data: Telnyx::CallConversationMessagesAddedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data: Telnyx::CallConversationMessagesAddedWebhookEvent::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Sent once per conversation turn with the messages added since the previous one,
        # when the AI assistant has `telephony_settings.send_conversation_message_events`
        # enabled. A lighter alternative to `call.ai_gather.message_history_updated`,
        # which carries the full history each time.
        data: nil
      )
      end

      sig do
        override.returns(
          { data: Telnyx::CallConversationMessagesAddedWebhookEvent::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Identifies the type of resource.
        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        # The type of event being delivered.
        sig do
          returns(
            T.nilable(
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::TaggedSymbol
            )
          )
        end
        attr_reader :event_type

        sig do
          params(
            event_type:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::OrSymbol
          ).void
        end
        attr_writer :event_type

        # ISO 8601 datetime of when the event occurred.
        sig { returns(T.nilable(Time)) }
        attr_reader :occurred_at

        sig { params(occurred_at: Time).void }
        attr_writer :occurred_at

        sig do
          returns(
            T.nilable(
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload
            )
          )
        end
        attr_reader :payload

        sig do
          params(
            payload:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::OrHash
          ).void
        end
        attr_writer :payload

        # Identifies the type of the resource.
        sig do
          returns(
            T.nilable(
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::TaggedSymbol
            )
          )
        end
        attr_reader :record_type

        sig do
          params(
            record_type:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::OrSymbol
          ).void
        end
        attr_writer :record_type

        # Sent once per conversation turn with the messages added since the previous one,
        # when the AI assistant has `telephony_settings.send_conversation_message_events`
        # enabled. A lighter alternative to `call.ai_gather.message_history_updated`,
        # which carries the full history each time.
        sig do
          params(
            id: String,
            event_type:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::OrSymbol,
            occurred_at: Time,
            payload:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::OrHash,
            record_type:
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Identifies the type of resource.
          id: nil,
          # The type of event being delivered.
          event_type: nil,
          # ISO 8601 datetime of when the event occurred.
          occurred_at: nil,
          payload: nil,
          # Identifies the type of the resource.
          record_type: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              event_type:
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::TaggedSymbol,
              occurred_at: Time,
              payload:
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload,
              record_type:
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # The type of event being delivered.
        module EventType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CALL_CONVERSATION_MESSAGES_ADDED =
            T.let(
              :"call.conversation.messages_added",
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::EventType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Payload < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload,
                Telnyx::Internal::AnyHash
              )
            end

          # Call ID used to issue commands via Call Control API.
          sig { returns(T.nilable(String)) }
          attr_reader :call_control_id

          sig { params(call_control_id: String).void }
          attr_writer :call_control_id

          # ID that is unique to the call and can be used to correlate webhook events.
          sig { returns(T.nilable(String)) }
          attr_reader :call_leg_id

          sig { params(call_leg_id: String).void }
          attr_writer :call_leg_id

          # ID that is unique to the call session and can be used to correlate webhook
          # events. Call session is a group of related call legs that logically belong to
          # the same phone call, e.g. an inbound and outbound leg of a transferred call.
          sig { returns(T.nilable(String)) }
          attr_reader :call_session_id

          sig { params(call_session_id: String).void }
          attr_writer :call_session_id

          # State received from a command.
          sig { returns(T.nilable(String)) }
          attr_reader :client_state

          sig { params(client_state: String).void }
          attr_writer :client_state

          # Telnyx connection ID used in the call.
          sig { returns(T.nilable(String)) }
          attr_reader :connection_id

          sig { params(connection_id: String).void }
          attr_writer :connection_id

          # ID of the AI assistant conversation. The same ID is sent in
          # `call.conversation.created` and `call.conversation.ended`.
          sig { returns(T.nilable(String)) }
          attr_reader :conversation_id

          sig { params(conversation_id: String).void }
          attr_writer :conversation_id

          # Number or SIP URI placing the call.
          sig { returns(T.nilable(String)) }
          attr_reader :from

          sig { params(from: String).void }
          attr_writer :from

          # The messages added to the conversation since the previous
          # `call.conversation.messages_added` webhook, in order. The webhook is only sent
          # when data retention is enabled for the assistant.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message
                ]
              )
            )
          end
          attr_reader :messages

          sig do
            params(
              messages:
                T::Array[
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::OrHash
                ]
            ).void
          end
          attr_writer :messages

          # Destination number or SIP URI of the call.
          sig { returns(T.nilable(String)) }
          attr_reader :to

          sig { params(to: String).void }
          attr_writer :to

          sig do
            params(
              call_control_id: String,
              call_leg_id: String,
              call_session_id: String,
              client_state: String,
              connection_id: String,
              conversation_id: String,
              from: String,
              messages:
                T::Array[
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::OrHash
                ],
              to: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Call ID used to issue commands via Call Control API.
            call_control_id: nil,
            # ID that is unique to the call and can be used to correlate webhook events.
            call_leg_id: nil,
            # ID that is unique to the call session and can be used to correlate webhook
            # events. Call session is a group of related call legs that logically belong to
            # the same phone call, e.g. an inbound and outbound leg of a transferred call.
            call_session_id: nil,
            # State received from a command.
            client_state: nil,
            # Telnyx connection ID used in the call.
            connection_id: nil,
            # ID of the AI assistant conversation. The same ID is sent in
            # `call.conversation.created` and `call.conversation.ended`.
            conversation_id: nil,
            # Number or SIP URI placing the call.
            from: nil,
            # The messages added to the conversation since the previous
            # `call.conversation.messages_added` webhook, in order. The webhook is only sent
            # when data retention is enabled for the assistant.
            messages: nil,
            # Destination number or SIP URI of the call.
            to: nil
          )
          end

          sig do
            override.returns(
              {
                call_control_id: String,
                call_leg_id: String,
                call_session_id: String,
                client_state: String,
                connection_id: String,
                conversation_id: String,
                from: String,
                messages:
                  T::Array[
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message
                  ],
                to: String
              }
            )
          end
          def to_hash
          end

          class Message < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message,
                  Telnyx::Internal::AnyHash
                )
              end

            # The text of the message. Absent on an assistant message that only calls tools.
            sig { returns(T.nilable(String)) }
            attr_reader :content

            sig { params(content: String).void }
            attr_writer :content

            # Per-message details such as the speech-to-text model or latency measurements.
            # Informational: its keys are not a stable contract.
            sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
            attr_reader :metadata

            sig { params(metadata: T::Hash[Symbol, T.anything]).void }
            attr_writer :metadata

            # The author of the message.
            sig do
              returns(
                T.nilable(
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol
                )
              )
            end
            attr_reader :role

            sig do
              params(
                role:
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::OrSymbol
              ).void
            end
            attr_writer :role

            # The `id` of the tool call this message answers. Only present on `tool` messages.
            sig { returns(T.nilable(String)) }
            attr_reader :tool_call_id

            sig { params(tool_call_id: String).void }
            attr_writer :tool_call_id

            # Tools the assistant called. Only present on `assistant` messages that call
            # tools.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall
                  ]
                )
              )
            end
            attr_reader :tool_calls

            sig do
              params(
                tool_calls:
                  T::Array[
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::OrHash
                  ]
              ).void
            end
            attr_writer :tool_calls

            sig do
              params(
                content: String,
                metadata: T::Hash[Symbol, T.anything],
                role:
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::OrSymbol,
                tool_call_id: String,
                tool_calls:
                  T::Array[
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # The text of the message. Absent on an assistant message that only calls tools.
              content: nil,
              # Per-message details such as the speech-to-text model or latency measurements.
              # Informational: its keys are not a stable contract.
              metadata: nil,
              # The author of the message.
              role: nil,
              # The `id` of the tool call this message answers. Only present on `tool` messages.
              tool_call_id: nil,
              # Tools the assistant called. Only present on `assistant` messages that call
              # tools.
              tool_calls: nil
            )
            end

            sig do
              override.returns(
                {
                  content: String,
                  metadata: T::Hash[Symbol, T.anything],
                  role:
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol,
                  tool_call_id: String,
                  tool_calls:
                    T::Array[
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall
                    ]
                }
              )
            end
            def to_hash
            end

            # The author of the message.
            module Role
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER =
                T.let(
                  :user,
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol
                )
              ASSISTANT =
                T.let(
                  :assistant,
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol
                )
              TOOL =
                T.let(
                  :tool,
                  Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::Role::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class ToolCall < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall,
                    Telnyx::Internal::AnyHash
                  )
                end

              # Identifier of the tool call, referenced by the matching tool result's
              # `tool_call_id`.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              sig do
                returns(
                  T.nilable(
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function
                  )
                )
              end
              attr_reader :function

              sig do
                params(
                  function:
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function::OrHash
                ).void
              end
              attr_writer :function

              # The type of tool call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::TaggedSymbol
                  )
                )
              end
              attr_reader :type

              sig do
                params(
                  type:
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::OrSymbol
                ).void
              end
              attr_writer :type

              sig do
                params(
                  id: String,
                  function:
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function::OrHash,
                  type:
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Identifier of the tool call, referenced by the matching tool result's
                # `tool_call_id`.
                id: nil,
                function: nil,
                # The type of tool call.
                type: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    function:
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function,
                    type:
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              class Function < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Function,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The arguments passed to the tool, as a JSON-encoded string.
                sig { returns(T.nilable(String)) }
                attr_reader :arguments

                sig { params(arguments: String).void }
                attr_writer :arguments

                # The name of the tool that was called.
                sig { returns(T.nilable(String)) }
                attr_reader :name

                sig { params(name: String).void }
                attr_writer :name

                sig do
                  params(arguments: String, name: String).returns(
                    T.attached_class
                  )
                end
                def self.new(
                  # The arguments passed to the tool, as a JSON-encoded string.
                  arguments: nil,
                  # The name of the tool that was called.
                  name: nil
                )
                end

                sig { override.returns({ arguments: String, name: String }) }
                def to_hash
                end
              end

              # The type of tool call.
              module Type
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                FUNCTION =
                  T.let(
                    :function,
                    Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::CallConversationMessagesAddedWebhookEvent::Data::Payload::Message::ToolCall::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EVENT =
            T.let(
              :event,
              Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::CallConversationMessagesAddedWebhookEvent::Data::RecordType::TaggedSymbol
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
