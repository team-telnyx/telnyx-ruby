# typed: strong

module Telnyx
  module Models
    IamServiceAccountResponse = Iam::IamServiceAccountResponse

    module Iam
      class IamServiceAccountResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Iam::IamServiceAccountResponse,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(Telnyx::Iam::IamServiceAccount) }
        attr_reader :data

        sig { params(data: Telnyx::Iam::IamServiceAccount::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::Iam::IamServiceAccount::OrHash).returns(
            T.attached_class
          )
        end
        def self.new(data:)
        end

        sig { override.returns({ data: Telnyx::Iam::IamServiceAccount }) }
        def to_hash
        end
      end
    end
  end
end
