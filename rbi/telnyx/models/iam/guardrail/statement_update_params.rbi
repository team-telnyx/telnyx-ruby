# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class StatementUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::StatementUpdateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :statement_id

          # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          # covers every action ID that starts with `number.`, or `*`, which covers every
          # action. Every entry must match the catalog. Duplicates are removed.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          # Whether the statement allows or denies its actions.
          sig do
            returns(
              Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::OrSymbol
            )
          end
          attr_accessor :effect

          # Omitting conditions or auth_methods on replacement clears the existing
          # condition. Null conditions are invalid.
          sig do
            returns(
              T.nilable(Telnyx::Iam::Guardrail::IamGuardrailStatementConditions)
            )
          end
          attr_reader :conditions

          sig do
            params(
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash
            ).void
          end
          attr_writer :conditions

          sig do
            params(
              statement_id: String,
              actions: T::Array[String],
              effect:
                Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::OrSymbol,
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            statement_id:,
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

          sig do
            override.returns(
              {
                statement_id: String,
                actions: T::Array[String],
                effect:
                  Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::OrSymbol,
                conditions:
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions,
                request_options: Telnyx::RequestOptions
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
                  Telnyx::Iam::Guardrail::StatementUpdateParams::Effect
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Guardrail::StatementUpdateParams::Effect::TaggedSymbol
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
