# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        # @see Telnyx::Resources::Iam::Roles::Statements#delete
        class StatementDeleteParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute role_id
          #
          #   @return [String]
          required :role_id, String

          # @!attribute statement_id
          #
          #   @return [String]
          required :statement_id, String

          # @!method initialize(role_id:, statement_id:, request_options: {})
          #   @param role_id [String]
          #   @param statement_id [String]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
