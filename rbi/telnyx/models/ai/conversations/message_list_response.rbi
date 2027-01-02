# typed: strong

module Telnyx
  module Models
    module AI
      module Conversations
        class MessageListResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::Conversations::MessageListResponse,
                Telnyx::Internal::AnyHash
              )
            end

          # The role of the message sender.
          sig do
            returns(
              Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol
            )
          end
          attr_accessor :role

          # The message content. Can be null for tool calls.
          sig { returns(String) }
          attr_accessor :text

          # The datetime the message was created on the conversation. This does not
          # necesarily correspond to the time the message was sent. The best field to use to
          # determine the time the end user experienced the message is `sent_at`.
          sig { returns(T.nilable(Time)) }
          attr_reader :created_at

          sig { params(created_at: Time).void }
          attr_writer :created_at

          # When the message turn ended. On user messages, the time end-of-speech was
          # detected; on assistant messages, the time the response finished. Optional on
          # message create; null while the message has not ended.
          sig { returns(T.nilable(Time)) }
          attr_accessor :ended_at

          sig do
            returns(
              T.nilable(
                T::Hash[
                  Symbol,
                  Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::Variants
                ]
              )
            )
          end
          attr_reader :metadata

          sig do
            params(
              metadata:
                T::Hash[
                  Symbol,
                  Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::Variants
                ]
            ).void
          end
          attr_writer :metadata

          # The datetime the message was sent to the end user.
          sig { returns(T.nilable(Time)) }
          attr_reader :sent_at

          sig { params(sent_at: Time).void }
          attr_writer :sent_at

          # Optional tool calls made by the assistant.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall
                ]
              )
            )
          end
          attr_reader :tool_calls

          sig do
            params(
              tool_calls:
                T::Array[
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::OrHash
                ]
            ).void
          end
          attr_writer :tool_calls

          sig do
            params(
              role:
                Telnyx::Models::AI::Conversations::MessageListResponse::Role::OrSymbol,
              text: String,
              created_at: Time,
              ended_at: T.nilable(Time),
              metadata:
                T::Hash[
                  Symbol,
                  Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::Variants
                ],
              sent_at: Time,
              tool_calls:
                T::Array[
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::OrHash
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # The role of the message sender.
            role:,
            # The message content. Can be null for tool calls.
            text:,
            # The datetime the message was created on the conversation. This does not
            # necesarily correspond to the time the message was sent. The best field to use to
            # determine the time the end user experienced the message is `sent_at`.
            created_at: nil,
            # When the message turn ended. On user messages, the time end-of-speech was
            # detected; on assistant messages, the time the response finished. Optional on
            # message create; null while the message has not ended.
            ended_at: nil,
            metadata: nil,
            # The datetime the message was sent to the end user.
            sent_at: nil,
            # Optional tool calls made by the assistant.
            tool_calls: nil
          )
          end

          sig do
            override.returns(
              {
                role:
                  Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol,
                text: String,
                created_at: Time,
                ended_at: T.nilable(Time),
                metadata:
                  T::Hash[
                    Symbol,
                    Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::Variants
                  ],
                sent_at: Time,
                tool_calls:
                  T::Array[
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall
                  ]
              }
            )
          end
          def to_hash
          end

          # The role of the message sender.
          module Role
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::AI::Conversations::MessageListResponse::Role
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER =
              T.let(
                :user,
                Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol
              )
            ASSISTANT =
              T.let(
                :assistant,
                Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol
              )
            TOOL =
              T.let(
                :tool,
                Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::AI::Conversations::MessageListResponse::Role::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Metadata
            extend Telnyx::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  String,
                  Integer,
                  T::Boolean,
                  T::Array[
                    Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::ConversationMetadataListValue::Variants
                  ]
                )
              end

            module ConversationMetadataListValue
              extend Telnyx::Internal::Type::Union

              Variants = T.type_alias { T.any(String, Integer, T::Boolean) }

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::ConversationMetadataListValue::Variants
                  ]
                )
              end
              def self.variants
              end
            end

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::Variants
                ]
              )
            end
            def self.variants
            end

            ConversationMetadataListValueArray =
              T.let(
                Telnyx::Internal::Type::ArrayOf[
                  union:
                    Telnyx::Models::AI::Conversations::MessageListResponse::Metadata::ConversationMetadataListValue
                ],
                Telnyx::Internal::Type::Converter
              )
          end

          class ToolCall < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall,
                  Telnyx::Internal::AnyHash
                )
              end

            # Unique identifier for the tool call.
            sig { returns(String) }
            attr_accessor :id

            sig do
              returns(
                Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Function
              )
            end
            attr_reader :function

            sig do
              params(
                function:
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Function::OrHash
              ).void
            end
            attr_writer :function

            # Type of the tool call.
            sig do
              returns(
                Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                id: String,
                function:
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Function::OrHash,
                type:
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for the tool call.
              id:,
              function:,
              # Type of the tool call.
              type:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  function:
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Function,
                  type:
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            class Function < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Function,
                    Telnyx::Internal::AnyHash
                  )
                end

              # JSON-formatted arguments to pass to the function.
              sig { returns(String) }
              attr_accessor :arguments

              # Name of the function to call.
              sig { returns(String) }
              attr_accessor :name

              sig do
                params(arguments: String, name: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # JSON-formatted arguments to pass to the function.
                arguments:,
                # Name of the function to call.
                name:
              )
              end

              sig { override.returns({ arguments: String, name: String }) }
              def to_hash
              end
            end

            # Type of the tool call.
            module Type
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FUNCTION =
                T.let(
                  :function,
                  Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Models::AI::Conversations::MessageListResponse::ToolCall::Type::TaggedSymbol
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
end
