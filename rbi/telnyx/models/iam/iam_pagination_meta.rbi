# typed: strong

module Telnyx
  module Models
    IamPaginationMeta = Iam::IamPaginationMeta

    module Iam
      class IamPaginationMeta < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamPaginationMeta, Telnyx::Internal::AnyHash)
          end

        # The page returned, counting from 1.
        sig { returns(Integer) }
        attr_accessor :page_number

        # The number of results per page.
        sig { returns(Integer) }
        attr_accessor :page_size

        # The number of pages.
        sig { returns(Integer) }
        attr_accessor :total_pages

        # The number of results across all pages.
        sig { returns(Integer) }
        attr_accessor :total_results

        sig do
          params(
            page_number: Integer,
            page_size: Integer,
            total_pages: Integer,
            total_results: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          # The page returned, counting from 1.
          page_number:,
          # The number of results per page.
          page_size:,
          # The number of pages.
          total_pages:,
          # The number of results across all pages.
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
end
