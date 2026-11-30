# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      class IamPaginationMeta < Telnyx::Internal::Type::BaseModel
        # @!attribute page_number
        #   The page returned, counting from 1.
        #
        #   @return [Integer]
        required :page_number, Integer

        # @!attribute page_size
        #   The number of results per page.
        #
        #   @return [Integer]
        required :page_size, Integer

        # @!attribute total_pages
        #   The number of pages.
        #
        #   @return [Integer]
        required :total_pages, Integer

        # @!attribute total_results
        #   The number of results across all pages.
        #
        #   @return [Integer]
        required :total_results, Integer

        # @!method initialize(page_number:, page_size:, total_pages:, total_results:)
        #   @param page_number [Integer] The page returned, counting from 1.
        #
        #   @param page_size [Integer] The number of results per page.
        #
        #   @param total_pages [Integer] The number of pages.
        #
        #   @param total_results [Integer] The number of results across all pages.
      end
    end

    IamPaginationMeta = Iam::IamPaginationMeta
  end
end
