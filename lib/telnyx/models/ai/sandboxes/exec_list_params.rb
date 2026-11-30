# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#list
        class ExecListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute sandbox_id
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute page_number
          #   Page number (1-based).
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   Number of items per page (max 100).
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!attribute status
          #   One or more statuses (repeat the parameter).
          #
          #   @return [Array<Symbol, Telnyx::Models::AI::Sandboxes::ExecStatus>, nil]
          optional :status, -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::AI::Sandboxes::ExecStatus] }

          # @!method initialize(sandbox_id:, page_number: nil, page_size: nil, status: nil, request_options: {})
          #   @param sandbox_id [String]
          #
          #   @param page_number [Integer] Page number (1-based).
          #
          #   @param page_size [Integer] Number of items per page (max 100).
          #
          #   @param status [Array<Symbol, Telnyx::Models::AI::Sandboxes::ExecStatus>] One or more statuses (repeat the parameter).
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
