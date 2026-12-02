# typed: strong

module Telnyx
  module Models
    module Iam
      module Guardrail
        class IamGuardrailStatementResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Guardrail::IamGuardrailStatementResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(Telnyx::Iam::Guardrail::IamGuardrailStatement) }
          attr_reader :data

          sig do
            params(
              data: Telnyx::Iam::Guardrail::IamGuardrailStatement::OrHash
            ).void
          end
          attr_writer :data

          sig do
            params(
              data: Telnyx::Iam::Guardrail::IamGuardrailStatement::OrHash
            ).returns(T.attached_class)
          end
          def self.new(data:)
          end

          sig do
            override.returns(
              { data: Telnyx::Iam::Guardrail::IamGuardrailStatement }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
