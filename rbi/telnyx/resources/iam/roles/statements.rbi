# typed: strong

module Telnyx
  module Resources
    class Iam
      class Roles
        # The statements of a role, each allowing or denying a list of actions.
        class Statements
          # Adds one statement to a role. A statement has an effect, `allow` unless it says
          # `deny`, and a list of actions: exact action IDs, wildcards such as
          # `number_order.*`, or `*`. Every entry must match the catalog, and there is no
          # upper limit on the number of entries. A role can hold both an allow and a deny,
          # such as an allow of `number.*` and a deny of `number.delete`. A statement can
          # also carry `conditions.ip`, a list of IPv4 or IPv6 addresses or CIDR ranges, and
          # then applies only to requests from those addresses. A change applies to new
          # requests within five seconds.
          #
          # Its action is `iam_roles.update`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          sig do
            params(
              role_id: String,
              actions: T::Array[String],
              conditions:
                Telnyx::Iam::Roles::IamRoleStatementConditions::OrHash,
              effect:
                Telnyx::Iam::Roles::StatementCreateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Roles::IamRoleStatementResponse)
          end
          def create(
            # The role's ID.
            role_id,
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
            # which covers every action ID that starts with `number_order.`, or `*`, which
            # covers every action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            # Optional conditions. Without them, the statement applies to every request.
            conditions: nil,
            # Whether the statement allows or denies its actions.
            effect: nil,
            request_options: {}
          )
          end

          # Replaces a statement's effect, actions, and conditions. `effect` and `actions`
          # are required, and leaving out `conditions` clears them. A change applies to new
          # requests within five seconds.
          #
          # Its action is `iam_roles.update`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          sig do
            params(
              statement_id: String,
              role_id: String,
              actions: T::Array[String],
              effect:
                Telnyx::Iam::Roles::StatementUpdateParams::Effect::OrSymbol,
              conditions:
                Telnyx::Iam::Roles::IamRoleStatementConditions::OrHash,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Roles::IamRoleStatementResponse)
          end
          def update(
            # Path param: The statement's ID.
            statement_id,
            # Path param: The role's ID.
            role_id:,
            # Body param: Exact action IDs from `GET /v2/iam/actions`, wildcards such as
            # `number_order.*`, which covers every action ID that starts with `number_order.`,
            # or `*`, which covers every action. Every entry must match the catalog.
            # Duplicates are removed.
            actions:,
            # Body param: Whether the statement allows or denies its actions.
            effect:,
            # Body param: Optional conditions. Leaving them out clears the statement's
            # conditions.
            conditions: nil,
            request_options: {}
          )
          end

          # Lists a role's statements, oldest first.
          #
          # Its action is `iam_roles.read`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          sig do
            params(
              role_id: String,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::Iam::Roles::IamRoleStatement
              ]
            )
          end
          def list(
            # The role's ID.
            role_id,
            # The page to return, counting from 1.
            page_number: nil,
            # The number of results per page.
            page_size: nil,
            request_options: {}
          )
          end

          # Deletes one statement from a role. A role without statements allows nothing.
          #
          # Its action is `iam_roles.update`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          sig do
            params(
              statement_id: String,
              role_id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Roles::IamRoleStatementResponse)
          end
          def delete(
            # The statement's ID.
            statement_id,
            # The role's ID.
            role_id:,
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
