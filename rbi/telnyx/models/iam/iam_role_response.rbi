# typed: strong

module Telnyx
  module Models
    IamRoleResponse = Iam::IamRoleResponse

    module Iam
      class IamRoleResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamRoleResponse, Telnyx::Internal::AnyHash)
          end

        sig { returns(Telnyx::Iam::IamRole) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamRole::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamRole::OrHash).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamRole }) }
        def to_hash
        end
      end
    end
  end
end
