# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountFederatedCredentialGitHubParams < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams,
                Telnyx::Internal::AnyHash
              )
            end

          # The name of the GitHub user or organization that owns the repository, compared
          # without regard to case.
          sig { returns(String) }
          attr_accessor :owner

          # The repository's name, without the owner, compared without regard to case.
          sig { returns(String) }
          attr_accessor :repository

          # The Git ref the workflow must run on, such as `refs/heads/main`. Leave it out
          # for any ref.
          sig { returns(T.nilable(String)) }
          attr_accessor :ref

          # The GitHub Actions workflow runs a federated credential of type `github` names.
          sig do
            params(
              owner: String,
              repository: String,
              ref: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The name of the GitHub user or organization that owns the repository, compared
            # without regard to case.
            owner:,
            # The repository's name, without the owner, compared without regard to case.
            repository:,
            # The Git ref the workflow must run on, such as `refs/heads/main`. Leave it out
            # for any ref.
            ref: nil
          )
          end

          sig do
            override.returns(
              { owner: String, repository: String, ref: T.nilable(String) }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
