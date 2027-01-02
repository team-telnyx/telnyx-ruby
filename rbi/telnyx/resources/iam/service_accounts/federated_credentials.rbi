# typed: strong

module Telnyx
  module Resources
    class Iam
      class ServiceAccounts
        # Which workloads outside Telnyx, such as a GitHub Actions workflow, act as a
        # service account with the token their own platform signs.
        class FederatedCredentials
          # Adds a federated credential to an active service account. A federated credential
          # names GitHub Actions workflow runs of a repository. A token GitHub signs for one
          # of those runs then authenticates as the service account, when its audience is
          # `https://api.telnyx.com/v2/iam/service_accounts/{id}`, so the workload stores no
          # Telnyx credential.
          #
          # This endpoint takes an API key or a Mission Control Portal session, not an OAuth
          # access token.
          #
          # Its action is `service_accounts.update`. The organization owner can always call
          # this endpoint. Once the organization has enabled IAM, so can a user whose roles
          # allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              params:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams::OrHash,
              type:
                Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse
            )
          end
          def create(
            # The service account's ID.
            id,
            # The GitHub Actions workflow runs a federated credential of type `github` names.
            params:,
            # The platform that signs the workloads' tokens.
            type:,
            request_options: {}
          )
          end

          # Lists a service account's federated credentials.
          #
          # Its action is `service_accounts.read`. The organization owner can always call
          # this endpoint. Once the organization has enabled IAM, so can a user whose roles
          # allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
              ]
            )
          end
          def list(
            # The service account's ID.
            id,
            # The page to return, counting from 1.
            page_number: nil,
            # The number of results per page.
            page_size: nil,
            request_options: {}
          )
          end

          # Deletes a federated credential. Tokens of the workloads it named no longer
          # authenticate as the service account, unless another of its federated credentials
          # names them.
          #
          # Its action is `service_accounts.update`. The organization owner can always call
          # this endpoint. Once the organization has enabled IAM, so can a user whose roles
          # allow the action. Service account tokens get `403`.
          sig do
            params(
              credential_id: String,
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse
            )
          end
          def delete(
            # The federated credential's ID.
            credential_id,
            # The service account's ID.
            id:,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Telnyx::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
