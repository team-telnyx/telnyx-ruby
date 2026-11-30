# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve
      class SandboxRetrieveParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute sandbox_id
        #
        #   @return [String]
        required :sandbox_id, String

        # @!method initialize(sandbox_id:, request_options: {})
        #   @param sandbox_id [String]
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
