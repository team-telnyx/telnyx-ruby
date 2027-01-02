# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        # @see Telnyx::Resources::Iam::Guardrail::Statements#create
        class StatementCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute actions
          #   Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #   covers every action ID that starts with `number.`, or `*`, which covers every
          #   action. Every entry must match the catalog. Duplicates are removed.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute conditions
          #
          #   @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions, nil]
          optional :conditions, -> { Telnyx::Iam::Guardrail::IamGuardrailStatementConditions }

          # @!attribute effect
          #   Whether the statement allows or denies its actions.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Guardrail::StatementCreateParams::Effect, nil]
          optional :effect, enum: -> { Telnyx::Iam::Guardrail::StatementCreateParams::Effect }

          # @!method initialize(actions:, conditions: nil, effect: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::Guardrail::StatementCreateParams} for more details.
          #
          #   @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          #
          #   @param conditions [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions]
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::Guardrail::StatementCreateParams::Effect] Whether the statement allows or denies its actions.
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
