# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class IamGuardrailStatement < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::IamGuardrailStatement,
                Telnyx::Internal::AnyHash
              )
            end

          # The guardrail statement's ID.
          sig { returns(String) }
          attr_accessor :id

          # Action IDs, wildcards such as `number.*`, or `*`.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          sig do
            returns(Telnyx::Iam::Guardrail::IamGuardrailStatementConditions)
          end
          attr_reader :conditions

          sig do
            params(
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash
            ).void
          end
          attr_writer :conditions

          # When the statement was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # Whether the statement allows or denies its actions.
          sig do
            returns(
              Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::TaggedSymbol
            )
          end
          attr_accessor :effect

          # The organization the guardrail belongs to.
          sig { returns(String) }
          attr_accessor :organization_id

          # Identifies the type of the resource.
          sig do
            returns(
              Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType::TaggedSymbol
            )
          end
          attr_accessor :record_type

          # When the statement was last changed.
          sig { returns(Time) }
          attr_accessor :updated_at

          sig do
            params(
              id: String,
              actions: T::Array[String],
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash,
              created_at: Time,
              effect:
                Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::OrSymbol,
              organization_id: String,
              record_type:
                Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType::OrSymbol,
              updated_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The guardrail statement's ID.
            id:,
            # Action IDs, wildcards such as `number.*`, or `*`.
            actions:,
            conditions:,
            # When the statement was created.
            created_at:,
            # Whether the statement allows or denies its actions.
            effect:,
            # The organization the guardrail belongs to.
            organization_id:,
            # Identifies the type of the resource.
            record_type:,
            # When the statement was last changed.
            updated_at:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actions: T::Array[String],
                conditions:
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions,
                created_at: Time,
                effect:
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::TaggedSymbol,
                organization_id: String,
                record_type:
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType::TaggedSymbol,
                updated_at: Time
              }
            )
          end
          def to_hash
          end

          # Whether the statement allows or denies its actions.
          module Effect
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Identifies the type of the resource.
          module RecordType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IAM_GUARDRAIL_STATEMENT =
              T.let(
                :iam_guardrail_statement,
                Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
