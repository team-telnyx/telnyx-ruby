# typed: strong

module Telnyx
  module Models
    module AI
      class McpStoreFieldMapping < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::McpStoreFieldMapping, Telnyx::Internal::AnyHash)
          end

        # Dynamic variable to store the value in. Letters, digits, `.`, `_` and `-` only;
        # must not start with `telnyx_`.
        sig { returns(String) }
        attr_accessor :name

        # Name of the MCP tool whose result the field is read from.
        sig { returns(String) }
        attr_accessor :tool_name

        # Dot-separated path into the tool's JSON result. A numeric segment indexes an
        # array, e.g. `orders.0.id`.
        sig { returns(String) }
        attr_accessor :value_path

        sig do
          params(name: String, tool_name: String, value_path: String).returns(
            T.attached_class
          )
        end
        def self.new(
          # Dynamic variable to store the value in. Letters, digits, `.`, `_` and `-` only;
          # must not start with `telnyx_`.
          name:,
          # Name of the MCP tool whose result the field is read from.
          tool_name:,
          # Dot-separated path into the tool's JSON result. A numeric segment indexes an
          # array, e.g. `orders.0.id`.
          value_path:
        )
        end

        sig do
          override.returns(
            { name: String, tool_name: String, value_path: String }
          )
        end
        def to_hash
        end
      end
    end
  end
end
