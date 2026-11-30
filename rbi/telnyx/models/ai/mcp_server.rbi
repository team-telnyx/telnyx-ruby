# typed: strong

module Telnyx
  module Models
    module AI
      class McpServer < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::McpServer, Telnyx::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(String) }
        attr_accessor :name

        sig { returns(String) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :url

        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :allowed_tools

        sig { returns(T.nilable(String)) }
        attr_accessor :api_key_ref

        # Store fields of this server's tool results as dynamic variables, like a webhook
        # tool's `store_fields_as_variables`. Each entry names the MCP tool, the dynamic
        # variable, and a dot-separated path into the tool's JSON result (read from its
        # text content). A missing path or a non-JSON result leaves the variable unset;
        # the tool result the assistant receives is unchanged. Variable names starting
        # with `telnyx_` are reserved. Applies to voice conversations.
        sig { returns(T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping])) }
        attr_accessor :store_fields_as_variables

        sig do
          params(
            id: String,
            created_at: Time,
            name: String,
            type: String,
            url: String,
            allowed_tools: T.nilable(T::Array[String]),
            api_key_ref: T.nilable(String),
            store_fields_as_variables:
              T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping::OrHash])
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          created_at:,
          name:,
          type:,
          url:,
          allowed_tools: nil,
          api_key_ref: nil,
          # Store fields of this server's tool results as dynamic variables, like a webhook
          # tool's `store_fields_as_variables`. Each entry names the MCP tool, the dynamic
          # variable, and a dot-separated path into the tool's JSON result (read from its
          # text content). A missing path or a non-JSON result leaves the variable unset;
          # the tool result the assistant receives is unchanged. Variable names starting
          # with `telnyx_` are reserved. Applies to voice conversations.
          store_fields_as_variables: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              name: String,
              type: String,
              url: String,
              allowed_tools: T.nilable(T::Array[String]),
              api_key_ref: T.nilable(String),
              store_fields_as_variables:
                T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping])
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
