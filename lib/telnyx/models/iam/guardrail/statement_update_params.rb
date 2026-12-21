# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        # @see Telnyx::Resources::Iam::Guardrail::Statements#update
        class StatementUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute statement_id
          #
          #   @return [String]
          required :statement_id, String

          # @!attribute actions
          #   Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #   covers every action ID that starts with `number.`, or `*`, which covers every
          #   action. Every entry must match the catalog. Duplicates are removed.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute effect
          #   Whether the statement allows or denies its actions.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Guardrail::StatementUpdateParams::Effect]
          required :effect, enum: -> { Telnyx::Iam::Guardrail::StatementUpdateParams::Effect }

          # @!attribute conditions
          #   Omitting conditions or auth_methods on replacement clears the existing
          #   condition. Null conditions are invalid.
          #
          #   @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions, nil]
          optional :conditions, -> { Telnyx::Iam::Guardrail::IamGuardrailStatementConditions }

          # @!method initialize(statement_id:, actions:, effect:, conditions: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::Guardrail::StatementUpdateParams} for more details.
          #
          #   @param statement_id [String]
          #
          #   @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::Guardrail::StatementUpdateParams::Effect] Whether the statement allows or denies its actions.
          #
          #   @param conditions [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions] Omitting conditions or auth_methods on replacement clears the existing condition
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # Whether the statement allows or denies its actions.
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
