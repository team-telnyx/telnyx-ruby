# typed: strong

module Telnyx
  module Resources
    class Iam
      # Which users and service accounts hold which roles.
      class Grants
        # Gives one of the organization's roles to a user or a service account of the
        # organization. A grant cannot name the organization owner, who holds no roles. A
        # principal holds at most 10 grants, and a role it already holds cannot be granted
        # again. Once the organization has enabled IAM, the granted roles decide what the
        # principal may do. A change applies to new requests within five seconds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.create`. Other users and service account tokens get `403`.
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
          # The ID of a user of the organization other than the owner, as the Organization
          # Users API returns it, or the ID of a service account of the organization. Send
          # it in lower case, as the API returns it.
          principal_id:,
          # Whether the principal is a user or a service account.
          principal_type:,
          # The role to grant, one of the organization's roles.
          role_id:,
          request_options: {}
        )
        end

        # Lists the organization's grants, newest first. Filter by role to see who holds
        # it, or by principal to see the roles a user or a service account holds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.read`. Other users and service account tokens get `403`.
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
          # Keeps the grants to users or to service accounts.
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
        # Only the organization owner can call this endpoint. Its action is
        # `iam_grants.delete`. Other users and service account tokens get `403`.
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
