# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve_metrics
      class SandboxRetrieveMetricsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute sandbox_id
        #
        #   @return [String]
        required :sandbox_id, String

        # @!attribute from
        #   Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before
        #   `to`, clipped to the sandbox's lifetime.
        #
        #   @return [Time, nil]
        optional :from, Time

        # @!attribute to
        #   End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's
        #   end if it has ended.
        #
        #   @return [Time, nil]
        optional :to, Time

        # @!method initialize(sandbox_id:, from: nil, to: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxRetrieveMetricsParams} for more details.
        #
        #   @param sandbox_id [String]
        #
        #   @param from [Time] Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before `to
        #
        #   @param to [Time] End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's e
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
