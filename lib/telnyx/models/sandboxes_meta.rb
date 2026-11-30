# frozen_string_literal: true

module Telnyx
  module Models
    class SandboxesMeta < Telnyx::Internal::Type::BaseModel
      # @!attribute page_number
      #   The page returned (1-based).
      #
      #   @return [Integer]
      required :page_number, Integer

      # @!attribute page_size
      #   Items per page.
      #
      #   @return [Integer]
      required :page_size, Integer

      # @!attribute total_pages
      #   Number of pages.
      #
      #   @return [Integer]
      required :total_pages, Integer

      # @!attribute total_results
      #   Number of items across all pages.
      #
      #   @return [Integer]
      required :total_results, Integer

      # @!method initialize(page_number:, page_size:, total_pages:, total_results:)
      #   Pagination metadata for page-number lists (`page[number]` / `page[size]`).
      #
      #   @param page_number [Integer] The page returned (1-based).
      #
      #   @param page_size [Integer] Items per page.
      #
      #   @param total_pages [Integer] Number of pages.
      #
      #   @param total_results [Integer] Number of items across all pages.
    end
  end
end
