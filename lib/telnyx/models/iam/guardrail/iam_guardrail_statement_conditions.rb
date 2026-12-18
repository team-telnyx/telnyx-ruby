# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        class IamGuardrailStatementConditions < Telnyx::Internal::Type::BaseModel
          # @!attribute auth_methods
          #   Methods matching the statement. Null or omission means unconditional; unknown
          #   condition fields are ignored.
          #
          #   @return [Array<Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod>, nil]
          optional :auth_methods,
                   -> {
                     Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod]
                   },
                   nil?: true

          # @!method initialize(auth_methods: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions} for more
          #   details.
          #
          #   @param auth_methods [Array<Symbol, Telnyx::Models::Iam::Guardrail::IamGuardrailStatementConditions::AuthMethod>, nil] Methods matching the statement. Null or omission means unconditional; unknown co

          module AuthMethod
            extend Telnyx::Internal::Type::Enum

            V2_API_KEY = :v2_api_key

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
