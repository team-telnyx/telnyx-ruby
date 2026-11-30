# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class McpStoreFieldMapping < Telnyx::Internal::Type::BaseModel
        # @!attribute name
        #   Dynamic variable to store the value in. Letters, digits, `.`, `_` and `-` only;
        #   must not start with `telnyx_`.
        #
        #   @return [String]
        required :name, String

        # @!attribute tool_name
        #   Name of the MCP tool whose result the field is read from.
        #
        #   @return [String]
        required :tool_name, String

        # @!attribute value_path
        #   Dot-separated path into the tool's JSON result. A numeric segment indexes an
        #   array, e.g. `orders.0.id`.
        #
        #   @return [String]
        required :value_path, String

        # @!method initialize(name:, tool_name:, value_path:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::McpStoreFieldMapping} for more details.
        #
        #   @param name [String] Dynamic variable to store the value in. Letters, digits, `.`, `_` and `-` only;
        #
        #   @param tool_name [String] Name of the MCP tool whose result the field is read from.
        #
        #   @param value_path [String] Dot-separated path into the tool's JSON result. A numeric segment indexes an arr
      end
    end
  end
end
