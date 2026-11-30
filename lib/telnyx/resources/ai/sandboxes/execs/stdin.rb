# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      class Sandboxes
        class Execs
          # Run commands in a running sandbox.
          class Stdin
            # Some parameter documentations has been truncated, see
            # {Telnyx::Models::AI::Sandboxes::Execs::StdinCloseParams} for more details.
            #
            # Sends EOF to the exec's stdin, as the exec attach WebSocket's `stdin_eof`
            # message does: the process sees it once the input already accepted has been
            # written. Disconnecting never sends EOF; a process reading stdin keeps waiting
            # until you call this. Closing it twice, or on an exec that ended, changes
            # nothing.
            #
            # An exec still `starting` is started first. While your organization's sandboxes
            # are disabled, that's refused with `sandboxes_disabled`.
            #
            # @overload close(exec_id, sandbox_id:, idempotency_key: nil, request_options: {})
            #
            # @param exec_id [String] Path param: Exec ID (`exec-…`).
            #
            # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
            #
            # @param idempotency_key [String] Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters) t
            #
            # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Telnyx::Models::AI::Sandboxes::ExecRespData]
            #
            # @see Telnyx::Models::AI::Sandboxes::Execs::StdinCloseParams
            def close(exec_id, params)
              parsed, options = Telnyx::AI::Sandboxes::Execs::StdinCloseParams.dump_request(params)
              sandbox_id =
                parsed.delete(:sandbox_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                method: :post,
                path: ["ai/sandboxes/%1$s/execs/%2$s/stdin/close", sandbox_id, exec_id],
                headers: parsed.transform_keys(idempotency_key: "idempotency-key"),
                model: Telnyx::AI::Sandboxes::ExecRespData,
                options: options
              )
            end

            # @api private
            #
            # @param client [Telnyx::Client]
            def initialize(client:)
              @client = client
            end
          end
        end
      end
    end
  end
end
