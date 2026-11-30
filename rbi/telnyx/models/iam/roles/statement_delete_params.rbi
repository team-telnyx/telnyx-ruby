# typed: strong

module Telnyx
  module Models
    module Iam
      module Roles
        class StatementDeleteParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Roles::StatementDeleteParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :role_id

          sig { returns(String) }
          attr_accessor :statement_id

          sig do
            params(
              role_id: String,
              statement_id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(role_id:, statement_id:, request_options: {})
          end

          sig do
            override.returns(
              {
                role_id: String,
                statement_id: String,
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
