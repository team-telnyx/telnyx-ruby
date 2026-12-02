# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class StatementListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::StatementListParams,
                Telnyx::Internal::AnyHash
              )
            end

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
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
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
end
