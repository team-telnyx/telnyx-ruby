# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Guardrail
        # @see Telnyx::Resources::Iam::Guardrail::Statements#delete
        class StatementDeleteParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute statement_id
          #
          #   @return [String]
          required :statement_id, String

          # @!method initialize(statement_id:, request_options: {})
          #   @param statement_id [String]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
