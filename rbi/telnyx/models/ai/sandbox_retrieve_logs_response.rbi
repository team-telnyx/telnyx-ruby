# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRetrieveLogsResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::AI::SandboxRetrieveLogsResponse,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            T::Array[
              Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Variants
            ]
          )
        end
        attr_accessor :data

        # Pagination metadata for log reads, which page by cursor. A growing log can't be
        # numbered or counted stably, so there's no `page_number`, `total_pages` or
        # `total_results`.
        sig { returns(Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta) }
        attr_reader :meta

        sig do
          params(
            meta: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta::OrHash
          ).void
        end
        attr_writer :meta

        # A page of stored output, in order. Paged by cursor: pass `meta.next_page_after`
        # as `page[after]` for the next page.
        sig do
          params(
            data:
              T::Array[
                T.any(
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line::OrHash,
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::OrHash
                )
              ],
            meta: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          data:,
          # Pagination metadata for log reads, which page by cursor. A growing log can't be
          # numbered or counted stably, so there's no `page_number`, `total_pages` or
          # `total_results`.
          meta:
        )
        end

        sig do
          override.returns(
            {
              data:
                T::Array[
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Variants
                ],
              meta: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta
            }
          )
        end
        def to_hash
        end

        # One line of the sandbox's output.
        module Data
          extend Telnyx::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line,
                Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap
              )
            end

          class Line < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Line,
                  Telnyx::Internal::AnyHash
                )
              end

            # The text, without its newline. Lines are cut at 256 KiB, and bytes that weren't
            # valid UTF-8 appear as U+FFFD.
            sig { returns(String) }
            attr_accessor :line

            # Opaque position of this line; pass it as `page[after]` (or `Last-Event-ID`) to
            # continue right after it.
            sig { returns(String) }
            attr_accessor :position

            # `stdout` or `stderr`.
            sig { returns(Telnyx::AI::LogStream::TaggedSymbol) }
            attr_accessor :stream

            # When the container runtime wrote the line.
            sig { returns(Time) }
            attr_accessor :ts

            sig { returns(Symbol) }
            attr_accessor :type

            # One line of the sandbox's output.
            sig do
              params(
                line: String,
                position: String,
                stream: Telnyx::AI::LogStream::OrSymbol,
                ts: Time,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The text, without its newline. Lines are cut at 256 KiB, and bytes that weren't
              # valid UTF-8 appear as U+FFFD.
              line:,
              # Opaque position of this line; pass it as `page[after]` (or `Last-Event-ID`) to
              # continue right after it.
              position:,
              # `stdout` or `stderr`.
              stream:,
              # When the container runtime wrote the line.
              ts:,
              type: :line
            )
            end

            sig do
              override.returns(
                {
                  line: String,
                  position: String,
                  stream: Telnyx::AI::LogStream::TaggedSymbol,
                  ts: Time,
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end

          class Gap < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap,
                  Telnyx::Internal::AnyHash
                )
              end

            # Start of the missing range; `null` when unknown.
            sig { returns(T.nilable(Time)) }
            attr_accessor :from_ts

            # Opaque position of the gap; pass it as `page[after]` (or `Last-Event-ID`) to
            # continue right after it.
            sig { returns(String) }
            attr_accessor :position

            # Why the output isn't there: `expired` (past its retention, removed from your
            # bucket, or changed there), `log_bucket_unavailable` (your log bucket couldn't be
            # written, so the output wasn't stored), or `size_cap_reached` (the sandbox's
            # output passed the size cap).
            sig do
              returns(
                Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol
              )
            end
            attr_accessor :reason

            # How many lines are missing; `null` when unknown.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :records

            # Which output stream a line came from.
            sig { returns(T.nilable(Telnyx::AI::LogStream::TaggedSymbol)) }
            attr_accessor :stream

            # End of the missing range; `null` when unknown.
            sig { returns(T.nilable(Time)) }
            attr_accessor :to_ts

            sig { returns(Symbol) }
            attr_accessor :type

            # Output that isn't available, reported in place instead of being skipped.
            sig do
              params(
                from_ts: T.nilable(Time),
                position: String,
                reason:
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::OrSymbol,
                records: T.nilable(Integer),
                stream: T.nilable(Telnyx::AI::LogStream::OrSymbol),
                to_ts: T.nilable(Time),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Start of the missing range; `null` when unknown.
              from_ts:,
              # Opaque position of the gap; pass it as `page[after]` (or `Last-Event-ID`) to
              # continue right after it.
              position:,
              # Why the output isn't there: `expired` (past its retention, removed from your
              # bucket, or changed there), `log_bucket_unavailable` (your log bucket couldn't be
              # written, so the output wasn't stored), or `size_cap_reached` (the sandbox's
              # output passed the size cap).
              reason:,
              # How many lines are missing; `null` when unknown.
              records:,
              # Which output stream a line came from.
              stream:,
              # End of the missing range; `null` when unknown.
              to_ts:,
              type: :gap
            )
            end

            sig do
              override.returns(
                {
                  from_ts: T.nilable(Time),
                  position: String,
                  reason:
                    Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol,
                  records: T.nilable(Integer),
                  stream: T.nilable(Telnyx::AI::LogStream::TaggedSymbol),
                  to_ts: T.nilable(Time),
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # Why the output isn't there: `expired` (past its retention, removed from your
            # bucket, or changed there), `log_bucket_unavailable` (your log bucket couldn't be
            # written, so the output wasn't stored), or `size_cap_reached` (the sandbox's
            # output passed the size cap).
            module Reason
              extend Telnyx::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              EXPIRED =
                T.let(
                  :expired,
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol
                )
              LOG_BUCKET_UNAVAILABLE =
                T.let(
                  :log_bucket_unavailable,
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol
                )
              SIZE_CAP_REACHED =
                T.let(
                  :size_cap_reached,
                  Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Gap::Reason::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data::Variants
              ]
            )
          end
          def self.variants
          end
        end

        class Meta < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta,
                Telnyx::Internal::AnyHash
              )
            end

          # Value to pass as `page[after]` to get the next page. `null` means you have
          # reached the end of the output available so far.
          sig { returns(T.nilable(String)) }
          attr_accessor :next_page_after

          # Records per page.
          sig { returns(Integer) }
          attr_accessor :page_size

          # Pagination metadata for log reads, which page by cursor. A growing log can't be
          # numbered or counted stably, so there's no `page_number`, `total_pages` or
          # `total_results`.
          sig do
            params(
              next_page_after: T.nilable(String),
              page_size: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # Value to pass as `page[after]` to get the next page. `null` means you have
            # reached the end of the output available so far.
            next_page_after:,
            # Records per page.
            page_size:
          )
          end

          sig do
            override.returns(
              { next_page_after: T.nilable(String), page_size: Integer }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
