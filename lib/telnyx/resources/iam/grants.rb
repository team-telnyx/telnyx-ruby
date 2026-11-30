# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Which users and service accounts hold which roles.
      class Grants
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::Iam::GrantCreateParams} for more details.
        #
        # Gives one of the organization's roles to a user or a service account of the
        # organization. A grant cannot name the organization owner, who holds no roles. A
        # principal holds at most 10 grants, and a role it already holds cannot be granted
        # again. Once the organization has enabled IAM, the granted roles decide what the
        # principal may do. A change applies to new requests within five seconds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.create`. Other users and service account tokens get `403`.
        #
        # @overload create(principal_id:, principal_type:, role_id:, request_options: {})
        #
        # @param principal_id [String] The ID of a user of the organization other than the owner, as the Organization U
        #
        # @param principal_type [Symbol, Telnyx::Models::Iam::GrantCreateParams::PrincipalType] Whether the principal is a user or a service account.
        #
        # @param role_id [String] The role to grant, one of the organization's roles.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamGrantResponse]
        #
        # @see Telnyx::Models::Iam::GrantCreateParams
        def create(params)
          parsed, options = Telnyx::Iam::GrantCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "iam/grants",
            body: parsed,
            model: Telnyx::Iam::IamGrantResponse,
            options: options
          )
        end

        # Lists the organization's grants, newest first. Filter by role to see who holds
        # it, or by principal to see the roles a user or a service account holds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.read`. Other users and service account tokens get `403`.
        #
        # @overload list(filter_principal_id: nil, filter_principal_type: nil, filter_role_id: nil, page_number: nil, page_size: nil, request_options: {})
        #
        # @param filter_principal_id [String] Keeps the grants to this user or service account.
        #
        # @param filter_principal_type [Symbol, Telnyx::Models::Iam::GrantListParams::FilterPrincipalType] Keeps the grants to users or to service accounts.
        #
        # @param filter_role_id [String] Keeps the grants of this role.
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] The number of results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::IamGrant>]
        #
        # @see Telnyx::Models::Iam::GrantListParams
        def list(params = {})
          parsed, options = Telnyx::Iam::GrantListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "iam/grants",
            query: query.transform_keys(
              filter_principal_id: "filter[principal_id]",
              filter_principal_type: "filter[principal_type]",
              filter_role_id: "filter[role_id]",
              page_number: "page[number]",
              page_size: "page[size]"
            ),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Iam::IamGrant,
            options: options
          )
        end

        # Revokes a grant, so the principal no longer holds the role. While IAM is
        # enabled, a user or a service account left without grants is refused every
        # action, apart from the seven actions a user signed in with a session or an OAuth
        # token always keeps: `account_levels.read`, `in_app_notification.read`,
        # `organization.read`, `self.read`, `self.update`, `whoami.read`, and
        # `workspace.read`. A change applies to new requests within five seconds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.delete`. Other users and service account tokens get `403`.
        #
        # @overload delete(id, request_options: {})
        #
        # @param id [String] The grant's ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamGrantResponse]
        #
        # @see Telnyx::Models::Iam::GrantDeleteParams
        def delete(id, params = {})
          @client.request(
            method: :delete,
            path: ["iam/grants/%1$s", id],
            model: Telnyx::Iam::IamGrantResponse,
            options: params[:request_options]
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
