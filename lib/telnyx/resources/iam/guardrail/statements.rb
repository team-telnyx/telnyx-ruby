# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class Guardrail
        # Statements on the whole organization that every request must pass while IAM is
        # enabled, the owner's included.
        class Statements
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::Guardrail::StatementCreateParams} for more details.
          #
          # Adds one statement to the organization's guardrail. A statement has an effect,
          # `allow` unless it says `deny`, and a list of actions: exact action IDs,
          # wildcards such as `number.*`, or `*`. Every entry must match the catalog. Start
          # with an allow of `*` and add denies.
          #
          # While the organization has enabled IAM, every request in it must pass the
          # guardrail, the organization owner's included: a guardrail statement must allow
          # the request's action, and none may deny it. The seven actions a signed-in user
          # always keeps are exempt, except for the owner. An organization without
          # statements has no guardrail. The guardrail only takes away: it never allows more
          # than roles and API key scopes allow. A request sent into a managed organization
          # with `X-Managed-Account-Id` must pass the managed organization's guardrail
          # instead of the sender's own, when the managed organization has enabled IAM,
          # whether or not the sender's organization has. The sender's own guardrail still
          # decides `managed_account.impersonate`.
          #
          # A change that would leave the guardrail not allowing `iam_guardrail.update`
          # answers `422`, so the first statement must allow it, for example with an allow
          # of `*`.
          #
          # Its action is `iam_guardrail.update`.
          #
          # @overload create(actions:, conditions: nil, effect: nil, request_options: {})
          #
          # @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #
          # @param conditions [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions]
          #
          # @param effect [Symbol, Telnyx::Models::Iam::Guardrail::StatementCreateParams::Effect] Whether the statement allows or denies its actions.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementResponse]
          #
          # @see Telnyx::Models::Iam::Guardrail::StatementCreateParams
          def create(params)
            parsed, options = Telnyx::Iam::Guardrail::StatementCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "iam/guardrail/statements",
              body: parsed,
              model: Telnyx::Iam::Guardrail::IamGuardrailStatementResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::Guardrail::StatementUpdateParams} for more details.
          #
          # Replaces a guardrail statement's effect and actions. Both are required.
          #
          # A change that would leave the guardrail not allowing `iam_guardrail.update`
          # answers `422`, so the first statement must allow it, for example with an allow
          # of `*`.
          #
          # Its action is `iam_guardrail.update`.
          #
          # @overload update(statement_id, actions:, effect:, conditions: nil, request_options: {})
          #
          # @param statement_id [String] The guardrail statement's ID.
          #
          # @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #
          # @param effect [Symbol, Telnyx::Models::Iam::Guardrail::StatementUpdateParams::Effect] Whether the statement allows or denies its actions.
          #
          # @param conditions [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions] Omitting conditions or auth_methods on replacement clears the existing condition
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementResponse]
          #
          # @see Telnyx::Models::Iam::Guardrail::StatementUpdateParams
          def update(statement_id, params)
            parsed, options = Telnyx::Iam::Guardrail::StatementUpdateParams.dump_request(params)
            @client.request(
              method: :put,
              path: ["iam/guardrail/statements/%1$s", statement_id],
              body: parsed,
              model: Telnyx::Iam::Guardrail::IamGuardrailStatementResponse,
              options: options
            )
          end

          # Lists the statements of the organization's guardrail, oldest first. An
          # organization without statements has no guardrail.
          #
          # Its action is `iam_guardrail.read`.
          #
          # @overload list(page_number: nil, page_size: nil, request_options: {})
          #
          # @param page_number [Integer] The page to return, counting from 1.
          #
          # @param page_size [Integer] The number of results per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::Guardrail::IamGuardrailStatement>]
          #
          # @see Telnyx::Models::Iam::Guardrail::StatementListParams
          def list(params = {})
            parsed, options = Telnyx::Iam::Guardrail::StatementListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "iam/guardrail/statements",
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::Iam::Guardrail::IamGuardrailStatement,
              options: options
            )
          end

          # Deletes one statement from the organization's guardrail. A guardrail left
          # without statements has no effect.
          #
          # A change that would leave the guardrail not allowing `iam_guardrail.update`
          # answers `422`, so the first statement must allow it, for example with an allow
          # of `*`.
          #
          # Its action is `iam_guardrail.update`.
          #
          # @overload delete(statement_id, request_options: {})
          #
          # @param statement_id [String] The guardrail statement's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementResponse]
          #
          # @see Telnyx::Models::Iam::Guardrail::StatementDeleteParams
          def delete(statement_id, params = {})
            @client.request(
              method: :delete,
              path: ["iam/guardrail/statements/%1$s", statement_id],
              model: Telnyx::Iam::Guardrail::IamGuardrailStatementResponse,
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
end
