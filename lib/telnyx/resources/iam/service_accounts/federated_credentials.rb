# frozen_string_literal: true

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
          #
          # @overload create(id, params:, type:, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param params [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams] The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          # @param type [Symbol, Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type] The platform that signs the workloads' tokens.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialCreateParams
          def create(id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["iam/service_accounts/%1$s/federated_credentials", id],
              body: parsed,
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse,
              options: options
            )
          end

          # Lists a service account's federated credentials.
          #
          # Its action is `service_accounts.read`. The organization owner can always call
          # this endpoint. Once the organization has enabled IAM, so can a user whose roles
          # allow the action. Service account tokens get `403`.
          #
          # @overload list(id, page_number: nil, page_size: nil, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param page_number [Integer] The page to return, counting from 1.
          #
          # @param page_size [Integer] The number of results per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential>]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialListParams
          def list(id, params = {})
            parsed, options = Telnyx::Iam::ServiceAccounts::FederatedCredentialListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["iam/service_accounts/%1$s/federated_credentials", id],
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential,
              options: options
            )
          end

          # Deletes a federated credential. Tokens of the workloads it named no longer
          # authenticate as the service account, unless another of its federated credentials
          # names them.
          #
          # Its action is `service_accounts.update`. The organization owner can always call
          # this endpoint. Once the organization has enabled IAM, so can a user whose roles
          # allow the action. Service account tokens get `403`.
          #
          # @overload delete(credential_id, id:, request_options: {})
          #
          # @param credential_id [String] The federated credential's ID.
          #
          # @param id [String] The service account's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialDeleteParams
          def delete(credential_id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::FederatedCredentialDeleteParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["iam/service_accounts/%1$s/federated_credentials/%2$s", id, credential_id],
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse,
              options: options
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
