# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        module Tokens
          # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens::Actions#deactivate
          class ActionDeactivateParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute token_id
            #
            #   @return [String]
            required :token_id, String

            # @!method initialize(id:, token_id:, request_options: {})
            #   @param id [String]
            #   @param token_id [String]
            #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
