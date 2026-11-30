# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve_wait
      class SandboxRetrieveWaitParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute sandbox_id
        #
        #   @return [String]
        required :sandbox_id, String

        # @!attribute timeout
        #   Seconds to wait. The server waits at most 10 s; larger values are clamped. `0`
        #   returns at once.
        #
        #   @return [Integer, nil]
        optional :timeout, Integer

        # @!method initialize(sandbox_id:, timeout: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxRetrieveWaitParams} for more details.
        #
        #   @param sandbox_id [String]
        #
        #   @param timeout [Integer] Seconds to wait. The server waits at most 10 s; larger values are clamped. `0` r
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
