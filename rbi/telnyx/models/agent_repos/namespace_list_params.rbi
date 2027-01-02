# typed: strong

module Telnyx
  module Models
    module AgentRepos
      class NamespaceListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentRepos::NamespaceListParams,
              Telnyx::Internal::AnyHash
            )
          end

        # the next_cursor of a previous page; absent for the first page
        sig { returns(T.nilable(String)) }
        attr_reader :cursor

        sig { params(cursor: String).void }
        attr_writer :cursor

        # page size, an integer from 1 to 200; the default is 50
        sig { returns(T.nilable(Integer)) }
        attr_reader :limit

        sig { params(limit: Integer).void }
        attr_writer :limit

        sig do
          params(
            cursor: String,
            limit: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # the next_cursor of a previous page; absent for the first page
          cursor: nil,
          # page size, an integer from 1 to 200; the default is 50
          limit: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              cursor: String,
              limit: Integer,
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
