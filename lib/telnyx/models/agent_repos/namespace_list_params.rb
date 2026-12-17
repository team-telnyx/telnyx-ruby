# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Namespaces#list
      class NamespaceListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute cursor
        #   the next_cursor of a previous page; absent for the first page
        #
        #   @return [String, nil]
        optional :cursor, String

        # @!attribute limit
        #   page size, an integer from 1 to 200; the default is 50
        #
        #   @return [Integer, nil]
        optional :limit, Integer

        # @!method initialize(cursor: nil, limit: nil, request_options: {})
        #   @param cursor [String] the next_cursor of a previous page; absent for the first page
        #
        #   @param limit [Integer] page size, an integer from 1 to 200; the default is 50
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
