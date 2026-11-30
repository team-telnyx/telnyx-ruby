# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#retrieve
        class ExecRetrieveParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute wait
          #   Seconds to wait for the exec to end. `0` (default) returns at once; the server
          #   waits at most 10 s and clamps larger values.
          #
          #   @return [Integer, nil]
          optional :wait, Integer

          # @!method initialize(sandbox_id:, exec_id:, wait: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::ExecRetrieveParams} for more details.
          #
          #   @param sandbox_id [String]
          #
          #   @param exec_id [String]
          #
          #   @param wait [Integer] Seconds to wait for the exec to end. `0` (default) returns at once; the server w
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
