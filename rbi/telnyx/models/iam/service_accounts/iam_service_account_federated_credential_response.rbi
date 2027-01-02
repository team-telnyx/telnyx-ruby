# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountFederatedCredentialResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
            )
          end
          attr_reader :data

          sig do
            params(
              data:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::OrHash
            ).void
          end
          attr_writer :data

          sig do
            params(
              data:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::OrHash
            ).returns(T.attached_class)
          end
          def self.new(data:)
          end

          sig do
            override.returns(
              {
                data:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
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
