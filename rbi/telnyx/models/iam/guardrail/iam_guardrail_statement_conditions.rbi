# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class IamGuardrailStatementConditions < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions,
                Telnyx::Internal::AnyHash
              )
            end

          # Methods matching the statement. Null or omission means unconditional; unknown
          # condition fields are ignored.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod::OrSymbol
                ]
              )
            )
          end
          attr_accessor :auth_methods

          sig do
            params(
              auth_methods:
                T.nilable(
                  T::Array[
                    Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod::OrSymbol
                  ]
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Methods matching the statement. Null or omission means unconditional; unknown
            # condition fields are ignored.
            auth_methods: nil
          )
          end

          sig do
            override.returns(
              {
                auth_methods:
                  T.nilable(
                    T::Array[
                      Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod::OrSymbol
                    ]
                  )
              }
            )
          end
          def to_hash
          end

          module AuthMethod
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            V2_API_KEY =
              T.let(
                :v2_api_key,
                Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod::TaggedSymbol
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
