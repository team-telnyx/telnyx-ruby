# typed: strong

module Telnyx
  module Models
    module Iam
      module Roles
        class IamRoleStatementResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Roles::IamRoleStatementResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::Iam::Roles::IamRoleStatement) }
          attr_reader :data

          sig do
            params(data: Telnyx::Iam::Roles::IamRoleStatement::OrHash).void
          end
          attr_writer :data

          sig do
            params(data: Telnyx::Iam::Roles::IamRoleStatement::OrHash).returns(
              T.attached_class
            )
          end
          def self.new(data:)
          end

          sig do
            override.returns({ data: Telnyx::Iam::Roles::IamRoleStatement })
          end
          def to_hash
          end
        end
      end
    end
  end
end
