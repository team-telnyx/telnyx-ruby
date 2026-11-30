# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#list
      class SandboxListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute name
        #   Exact sandbox name.
        #
        #   @return [String, nil]
        optional :name, String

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

        # @!attribute state
        #   One or more states (repeat the parameter). Without it, only non-terminated
        #   sandboxes are listed.
        #
        #   @return [Array<Symbol, Telnyx::Models::AI::SandboxState>, nil]
        optional :state, -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::AI::SandboxState] }

        # @!attribute tag
        #   Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :tag, Telnyx::Internal::Type::HashOf[String]

        # @!method initialize(name: nil, page_number: nil, page_size: nil, state: nil, tag: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxListParams} for more details.
        #
        #   @param name [String] Exact sandbox name.
        #
        #   @param page_number [Integer] Page number (1-based).
        #
        #   @param page_size [Integer] Number of items per page (max 100).
        #
        #   @param state [Array<Symbol, Telnyx::Models::AI::SandboxState>] One or more states (repeat the parameter). Without it, only non-terminated sandb
        #
        #   @param tag [Hash{Symbol=>String}] Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
