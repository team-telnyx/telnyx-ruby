# typed: strong

module Telnyx
  module Resources
    class Iam
      # Named sets of statements that the organization gives to users and service
      # accounts with grants.
      class Roles
        # The statements of a role, each allowing or denying a list of actions.
        sig { returns(Telnyx::Resources::Iam::Roles::Statements) }
        attr_reader :statements

        # Creates a role with a name and an optional description. The name must be unique
        # in the organization, without regard to case. A new role allows nothing until it
        # has a statement. Add statements with `POST /v2/iam/roles/{role_id}/statements`,
        # and give the role to users and service accounts with `POST /v2/iam/grants`.
        #
        # Its action is `iam_roles.create`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            name: String,
            description: T.nilable(String),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamRoleResponse)
        end
        def create(
          # The role's name, unique in the organization without regard to case.
          name:,
          # What the role is for.
          description: nil,
          request_options: {}
        )
        end

        # Returns one of the organization's roles. A role of another organization answers
        # `404`.
        #
        # Its action is `iam_roles.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamRoleResponse)
        end
        def retrieve(
          # The role's ID.
          id,
          request_options: {}
        )
        end

        # Changes a role's name, its description, or both. A field left out keeps its
        # value. What a role allows is changed through its statements.
        #
        # Its action is `iam_roles.update`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            description: T.nilable(String),
            name: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamRoleResponse)
        end
        def update(
          # The role's ID.
          id,
          # The role's new description.
          description: nil,
          # The role's new name, unique in the organization without regard to case.
          name: nil,
          request_options: {}
        )
        end

        # Lists the organization's roles, newest first.
        #
        # Its action is `iam_roles.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[Telnyx::Iam::IamRole]
          )
        end
        def list(
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        # Deletes a role and its statements. A role that is still granted to a user or a
        # service account cannot be deleted and answers `409`, so revoke its grants first.
        #
        # Its action is `iam_roles.delete`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamRoleResponse)
        end
        def delete(
          # The role's ID.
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
