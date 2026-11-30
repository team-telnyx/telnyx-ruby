# typed: strong

module Telnyx
  module Models
    module AI
      class McpServerUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::McpServerUpdateParams, Telnyx::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :mcp_server_id

        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :allowed_tools

        sig { returns(T.nilable(String)) }
        attr_accessor :api_key_ref

        sig { returns(T.nilable(Time)) }
        attr_reader :created_at

        sig { params(created_at: Time).void }
        attr_writer :created_at

        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Store fields of this server's tool results as dynamic variables, like a webhook
        # tool's `store_fields_as_variables`. Each entry names the MCP tool, the dynamic
        # variable, and a dot-separated path into the tool's JSON result (read from its
        # text content). A missing path or a non-JSON result leaves the variable unset;
        # the tool result the assistant receives is unchanged. Variable names starting
        # with `telnyx_` are reserved. Applies to voice conversations.
        sig { returns(T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping])) }
        attr_accessor :store_fields_as_variables

        sig { returns(T.nilable(String)) }
        attr_reader :type

        sig { params(type: String).void }
        attr_writer :type

        sig { returns(T.nilable(String)) }
        attr_reader :url

        sig { params(url: String).void }
        attr_writer :url

        sig do
          params(
            mcp_server_id: String,
            id: String,
            allowed_tools: T.nilable(T::Array[String]),
            api_key_ref: T.nilable(String),
            created_at: Time,
            name: String,
            store_fields_as_variables:
              T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping::OrHash]),
            type: String,
            url: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          mcp_server_id:,
          id: nil,
          allowed_tools: nil,
          api_key_ref: nil,
          created_at: nil,
          name: nil,
          # Store fields of this server's tool results as dynamic variables, like a webhook
          # tool's `store_fields_as_variables`. Each entry names the MCP tool, the dynamic
          # variable, and a dot-separated path into the tool's JSON result (read from its
          # text content). A missing path or a non-JSON result leaves the variable unset;
          # the tool result the assistant receives is unchanged. Variable names starting
          # with `telnyx_` are reserved. Applies to voice conversations.
          store_fields_as_variables: nil,
          type: nil,
          url: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              mcp_server_id: String,
              id: String,
              allowed_tools: T.nilable(T::Array[String]),
              api_key_ref: T.nilable(String),
              created_at: Time,
              name: String,
              store_fields_as_variables:
                T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping]),
              type: String,
              url: String,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
