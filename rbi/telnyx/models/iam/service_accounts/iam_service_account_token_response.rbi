# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountTokenResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::Iam::ServiceAccounts::IamServiceAccountToken) }
          attr_reader :data

          sig do
            params(
              data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::OrHash
            ).void
          end
          attr_writer :data

          sig do
            params(
              data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::OrHash
            ).returns(T.attached_class)
          end
          def self.new(data:)
          end

          sig do
            override.returns(
              { data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
