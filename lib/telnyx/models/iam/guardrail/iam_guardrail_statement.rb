# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        # @see Telnyx::Resources::Iam::Guardrail::Statements#list
        class IamGuardrailStatement < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   The guardrail statement's ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute actions
          #   Action IDs, wildcards such as `number.*`, or `*`.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute conditions
          #
          #   @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions]
          required :conditions, -> { Telnyx::Iam::Guardrail::IamGuardrailStatementConditions }

          # @!attribute created_at
          #   When the statement was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute effect
          #   Whether the statement allows or denies its actions.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatement::Effect]
          required :effect, enum: -> { Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect }

          # @!attribute organization_id
          #   The organization the guardrail belongs to.
          #
          #   @return [String]
          required :organization_id, String

          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatement::RecordType]
          required :record_type, enum: -> { Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType }

          # @!attribute updated_at
          #   When the statement was last changed.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, actions:, conditions:, created_at:, effect:, organization_id:, record_type:, updated_at:)
          #   @param id [String] The guardrail statement's ID.
          #
          #   @param actions [Array<String>] Action IDs, wildcards such as `number.*`, or `*`.
          #
          #   @param conditions [Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions]
          #
          #   @param created_at [Time] When the statement was created.
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatement::Effect] Whether the statement allows or denies its actions.
          #
          #   @param organization_id [String] The organization the guardrail belongs to.
          #
          #   @param record_type [Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatement::RecordType] Identifies the type of the resource.
          #
          #   @param updated_at [Time] When the statement was last changed.

          # Whether the statement allows or denies its actions.
          #
          # @see Telnyx::Models::Iam::Guardrail::IamGuardrailStatement#effect
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Identifies the type of the resource.
          #
          # @see Telnyx::Models::Iam::Guardrail::IamGuardrailStatement#record_type
          module RecordType
            extend Telnyx::Internal::Type::Enum

            IAM_GUARDRAIL_STATEMENT = :iam_guardrail_statement

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
