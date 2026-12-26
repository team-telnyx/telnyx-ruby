# typed: strong

module Telnyx
  module Resources
    class Iam
      # Which users and service accounts hold which roles.
      class Grants
        # Grants a role to a user, a service account, or a Mission Control organization
        # group of the organization. A principal can hold at most 10 roles, and the
        # organization owner cannot hold grants. Groups and their active members sync from
        # Mission Control every five minutes, keeping their Mission Control UUIDs.
        #
        # Its action is `iam_grants.create`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            principal_id: String,
            principal_type:
              Telnyx::Iam::GrantCreateParams::PrincipalType::OrSymbol,
            role_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamGrantResponse)
        end
        def create(
          # The ID of the user, service account, or Mission Control organization group (UUID
          # from `GET /v2/organizations/groups`), in lower case as the API returns it.
          principal_id:,
          # Whether the principal is a user, a service account, or a group.
          principal_type:,
          # The role to grant, one of the organization's roles.
          role_id:,
          request_options: {}
        )
        end

        # Lists the organization's grants, newest first. Filter by role to see who holds
        # it, or by principal to see the roles a user or a service account holds.
        #
        # Its action is `iam_grants.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            filter_principal_id: String,
            filter_principal_type:
              Telnyx::Iam::GrantListParams::FilterPrincipalType::OrSymbol,
            filter_role_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[Telnyx::Iam::IamGrant]
          )
        end
        def list(
          # Keeps the grants to this user or service account.
          filter_principal_id: nil,
          # Keep grants for this principal type: `user`, `service_account`, or `group`.
          filter_principal_type: nil,
          # Keeps the grants of this role.
          filter_role_id: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        # Revokes a grant, so the principal no longer holds the role. While IAM is
        # enabled, a user or a service account left without grants is refused every
        # action, apart from the seven actions a user signed in with a session or an OAuth
        # token always keeps: `account_levels.read`, `in_app_notification.read`,
        # `organization.read`, `self.read`, `self.update`, `whoami.read`, and
        # `workspace.read`. A change applies to new requests within five seconds.
        #
        # Its action is `iam_grants.delete`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamGrantResponse)
        end
        def delete(
          # The grant's ID.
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
