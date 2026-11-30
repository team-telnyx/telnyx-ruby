# typed: strong

module Telnyx
  module Models
    class SandboxesMeta < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::SandboxesMeta, Telnyx::Internal::AnyHash) }

      # The page returned (1-based).
      sig { returns(Integer) }
      attr_accessor :page_number

      # Items per page.
      sig { returns(Integer) }
      attr_accessor :page_size

      # Number of pages.
      sig { returns(Integer) }
      attr_accessor :total_pages

      # Number of items across all pages.
      sig { returns(Integer) }
      attr_accessor :total_results

      # Pagination metadata for page-number lists (`page[number]` / `page[size]`).
      sig do
        params(
          page_number: Integer,
          page_size: Integer,
          total_pages: Integer,
          total_results: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # The page returned (1-based).
        page_number:,
        # Items per page.
        page_size:,
        # Number of pages.
        total_pages:,
        # Number of items across all pages.
        total_results:
      )
      end

      sig do
        override.returns(
          {
            page_number: Integer,
            page_size: Integer,
            total_pages: Integer,
            total_results: Integer
          }
        )
      end
      def to_hash
      end
    end
  end
end
