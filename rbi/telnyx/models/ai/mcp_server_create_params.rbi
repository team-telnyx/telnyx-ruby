# typed: strong

module Telnyx
  module Models
    module AI
      class McpServerCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::McpServerCreateParams, Telnyx::Internal::AnyHash)
          end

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

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig do
          params(
            name: String,
            type: String,
            url: String,
            allowed_tools: T.nilable(T::Array[String]),
            api_key_ref: T.nilable(String),
            store_fields_as_variables:
              T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping::OrHash]),
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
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
          store_fields_as_variables: nil,
          idempotency_key: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              type: String,
              url: String,
              allowed_tools: T.nilable(T::Array[String]),
              api_key_ref: T.nilable(String),
              store_fields_as_variables:
                T.nilable(T::Array[Telnyx::AI::McpStoreFieldMapping]),
              idempotency_key: String,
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
