# typed: strong

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Create, find, wait for, tag and terminate sandboxes, and close the main
        # process's stdin.
        class Stdin
          # Sends EOF to the stdin of the sandbox's main process, as the attach WebSocket's
          # `stdin_eof` message does: the process sees it once the input already accepted
          # has been written. Disconnecting from the attach WebSocket never sends EOF.
          # Closing it twice changes nothing.
          sig do
            params(
              sandbox_id: String,
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::AI::SandboxRespData)
          end
          def close(
            # Sandbox ID (`sb-…`).
            sandbox_id,
            # Optional client-chosen key (e.g. a UUID, at most 255 characters) that makes the
            # call safe to retry. Within 24 h, the same key with the same request returns the
            # stored response instead of acting twice; the same key with a different request
            # fails with `idempotency_key_reused`; a request with a key that's still being
            # processed fails with `request_in_progress`.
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
