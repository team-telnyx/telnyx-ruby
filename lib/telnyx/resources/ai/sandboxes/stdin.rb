# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Create, find, wait for, tag and terminate sandboxes, and close the main
        # process's stdin.
        class Stdin
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AI::Sandboxes::StdinCloseParams} for more details.
          #
          # Sends EOF to the stdin of the sandbox's main process, as the attach WebSocket's
          # `stdin_eof` message does: the process sees it once the input already accepted
          # has been written. Disconnecting from the attach WebSocket never sends EOF.
          # Closing it twice changes nothing.
          #
          # @overload close(sandbox_id, idempotency_key: nil, request_options: {})
          #
          # @param sandbox_id [String] Sandbox ID (`sb-…`).
          #
          # @param idempotency_key [String] Optional client-chosen key (e.g. a UUID, at most 255 characters) that makes the
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AI::SandboxRespData]
          #
          # @see Telnyx::Models::AI::Sandboxes::StdinCloseParams
          def close(sandbox_id, params = {})
            parsed, options = Telnyx::AI::Sandboxes::StdinCloseParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["ai/sandboxes/%1$s/stdin/close", sandbox_id],
              headers: parsed.transform_keys(idempotency_key: "idempotency-key"),
              model: Telnyx::AI::SandboxRespData,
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
