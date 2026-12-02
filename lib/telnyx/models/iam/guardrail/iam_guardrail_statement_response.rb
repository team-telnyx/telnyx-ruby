# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        # @see Telnyx::Resources::Iam::Guardrail::Statements#create
        class IamGuardrailStatementResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::Guardrail::IamGuardrailStatement]
          required :data, -> { Telnyx::Iam::Guardrail::IamGuardrailStatement }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::Guardrail::IamGuardrailStatement]
        end
      end
    end
  end
end
