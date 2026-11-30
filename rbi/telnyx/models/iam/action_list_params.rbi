# typed: strong

module Telnyx
  module Models
    module Iam
      class ActionListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::ActionListParams, Telnyx::Internal::AnyHash)
          end

        # Keeps the actions with an operation at exactly this path.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_path

        sig { params(filter_path: String).void }
        attr_writer :filter_path

        # Keeps the actions with an operation whose path contains this text.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_path_contains

        sig { params(filter_path_contains: String).void }
        attr_writer :filter_path_contains

        # Keeps the actions of one product.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_product_id

        sig { params(filter_product_id: String).void }
        attr_writer :filter_product_id

        # Matches the action ID, its description, or the path of an operation it covers.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_search

        sig { params(filter_search: String).void }
        attr_writer :filter_search

        # The page to return, counting from 1.
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_number

        sig { params(page_number: Integer).void }
        attr_writer :page_number

        # The number of results per page.
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        sig do
          params(
            filter_path: String,
            filter_path_contains: String,
            filter_product_id: String,
            filter_search: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Keeps the actions with an operation at exactly this path.
          filter_path: nil,
          # Keeps the actions with an operation whose path contains this text.
          filter_path_contains: nil,
          # Keeps the actions of one product.
          filter_product_id: nil,
          # Matches the action ID, its description, or the path of an operation it covers.
          filter_search: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              filter_path: String,
              filter_path_contains: String,
              filter_product_id: String,
              filter_search: String,
              page_number: Integer,
              page_size: Integer,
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
