# typed: strong

module Telnyx
  module Resources
    class Iam
      # The catalog of actions that routes declare and statements allow or deny.
      sig { returns(Telnyx::Resources::Iam::Actions) }
      attr_reader :actions

      # The API keys of every user of the organization, the owner's included.
      sig { returns(Telnyx::Resources::Iam::APIKeys) }
      attr_reader :api_keys

      # Which users and service accounts hold which roles.
      sig { returns(Telnyx::Resources::Iam::Grants) }
      attr_reader :grants

      # Named sets of statements that the organization gives to users and service
      # accounts with grants.
      sig { returns(Telnyx::Resources::Iam::Roles) }
      attr_reader :roles

      # Principals for workloads, such as servers, pipelines, and integrations.
      sig { returns(Telnyx::Resources::Iam::ServiceAccounts) }
      attr_reader :service_accounts

      # Whether the organization has enabled IAM.
      sig { returns(Telnyx::Resources::Iam::Settings) }
      attr_reader :settings

      # Statements on the whole organization that every request must pass while IAM is
      # enabled, the owner's included.
      sig { returns(Telnyx::Resources::Iam::Guardrail) }
      attr_reader :guardrail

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
      sig do
        params(
          action: String,
          auth_method: Telnyx::IamExplainParams::AuthMethod::OrSymbol,
          principal_id: String,
          principal_type: Telnyx::IamExplainParams::PrincipalType::OrSymbol,
          ip: T.nilable(String),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::IamExplainResponse)
      end
      def explain(
        # An exact action ID from the catalog. A wildcard is refused.
        action:,
        # Authentication method of the hypothetical request. Actual API-key scopes are not
        # evaluated.
        auth_method:,
        # The ID of the user or service account to decide for.
        principal_id:,
        # Whether the principal is a user or a service account.
        principal_type:,
        # The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
        # it, a matching statement with an IP condition counts as a deny.
        ip: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          end_time: Time,
          filter_action: T::Array[String],
          filter_cred_id: T::Array[String],
          filter_decision_reason: T::Array[String],
          filter_decision:
            Telnyx::IamRetrieveAccessLogsParams::FilterDecision::OrSymbol,
          filter_request_id: T::Array[String],
          filter_role_id: T::Array[String],
          filter_service_account_id: T::Array[String],
          filter_user_id: T::Array[String],
          page_after: String,
          page_size: Integer,
          start_time: Time,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::IamRetrieveAccessLogsResponse)
      end
      def retrieve_access_logs(
        # The end of the time range, in ISO 8601. Defaults to now.
        end_time: nil,
        # Keeps the entries for these actions. One value, or several separated by commas.
        filter_action: nil,
        # Keeps the requests made with these credentials, such as an API key ID. One
        # value, or several separated by commas.
        filter_cred_id: nil,
        # Keeps the entries with these reasons. One value, or several separated by commas.
        filter_decision_reason: nil,
        # Keeps the allowed or the refused requests.
        filter_decision: nil,
        # Keeps the entries of these requests. One value, or several separated by commas.
        filter_request_id: nil,
        # Keeps the entries where these roles allowed or denied the request. One value, or
        # several separated by commas.
        filter_role_id: nil,
        # Keeps the requests of these service accounts. One value, or several separated by
        # commas.
        filter_service_account_id: nil,
        # Keeps the requests of these users. One value, or several separated by commas.
        filter_user_id: nil,
        # The cursor of the next page, from `metadata.cursors.after`.
        page_after: nil,
        # The number of entries per page.
        page_size: nil,
        # The start of the time range, in ISO 8601. Defaults to 14 days before `end_time`.
        start_time: nil,
        request_options: {}
      )
      end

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
      sig do
        params(
          principal_id: String,
          principal_type: Telnyx::IamSimulateParams::PrincipalType::OrSymbol,
          requests: T::Array[Telnyx::IamSimulateParams::Request::OrHash],
          with_role_ids: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::IamSimulateResponse)
      end
      def simulate(
        # The ID of the user or service account to decide for.
        principal_id:,
        # Whether the principal is a user or a service account.
        principal_type:,
        # The requests to decide.
        requests:,
        # The roles of the organization to decide with, in place of the principal's
        # grants. Duplicates are removed.
        with_role_ids:,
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
