# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AgentRepos#retrieve_events
    class AgentRepoRetrieveEventsParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute cursor
      #   The next_cursor of the previous answer, to read the next page.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute limit
      #   How many events to return, from 1 to 200. Defaults to 50.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!method initialize(cursor: nil, limit: nil, request_options: {})
      #   @param cursor [String] The next_cursor of the previous answer, to read the next page.
      #
      #   @param limit [Integer] How many events to return, from 1 to 200. Defaults to 50.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
