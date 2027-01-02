# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Principals for workloads, such as servers, pipelines, and integrations.
      class ServiceAccounts
        # Principals for workloads, such as servers, pipelines, and integrations.
        # @return [Telnyx::Resources::Iam::ServiceAccounts::Actions]
        attr_reader :actions

        # The credentials a service account authenticates with.
        # @return [Telnyx::Resources::Iam::ServiceAccounts::Tokens]
        attr_reader :tokens

        # Which workloads outside Telnyx, such as a GitHub Actions workflow, act as a
        # service account with the token their own platform signs.
        # @return [Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials]
        attr_reader :federated_credentials

        # Creates a service account, a principal for a workload such as a server, a
        # pipeline, or an integration. It starts `active` and authenticates with tokens of
        # its own, created at `POST /v2/iam/service_accounts/{id}/tokens`. Give it roles
        # with `POST /v2/iam/grants`.
        #
        # Its action is `service_accounts.create`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        #
        # @overload create(name:, description: nil, request_options: {})
        #
        # @param name [String] The service account's name, unique among the organization's service accounts.
        #
        # @param description [String, nil] What the service account is for.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
        #
        # @see Telnyx::Models::Iam::ServiceAccountCreateParams
        def create(params)
          parsed, options = Telnyx::Iam::ServiceAccountCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "iam/service_accounts",
            body: parsed,
            model: Telnyx::Iam::IamServiceAccountResponse,
            options: options
          )
        end

        # Returns one of the organization's service accounts.
        #
        # Its action is `service_accounts.read`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        #
        # @overload retrieve(id, request_options: {})
        #
        # @param id [String] The service account's ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
        #
        # @see Telnyx::Models::Iam::ServiceAccountRetrieveParams
        def retrieve(id, params = {})
          @client.request(
            method: :get,
            path: ["iam/service_accounts/%1$s", id],
            model: Telnyx::Iam::IamServiceAccountResponse,
            options: params[:request_options]
          )
        end

        # Changes a service account's name, its description, or both. A field left out
        # keeps its value.
        #
        # Its action is `service_accounts.update`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        #
        # @overload update(id, description: nil, name: nil, request_options: {})
        #
        # @param id [String] The service account's ID.
        #
        # @param description [String, nil] What the service account is for.
        #
        # @param name [String] The service account's name, unique among the organization's service accounts.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
        #
        # @see Telnyx::Models::Iam::ServiceAccountUpdateParams
        def update(id, params = {})
          parsed, options = Telnyx::Iam::ServiceAccountUpdateParams.dump_request(params)
          @client.request(
            method: :patch,
            path: ["iam/service_accounts/%1$s", id],
            body: parsed,
            model: Telnyx::Iam::IamServiceAccountResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::Iam::ServiceAccountListParams} for more details.
        #
        # Lists the organization's service accounts, newest first. Deleted service
        # accounts are not listed.
        #
        # Its action is `service_accounts.read`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        #
        # @overload list(filter_name_contains: nil, filter_status: nil, page_number: nil, page_size: nil, request_options: {})
        #
        # @param filter_name_contains [String] Keeps the service accounts whose name contains this text, without regard to case
        #
        # @param filter_status [Array<Symbol, Telnyx::Models::Iam::ServiceAccountListParams::FilterStatus>] Keeps the service accounts with these statuses. One value, or several separated
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] The number of results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::IamServiceAccount>]
        #
        # @see Telnyx::Models::Iam::ServiceAccountListParams
        def list(params = {})
          parsed, options = Telnyx::Iam::ServiceAccountListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "iam/service_accounts",
            query: query.transform_keys(
              filter_name_contains: "filter[name][contains]",
              filter_status: "filter[status]",
              page_number: "page[number]",
              page_size: "page[size]"
            ),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Iam::IamServiceAccount,
            options: options
          )
        end

        # Deletes a service account and every token it holds. A deleted service account is
        # no longer listed, and its tokens no longer authenticate.
        #
        # Its action is `service_accounts.delete`. The organization owner can always call
        # this endpoint. Once the organization has enabled IAM, so can a user whose roles
        # allow the action. Service account tokens get `403`.
        #
        # @overload delete(id, request_options: {})
        #
        # @param id [String] The service account's ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
        #
        # @see Telnyx::Models::Iam::ServiceAccountDeleteParams
        def delete(id, params = {})
          @client.request(
            method: :delete,
            path: ["iam/service_accounts/%1$s", id],
            model: Telnyx::Iam::IamServiceAccountResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @actions = Telnyx::Resources::Iam::ServiceAccounts::Actions.new(client: client)
          @tokens = Telnyx::Resources::Iam::ServiceAccounts::Tokens.new(client: client)
          @federated_credentials =
            Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials.new(client: client)
        end
      end
    end
  end
end
