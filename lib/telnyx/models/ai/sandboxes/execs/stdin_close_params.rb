# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        module Execs
          # @see Telnyx::Resources::AI::Sandboxes::Execs::Stdin#close
          class StdinCloseParams < Telnyx::Internal::Type::BaseModel
            extend Telnyx::Internal::Type::RequestParameters::Converter
            include Telnyx::Internal::Type::RequestParameters

            # @!attribute sandbox_id
            #
            #   @return [String]
            required :sandbox_id, String

            # @!attribute exec_id
            #
            #   @return [String]
            required :exec_id, String

            # @!attribute idempotency_key
            #
            #   @return [String, nil]
            optional :idempotency_key, String

            # @!method initialize(sandbox_id:, exec_id:, idempotency_key: nil, request_options: {})
            #   @param sandbox_id [String]
            #   @param exec_id [String]
            #   @param idempotency_key [String]
            #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
