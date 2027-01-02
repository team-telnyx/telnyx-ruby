# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Usage#retrieve_operations
      class UsageRetrieveOperationsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute from
        #   The start of the range, an RFC 3339 time. Defaults to the first day of the
        #   current month at 00:00 UTC.
        #
        #   @return [Time, nil]
        optional :from, Time

        # @!attribute to
        #   The end of the range, an RFC 3339 time. Defaults to now.
        #
        #   @return [Time, nil]
        optional :to, Time

        # @!method initialize(from: nil, to: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AgentRepos::UsageRetrieveOperationsParams} for more details.
        #
        #   @param from [Time] The start of the range, an RFC 3339 time. Defaults to the first day of the curre
        #
        #   @param to [Time] The end of the range, an RFC 3339 time. Defaults to now.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
