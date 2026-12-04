# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Conversations
        # @see Telnyx::Resources::AI::Conversations::Quality#list
        class QualityListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute assistant_id
          #   Only calls handled by this assistant.
          #
          #   @return [String, nil]
          optional :assistant_id, String

          # @!attribute assistant_version_id
          #   Only calls that ran this assistant version.
          #
          #   @return [String, nil]
          optional :assistant_version_id, String

          # @!attribute ended_at_gte
          #   Only calls that ended at or after this time (ISO 8601).
          #
          #   @return [Time, nil]
          optional :ended_at_gte, Time

          # @!attribute ended_at_lte
          #   Only calls that ended at or before this time (ISO 8601).
          #
          #   @return [Time, nil]
          optional :ended_at_lte, Time

          # @!attribute page_number
          #   Page number (1-based).
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   Records per page.
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!method initialize(assistant_id: nil, assistant_version_id: nil, ended_at_gte: nil, ended_at_lte: nil, page_number: nil, page_size: nil, request_options: {})
          #   @param assistant_id [String] Only calls handled by this assistant.
          #
          #   @param assistant_version_id [String] Only calls that ran this assistant version.
          #
          #   @param ended_at_gte [Time] Only calls that ended at or after this time (ISO 8601).
          #
          #   @param ended_at_lte [Time] Only calls that ended at or before this time (ISO 8601).
          #
          #   @param page_number [Integer] Page number (1-based).
          #
          #   @param page_size [Integer] Records per page.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
