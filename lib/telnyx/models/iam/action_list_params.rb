# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Actions#list
      class ActionListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute filter_path
        #   Keeps the actions with an operation at exactly this path.
        #
        #   @return [String, nil]
        optional :filter_path, String

        # @!attribute filter_path_contains
        #   Keeps the actions with an operation whose path contains this text.
        #
        #   @return [String, nil]
        optional :filter_path_contains, String

        # @!attribute filter_product_id
        #   Keeps the actions of one product.
        #
        #   @return [String, nil]
        optional :filter_product_id, String

        # @!attribute filter_search
        #   Matches the action ID, its description, or the path of an operation it covers.
        #
        #   @return [String, nil]
        optional :filter_search, String

        # @!attribute page_number
        #   The page to return, counting from 1.
        #
        #   @return [Integer, nil]
        optional :page_number, Integer

        # @!attribute page_size
        #   The number of results per page.
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!method initialize(filter_path: nil, filter_path_contains: nil, filter_product_id: nil, filter_search: nil, page_number: nil, page_size: nil, request_options: {})
        #   @param filter_path [String] Keeps the actions with an operation at exactly this path.
        #
        #   @param filter_path_contains [String] Keeps the actions with an operation whose path contains this text.
        #
        #   @param filter_product_id [String] Keeps the actions of one product.
        #
        #   @param filter_search [String] Matches the action ID, its description, or the path of an operation it covers.
        #
        #   @param page_number [Integer] The page to return, counting from 1.
        #
        #   @param page_size [Integer] The number of results per page.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
