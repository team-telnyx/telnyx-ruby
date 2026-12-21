# typed: strong

module Telnyx
  module Resources
    class Iam
      class Guardrail
        # Statements on the whole organization that every request must pass while IAM is
        # enabled, the owner's included.
        class Statements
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
          sig do
            params(
              actions: T::Array[String],
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash,
              effect:
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Guardrail::IamGuardrailStatementResponse)
          end
          def create(
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
            # covers every action ID that starts with `number.`, or `*`, which covers every
            # action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            conditions: nil,
            # Whether the statement allows or denies its actions.
            effect: nil,
            request_options: {}
          )
          end

          # Replaces a guardrail statement's effect and actions. Both are required.
          #
          # A change that would leave the guardrail not allowing `iam_guardrail.update`
          # answers `422`, so the first statement must allow it, for example with an allow
          # of `*`.
          #
          # Its action is `iam_guardrail.update`.
          sig do
            params(
              statement_id: String,
              actions: T::Array[String],
              effect:
                Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::OrSymbol,
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Guardrail::IamGuardrailStatementResponse)
          end
          def update(
            # The guardrail statement's ID.
            statement_id,
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
            # covers every action ID that starts with `number.`, or `*`, which covers every
            # action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            # Whether the statement allows or denies its actions.
            effect:,
            # Omitting conditions or auth_methods on replacement clears the existing
            # condition. Null conditions are invalid.
            conditions: nil,
            request_options: {}
          )
          end

          # Lists the statements of the organization's guardrail, oldest first. An
          # organization without statements has no guardrail.
          #
          # Its action is `iam_guardrail.read`.
          sig do
            params(
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::Iam::Guardrail::IamGuardrailStatement
              ]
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

          # Deletes one statement from the organization's guardrail. A guardrail left
          # without statements has no effect.
          #
          # A change that would leave the guardrail not allowing `iam_guardrail.update`
          # answers `422`, so the first statement must allow it, for example with an allow
          # of `*`.
          #
          # Its action is `iam_guardrail.update`.
          sig do
            params(
              statement_id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::Guardrail::IamGuardrailStatementResponse)
          end
          def delete(
            # The guardrail statement's ID.
            statement_id,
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
