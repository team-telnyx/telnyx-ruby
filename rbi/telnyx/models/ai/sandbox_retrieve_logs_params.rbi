# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRetrieveLogsParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AI::SandboxRetrieveLogsParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :sandbox_id

        # `false`: one page of stored output as JSON. `true`: a Server-Sent Events stream
        # of the stored output, then new output as it's stored, until the sandbox ends.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :follow

        sig { params(follow: T::Boolean).void }
        attr_writer :follow

        # Continue after this position (`meta.next_page_after`, or an event `id`). Omit it
        # to start at the beginning of the retained log.
        sig { returns(T.nilable(String)) }
        attr_reader :page_after

        sig { params(page_after: String).void }
        attr_writer :page_after

        # Entries per page (max 100); `follow=false` only.
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        # Only `stdout` or only `stderr` (and the gaps that touch it), with either value
        # of `follow`.
        sig { returns(T.nilable(Telnyx::AI::LogStream::OrSymbol)) }
        attr_reader :stream

        sig { params(stream: Telnyx::AI::LogStream::OrSymbol).void }
        attr_writer :stream

        sig { returns(T.nilable(String)) }
        attr_reader :last_event_id

        sig { params(last_event_id: String).void }
        attr_writer :last_event_id

        sig do
          params(
            sandbox_id: String,
            follow: T::Boolean,
            page_after: String,
            page_size: Integer,
            stream: Telnyx::AI::LogStream::OrSymbol,
            last_event_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          sandbox_id:,
          # `false`: one page of stored output as JSON. `true`: a Server-Sent Events stream
          # of the stored output, then new output as it's stored, until the sandbox ends.
          follow: nil,
          # Continue after this position (`meta.next_page_after`, or an event `id`). Omit it
          # to start at the beginning of the retained log.
          page_after: nil,
          # Entries per page (max 100); `follow=false` only.
          page_size: nil,
          # Only `stdout` or only `stderr` (and the gaps that touch it), with either value
          # of `follow`.
          stream: nil,
          last_event_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              sandbox_id: String,
              follow: T::Boolean,
              page_after: String,
              page_size: Integer,
              stream: Telnyx::AI::LogStream::OrSymbol,
              last_event_id: String,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
