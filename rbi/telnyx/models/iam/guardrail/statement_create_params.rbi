# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class StatementCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::StatementCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number.*`, which
          # covers every action ID that starts with `number.`, or `*`, which covers every
          # action. Every entry must match the catalog. Duplicates are removed.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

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

          # Whether the statement allows or denies its actions.
          sig do
            returns(
              T.nilable(
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::OrSymbol
              )
            )
          end
          attr_reader :effect

          sig do
            params(
              effect:
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::OrSymbol
            ).void
          end
          attr_writer :effect

          sig do
            params(
              actions: T::Array[String],
              conditions:
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::OrHash,
              effect:
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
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

          sig do
            override.returns(
              {
                actions: T::Array[String],
                conditions:
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions,
                effect:
                  Telnyx::Iam::Guardrail::StatementCreateParams::Effect::OrSymbol,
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
                  Telnyx::Iam::Guardrail::StatementCreateParams::Effect
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::Guardrail::StatementCreateParams::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Guardrail::StatementCreateParams::Effect::TaggedSymbol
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
