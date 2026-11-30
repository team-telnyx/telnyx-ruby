# typed: strong

module Telnyx
  module Resources
    class AI
      class Sandboxes
        class Execs
          # Run commands in a running sandbox.
          class Stdin
            # Sends EOF to the exec's stdin, as the exec attach WebSocket's `stdin_eof`
            # message does: the process sees it once the input already accepted has been
            # written. Disconnecting never sends EOF; a process reading stdin keeps waiting
            # until you call this. Closing it twice, or on an exec that ended, changes
            # nothing.
            #
            # An exec still `starting` is started first. While your organization's sandboxes
            # are disabled, that's refused with `sandboxes_disabled`.
            sig do
              params(
                exec_id: String,
                sandbox_id: String,
                idempotency_key: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(Telnyx::AI::Sandboxes::ExecRespData)
            end
            def close(
              # Path param: Exec ID (`exec-…`).
              exec_id,
              # Path param: Sandbox ID (`sb-…`).
              sandbox_id:,
              # Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters)
              # that makes the call safe to retry. Within 24 h, the same key with the same
              # request returns the stored response instead of acting twice; the same key with a
              # different request fails with `idempotency_key_reused`; a request with a key
              # that's still being processed fails with `request_in_progress`.
              idempotency_key: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Telnyx::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
