# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class Roles
        # The statements of a role, each allowing or denying a list of actions.
        class Statements
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::Roles::StatementCreateParams} for more details.
          #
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
          #
          # @overload create(role_id, actions:, conditions: nil, effect: nil, request_options: {})
          #
          # @param role_id [String] The role's ID.
          #
          # @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #
          # @param conditions [Telnyx::Models::Iam::Roles::IamRoleStatementConditions] Optional conditions. Without them, the statement applies to every request.
          #
          # @param effect [Symbol, Telnyx::Models::Iam::Roles::StatementCreateParams::Effect] Whether the statement allows or denies its actions.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Roles::IamRoleStatementResponse]
          #
          # @see Telnyx::Models::Iam::Roles::StatementCreateParams
          def create(role_id, params)
            parsed, options = Telnyx::Iam::Roles::StatementCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["iam/roles/%1$s/statements", role_id],
              body: parsed,
              model: Telnyx::Iam::Roles::IamRoleStatementResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::Roles::StatementUpdateParams} for more details.
          #
          # Replaces a statement's effect, actions, and conditions. `effect` and `actions`
          # are required, and leaving out `conditions` clears them. A change applies to new
          # requests within five seconds.
          #
          # Its action is `iam_roles.update`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          #
          # @overload update(statement_id, role_id:, actions:, effect:, conditions: nil, request_options: {})
          #
          # @param statement_id [String] Path param: The statement's ID.
          #
          # @param role_id [String] Path param: The role's ID.
          #
          # @param actions [Array<String>] Body param: Exact action IDs from `GET /v2/iam/actions`, wildcards such as `numb
          #
          # @param effect [Symbol, Telnyx::Models::Iam::Roles::StatementUpdateParams::Effect] Body param: Whether the statement allows or denies its actions.
          #
          # @param conditions [Telnyx::Models::Iam::Roles::IamRoleStatementConditions] Body param: Optional conditions. Leaving them out clears the statement's conditi
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Roles::IamRoleStatementResponse]
          #
          # @see Telnyx::Models::Iam::Roles::StatementUpdateParams
          def update(statement_id, params)
            parsed, options = Telnyx::Iam::Roles::StatementUpdateParams.dump_request(params)
            role_id =
              parsed.delete(:role_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :put,
              path: ["iam/roles/%1$s/statements/%2$s", role_id, statement_id],
              body: parsed,
              model: Telnyx::Iam::Roles::IamRoleStatementResponse,
              options: options
            )
          end

          # Lists a role's statements, oldest first.
          #
          # Its action is `iam_roles.read`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          #
          # @overload list(role_id, page_number: nil, page_size: nil, request_options: {})
          #
          # @param role_id [String] The role's ID.
          #
          # @param page_number [Integer] The page to return, counting from 1.
          #
          # @param page_size [Integer] The number of results per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::Roles::IamRoleStatement>]
          #
          # @see Telnyx::Models::Iam::Roles::StatementListParams
          def list(role_id, params = {})
            parsed, options = Telnyx::Iam::Roles::StatementListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["iam/roles/%1$s/statements", role_id],
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::Iam::Roles::IamRoleStatement,
              options: options
            )
          end

          # Deletes one statement from a role. A role without statements allows nothing.
          #
          # Its action is `iam_roles.update`. The organization owner can always call this
          # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
          # the action. Service account tokens get `403`.
          #
          # @overload delete(statement_id, role_id:, request_options: {})
          #
          # @param statement_id [String] The statement's ID.
          #
          # @param role_id [String] The role's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Roles::IamRoleStatementResponse]
          #
          # @see Telnyx::Models::Iam::Roles::StatementDeleteParams
          def delete(statement_id, params)
            parsed, options = Telnyx::Iam::Roles::StatementDeleteParams.dump_request(params)
            role_id =
              parsed.delete(:role_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["iam/roles/%1$s/statements/%2$s", role_id, statement_id],
              model: Telnyx::Iam::Roles::IamRoleStatementResponse,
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
