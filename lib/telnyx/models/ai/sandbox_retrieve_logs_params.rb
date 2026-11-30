# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve_logs
      class SandboxRetrieveLogsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute sandbox_id
        #
        #   @return [String]
        required :sandbox_id, String

        # @!attribute follow
        #   `false`: one page of stored output as JSON. `true`: a Server-Sent Events stream
        #   of the stored output, then new output as it's stored, until the sandbox ends.
        #
        #   @return [Boolean, nil]
        optional :follow, Telnyx::Internal::Type::Boolean

        # @!attribute page_after
        #   Continue after this position (`meta.next_page_after`, or an event `id`). Omit it
        #   to start at the beginning of the retained log.
        #
        #   @return [String, nil]
        optional :page_after, String

        # @!attribute page_size
        #   Entries per page (max 100); `follow=false` only.
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!attribute stream
        #   Only `stdout` or only `stderr` (and the gaps that touch it), with either value
        #   of `follow`.
        #
        #   @return [Symbol, Telnyx::Models::AI::LogStream, nil]
        optional :stream, enum: -> { Telnyx::AI::LogStream }

        # @!attribute last_event_id
        #
        #   @return [String, nil]
        optional :last_event_id, String

        # @!method initialize(sandbox_id:, follow: nil, page_after: nil, page_size: nil, stream: nil, last_event_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxRetrieveLogsParams} for more details.
        #
        #   @param sandbox_id [String]
        #
        #   @param follow [Boolean] `false`: one page of stored output as JSON. `true`: a Server-Sent Events stream
        #
        #   @param page_after [String] Continue after this position (`meta.next_page_after`, or an event `id`). Omit it
        #
        #   @param page_size [Integer] Entries per page (max 100); `follow=false` only.
        #
        #   @param stream [Symbol, Telnyx::Models::AI::LogStream] Only `stdout` or only `stderr` (and the gaps that touch it), with either value o
        #
        #   @param last_event_id [String]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
