# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module APIKeys
        # @see Telnyx::Resources::Iam::APIKeys::Scopes#delete
        class ScopeDeleteParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute scope_id
          #
          #   @return [String]
          required :scope_id, String

          # @!method initialize(id:, scope_id:, request_options: {})
          #   @param id [String]
          #   @param scope_id [String]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
