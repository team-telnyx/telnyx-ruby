# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountFederatedCredentialGitHubParams < Telnyx::Internal::Type::BaseModel
          # @!attribute owner
          #   The name of the GitHub user or organization that owns the repository, compared
          #   without regard to case.
          #
          #   @return [String]
          required :owner, String

          # @!attribute repository
          #   The repository's name, without the owner, compared without regard to case.
          #
          #   @return [String]
          required :repository, String

          # @!attribute ref
          #   The Git ref the workflow must run on, such as `refs/heads/main`. Leave it out
          #   for any ref.
          #
          #   @return [String, nil]
          optional :ref, String, nil?: true

          # @!method initialize(owner:, repository:, ref: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams}
          #   for more details.
          #
          #   The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          #   @param owner [String] The name of the GitHub user or organization that owns the repository, compared w
          #
          #   @param repository [String] The repository's name, without the owner, compared without regard to case.
          #
          #   @param ref [String, nil] The Git ref the workflow must run on, such as `refs/heads/main`. Leave it out fo
        end
      end
    end
  end
end
