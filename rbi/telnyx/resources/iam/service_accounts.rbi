# typed: strong

module Telnyx
  module Resources
    class Iam
      # Principals for workloads, such as servers, pipelines, and integrations.
      class ServiceAccounts
        # Principals for workloads, such as servers, pipelines, and integrations.
        sig { returns(Telnyx::Resources::Iam::ServiceAccounts::Actions) }
        attr_reader :actions

        # The credentials a service account authenticates with.
        sig { returns(Telnyx::Resources::Iam::ServiceAccounts::Tokens) }
        attr_reader :tokens

        # Which workloads outside Telnyx, such as a GitHub Actions workflow, act as a
        # service account with the token their own platform signs.
        sig do
          returns(Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials)
        end
        attr_reader :federated_credentials

        # Creates a service account, a principal for a workload such as a server, a
        # pipeline, or an integration. It starts `active` and authenticates with tokens of
        # its own, created at `POST /v2/iam/service_accounts/{id}/tokens`. Give it roles
        # with `POST /v2/iam/grants`.
        #
        # Its action is `service_accounts.create`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        sig do
          params(
            name: String,
            description: T.nilable(String),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamServiceAccountResponse)
        end
        def create(
          # The service account's name, unique among the organization's service accounts.
          name:,
          # What the service account is for.
          description: nil,
          request_options: {}
        )
        end

        # Returns one of the organization's service accounts.
        #
        # Its action is `service_accounts.read`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamServiceAccountResponse)
        end
        def retrieve(
          # The service account's ID.
          id,
          request_options: {}
        )
        end

        # Changes a service account's name, its description, or both. A field left out
        # keeps its value.
        #
        # Its action is `service_accounts.update`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            description: T.nilable(String),
            name: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamServiceAccountResponse)
        end
        def update(
          # The service account's ID.
          id,
          # What the service account is for.
          description: nil,
          # The service account's name, unique among the organization's service accounts.
          name: nil,
          request_options: {}
        )
        end

        # Lists the organization's service accounts, newest first. Deleted service
        # accounts are not listed.
        #
        # Its action is `service_accounts.read`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        sig do
          params(
            filter_name_contains: String,
            filter_status:
              T::Array[
                Telnyx::Iam::ServiceAccountListParams::FilterStatus::OrSymbol
              ],
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[
              Telnyx::Iam::IamServiceAccount
            ]
          )
        end
        def list(
          # Keeps the service accounts whose name contains this text, without regard to
          # case.
          filter_name_contains: nil,
          # Keeps the service accounts with these statuses. One value, or several separated
          # by commas.
          filter_status: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        # Deletes a service account and every token it holds. A deleted service account is
        # no longer listed, and its tokens no longer authenticate.
        #
        # Its action is `service_accounts.delete`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamServiceAccountResponse)
        end
        def delete(
          # The service account's ID.
          id,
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
