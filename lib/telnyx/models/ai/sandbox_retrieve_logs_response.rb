# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve_logs
      class SandboxRetrieveLogsResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Array<Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line, Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap>]
        required :data,
                 -> { Telnyx::Internal::Type::ArrayOf[union: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data] }

        # @!attribute meta
        #   Pagination metadata for log reads, which page by cursor. A growing log can't be
        #   numbered or counted stably, so there's no `page_number`, `total_pages` or
        #   `total_results`.
        #
        #   @return [Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta]
        required :meta, -> { Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta }

        # @!method initialize(data:, meta:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxRetrieveLogsResponse} for more details.
        #
        #   A page of stored output, in order. Paged by cursor: pass `meta.next_page_after`
        #   as `page[after]` for the next page.
        #
        #   @param data [Array<Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line, Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap>]
        #
        #   @param meta [Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta] Pagination metadata for log reads, which page by cursor. A growing log can't be

        # One line of the sandbox's output.
        module Data
          extend Telnyx::Internal::Type::Union

          discriminator :type

          # One line of the sandbox's output.
          variant :line, -> { Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line }

          # Output that isn't available, reported in place instead of being skipped.
          variant :gap, -> { Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap }

          class Line < Telnyx::Internal::Type::BaseModel
            # @!attribute line
            #   The text, without its newline. Lines are cut at 256 KiB, and bytes that weren't
            #   valid UTF-8 appear as U+FFFD.
            #
            #   @return [String]
            required :line, String

            # @!attribute position
            #   Opaque position of this line; pass it as `page[after]` (or `Last-Event-ID`) to
            #   continue right after it.
            #
            #   @return [String]
            required :position, String

            # @!attribute stream
            #   `stdout` or `stderr`.
            #
            #   @return [Symbol, Telnyx::Models::AI::LogStream]
            required :stream, enum: -> { Telnyx::AI::LogStream }

            # @!attribute ts
            #   When the container runtime wrote the line.
            #
            #   @return [Time]
            required :ts, Time

            # @!attribute type
            #
            #   @return [Symbol, :line]
            required :type, const: :line

            # @!method initialize(line:, position:, stream:, ts:, type: :line)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line} for more details.
            #
            #   One line of the sandbox's output.
            #
            #   @param line [String] The text, without its newline. Lines are cut at 256 KiB, and bytes that weren't
            #
            #   @param position [String] Opaque position of this line; pass it as `page[after]` (or `Last-Event-ID`) to c
            #
            #   @param stream [Symbol, Telnyx::Models::AI::LogStream] `stdout` or `stderr`.
            #
            #   @param ts [Time] When the container runtime wrote the line.
            #
            #   @param type [Symbol, :line]
          end

          class Gap < Telnyx::Internal::Type::BaseModel
            # @!attribute from_ts
            #   Start of the missing range; `null` when unknown.
            #
            #   @return [Time, nil]
            required :from_ts, Time, nil?: true

            # @!attribute position
            #   Opaque position of the gap; pass it as `page[after]` (or `Last-Event-ID`) to
            #   continue right after it.
            #
            #   @return [String]
            required :position, String

            # @!attribute reason
            #   Why the output isn't there: `expired` (past its retention, removed from your
            #   bucket, or changed there), `log_bucket_unavailable` (your log bucket couldn't be
            #   written, so the output wasn't stored), or `size_cap_reached` (the sandbox's
            #   output passed the size cap).
            #
            #   @return [Symbol, Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason]
            required :reason, enum: -> { Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason }

            # @!attribute records
            #   How many lines are missing; `null` when unknown.
            #
            #   @return [Integer, nil]
            required :records, Integer, nil?: true

            # @!attribute stream
            #   Which output stream a line came from.
            #
            #   @return [Symbol, Telnyx::Models::AI::LogStream, nil]
            required :stream, enum: -> { Telnyx::AI::LogStream }, nil?: true

            # @!attribute to_ts
            #   End of the missing range; `null` when unknown.
            #
            #   @return [Time, nil]
            required :to_ts, Time, nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :gap]
            required :type, const: :gap

            # @!method initialize(from_ts:, position:, reason:, records:, stream:, to_ts:, type: :gap)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap} for more details.
            #
            #   Output that isn't available, reported in place instead of being skipped.
            #
            #   @param from_ts [Time, nil] Start of the missing range; `null` when unknown.
            #
            #   @param position [String] Opaque position of the gap; pass it as `page[after]` (or `Last-Event-ID`) to con
            #
            #   @param reason [Symbol, Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason] Why the output isn't there: `expired` (past its retention, removed from your buc
            #
            #   @param records [Integer, nil] How many lines are missing; `null` when unknown.
            #
            #   @param stream [Symbol, Telnyx::Models::AI::LogStream, nil] Which output stream a line came from.
            #
            #   @param to_ts [Time, nil] End of the missing range; `null` when unknown.
            #
            #   @param type [Symbol, :gap]

            # Why the output isn't there: `expired` (past its retention, removed from your
            # bucket, or changed there), `log_bucket_unavailable` (your log bucket couldn't be
            # written, so the output wasn't stored), or `size_cap_reached` (the sandbox's
            # output passed the size cap).
            #
            # @see Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap#reason
            module Reason
              extend Telnyx::Internal::Type::Enum

              EXPIRED = :expired
              LOG_BUCKET_UNAVAILABLE = :log_bucket_unavailable
              SIZE_CAP_REACHED = :size_cap_reached

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line, Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap)]
        end

        # @see Telnyx::Models::AI::SandboxRetrieveLogsResponse#meta
        class Meta < Telnyx::Internal::Type::BaseModel
          # @!attribute next_page_after
          #   Value to pass as `page[after]` to get the next page. `null` means you have
          #   reached the end of the output available so far.
          #
          #   @return [String, nil]
          required :next_page_after, String, nil?: true

          # @!attribute page_size
          #   Records per page.
          #
          #   @return [Integer]
          required :page_size, Integer

          # @!method initialize(next_page_after:, page_size:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta} for more details.
          #
          #   Pagination metadata for log reads, which page by cursor. A growing log can't be
          #   numbered or counted stably, so there's no `page_number`, `total_pages` or
          #   `total_results`.
          #
          #   @param next_page_after [String, nil] Value to pass as `page[after]` to get the next page. `null` means you have reach
          #
          #   @param page_size [Integer] Records per page.
        end
      end
    end
  end
end
