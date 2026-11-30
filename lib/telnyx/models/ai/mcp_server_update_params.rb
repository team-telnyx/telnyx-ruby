# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::McpServers#update
      class McpServerUpdateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute mcp_server_id
        #
        #   @return [String]
        required :mcp_server_id, String

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute allowed_tools
        #
        #   @return [Array<String>, nil]
        optional :allowed_tools, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute api_key_ref
        #
        #   @return [String, nil]
        optional :api_key_ref, String, nil?: true

        # @!attribute created_at
        #
        #   @return [Time, nil]
        optional :created_at, Time

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute store_fields_as_variables
        #   Store fields of this server's tool results as dynamic variables, like a webhook
        #   tool's `store_fields_as_variables`. Each entry names the MCP tool, the dynamic
        #   variable, and a dot-separated path into the tool's JSON result (read from its
        #   text content). A missing path or a non-JSON result leaves the variable unset;
        #   the tool result the assistant receives is unchanged. Variable names starting
        #   with `telnyx_` are reserved. Applies to voice conversations.
        #
        #   @return [Array<Telnyx::Models::AI::McpStoreFieldMapping>, nil]
        optional :store_fields_as_variables,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::McpStoreFieldMapping] },
                 nil?: true

        # @!attribute type
        #
        #   @return [String, nil]
        optional :type, String

        # @!attribute url
        #
        #   @return [String, nil]
        optional :url, String

        # @!method initialize(mcp_server_id:, id: nil, allowed_tools: nil, api_key_ref: nil, created_at: nil, name: nil, store_fields_as_variables: nil, type: nil, url: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::McpServerUpdateParams} for more details.
        #
        #   @param mcp_server_id [String]
        #
        #   @param id [String]
        #
        #   @param allowed_tools [Array<String>, nil]
        #
        #   @param api_key_ref [String, nil]
        #
        #   @param created_at [Time]
        #
        #   @param name [String]
        #
        #   @param store_fields_as_variables [Array<Telnyx::Models::AI::McpStoreFieldMapping>, nil] Store fields of this server's tool results as dynamic variables, like a webhook
        #
        #   @param type [String]
        #
        #   @param url [String]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
