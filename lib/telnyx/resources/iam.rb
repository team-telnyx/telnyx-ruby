# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # The catalog of actions that routes declare and statements allow or deny.
      # @return [Telnyx::Resources::Iam::Actions]
      attr_reader :actions

      # The API keys of every user of the organization, the owner's included.
      # @return [Telnyx::Resources::Iam::APIKeys]
      attr_reader :api_keys

      # Which users and service accounts hold which roles.
      # @return [Telnyx::Resources::Iam::Grants]
      attr_reader :grants

      # Named sets of statements that the organization gives to users and service
      # accounts with grants.
      # @return [Telnyx::Resources::Iam::Roles]
      attr_reader :roles

      # Principals for workloads, such as servers, pipelines, and integrations.
      # @return [Telnyx::Resources::Iam::ServiceAccounts]
      attr_reader :service_accounts

      # Whether the organization has enabled IAM.
      # @return [Telnyx::Resources::Iam::Settings]
      attr_reader :settings

      # Statements on the whole organization that every request must pass while IAM is
      # enabled, the owner's included.
      # @return [Telnyx::Resources::Iam::Guardrail]
      attr_reader :guardrail

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IamExplainParams} for more details.
      #
      # Returns what IAM decides for one action and one user or service account of the
      # organization, from the principal's current grants, with the roles behind the
      # decision. Nothing is changed.
      #
      # The action is an exact action ID, and a wildcard or an unknown action answers
      # `422`. Explain decides for the principal, not for a credential, so it does not
      # apply an API key's scope. While the organization has enabled IAM, explain
      # applies the organization's guardrail, to the owner too. For a user other than
      # the owner and one of the seven actions a signed-in user always keeps, it answers
      # `allow` whether or not IAM is enabled. Explain does not check that the principal
      # exists, so an unknown ID is decided like a principal without grants.
      #
      # Its action is `iam.explain`. The organization owner can always call this
      # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
      # the action. Service account tokens get `403`.
      #
      # @overload explain(action:, auth_method:, principal_id:, principal_type:, ip: nil, request_options: {})
      #
      # @param action [String] An exact action ID from the catalog. A wildcard is refused.
      #
      # @param auth_method [Symbol, Telnyx::Models::IamExplainParams::AuthMethod] Authentication method of the hypothetical request. Actual API-key scopes are not
      #
      # @param principal_id [String] The ID of the user or service account to decide for.
      #
      # @param principal_type [Symbol, Telnyx::Models::IamExplainParams::PrincipalType] Whether the principal is a user or a service account.
      #
      # @param ip [String, nil] The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without it
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IamExplainResponse]
      #
      # @see Telnyx::Models::IamExplainParams
      def explain(params)
        parsed, options = Telnyx::IamExplainParams.dump_request(params)
        @client.request(
          method: :post,
          path: "iam/explain",
          body: parsed,
          model: Telnyx::Models::IamExplainResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IamRetrieveAccessLogsParams} for more details.
      #
      # Lists the organization's requests that IAM allowed or denied, oldest first, with
      # the action each needed, the decision, the reason, and the roles behind it.
      # Requests IAM does not decide are not listed. The organization owner's requests
      # appear only when IAM refuses them, and an organization that has not enabled IAM
      # has entries only for the seven actions a signed-in user always keeps, apart from
      # requests sent into it from a manager organization.
      #
      # A request sent into a managed organization with `X-Managed-Account-Id` is
      # decided for its sender but listed in the managed organization's access logs,
      # with the managed organization's ID as `user_id`. For such a request, the
      # sender's organization lists only a refused `managed_account.impersonate`.
      #
      # The time range runs from `start_time` to `end_time` and spans at most 14 days.
      # `end_time` defaults to now, and `start_time` to 14 days before `end_time`. Pages
      # hold up to 500 entries, 249 by default. Pass `metadata.cursors.after` as
      # `page[after]` to get the next page.
      #
      # Its action is `iam_access_logs.read`. The organization owner can always call
      # this endpoint. Once the organization has enabled IAM, so can a user whose roles
      # allow the action. Service account tokens get `403`.
      #
      # @overload retrieve_access_logs(end_time: nil, filter_action: nil, filter_cred_id: nil, filter_decision_reason: nil, filter_decision: nil, filter_request_id: nil, filter_role_id: nil, filter_service_account_id: nil, filter_user_id: nil, page_after: nil, page_size: nil, start_time: nil, request_options: {})
      #
      # @param end_time [Time] The end of the time range, in ISO 8601. Defaults to now.
      #
      # @param filter_action [Array<String>] Keeps the entries for these actions. One value, or several separated by commas.
      #
      # @param filter_cred_id [Array<String>] Keeps the requests made with these credentials, such as an API key ID. One value
      #
      # @param filter_decision_reason [Array<String>] Keeps the entries with these reasons. One value, or several separated by commas.
      #
      # @param filter_decision [Symbol, Telnyx::Models::IamRetrieveAccessLogsParams::FilterDecision] Keeps the allowed or the refused requests.
      #
      # @param filter_request_id [Array<String>] Keeps the entries of these requests. One value, or several separated by commas.
      #
      # @param filter_role_id [Array<String>] Keeps the entries where these roles allowed or denied the request. One value, or
      #
      # @param filter_service_account_id [Array<String>] Keeps the requests of these service accounts. One value, or several separated by
      #
      # @param filter_user_id [Array<String>] Keeps the requests of these users. One value, or several separated by commas.
      #
      # @param page_after [String] The cursor of the next page, from `metadata.cursors.after`.
      #
      # @param page_size [Integer] The number of entries per page.
      #
      # @param start_time [Time] The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IamRetrieveAccessLogsResponse]
      #
      # @see Telnyx::Models::IamRetrieveAccessLogsParams
      def retrieve_access_logs(params = {})
        parsed, options = Telnyx::IamRetrieveAccessLogsParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "iam/access_logs",
          query: query.transform_keys(
            filter_action: "filter[action]",
            filter_cred_id: "filter[cred_id]",
            filter_decision_reason: "filter[decision_reason]",
            filter_decision: "filter[decision]",
            filter_request_id: "filter[request_id]",
            filter_role_id: "filter[role_id]",
            filter_service_account_id: "filter[service_account_id]",
            filter_user_id: "filter[user_id]",
            page_after: "page[after]",
            page_size: "page[size]"
          ),
          model: Telnyx::Models::IamRetrieveAccessLogsResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IamSimulateParams} for more details.
      #
      # Decides a list of requests for a user or a service account as if it held exactly
      # the given roles instead of its current grants, whether or not the organization
      # has enabled IAM. Nothing is changed, so this is how a role is tested before it
      # is granted. One decision comes back per request, in the same order.
      #
      # A simulate names 1 to 10 roles of the organization and 1 to 50 requests, each an
      # exact action ID. A role of another organization, a wildcard, or an unknown
      # action answers `422`. Simulate decides from the given roles only, so it applies
      # neither an API key's scope nor the actions a signed-in user always keeps. It
      # applies the organization's guardrail whether or not IAM is enabled, to the owner
      # too. The organization owner holds no roles, so the given roles do not change the
      # owner's decisions.
      #
      # Its action is `iam.simulate`. The organization owner can always call this
      # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
      # the action. Service account tokens get `403`.
      #
      # @overload simulate(principal_id:, principal_type:, requests:, with_role_ids:, request_options: {})
      #
      # @param principal_id [String] The ID of the user or service account to decide for.
      #
      # @param principal_type [Symbol, Telnyx::Models::IamSimulateParams::PrincipalType] Whether the principal is a user or a service account.
      #
      # @param requests [Array<Telnyx::Models::IamSimulateParams::Request>] The requests to decide.
      #
      # @param with_role_ids [Array<String>] The roles of the organization to decide with, in place of the principal's grants
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IamSimulateResponse]
      #
      # @see Telnyx::Models::IamSimulateParams
      def simulate(params)
        parsed, options = Telnyx::IamSimulateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "iam/simulate",
          body: parsed,
          model: Telnyx::Models::IamSimulateResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @actions = Telnyx::Resources::Iam::Actions.new(client: client)
        @api_keys = Telnyx::Resources::Iam::APIKeys.new(client: client)
        @grants = Telnyx::Resources::Iam::Grants.new(client: client)
        @roles = Telnyx::Resources::Iam::Roles.new(client: client)
        @service_accounts = Telnyx::Resources::Iam::ServiceAccounts.new(client: client)
        @settings = Telnyx::Resources::Iam::Settings.new(client: client)
        @guardrail = Telnyx::Resources::Iam::Guardrail.new(client: client)
      end
    end
  end
end
