# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        # @see Telnyx::Resources::Iam::Roles::Statements#list
        class StatementListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute role_id
          #
          #   @return [String]
          required :role_id, String

          # @!attribute page_number
          #   The page to return, counting from 1.
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   The number of results per page.
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!method initialize(role_id:, page_number: nil, page_size: nil, request_options: {})
          #   @param role_id [String]
          #
          #   @param page_number [Integer] The page to return, counting from 1.
          #
          #   @param page_size [Integer] The number of results per page.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
