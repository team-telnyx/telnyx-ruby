# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Run commands in a running sandbox.
        class Execs
          # Run commands in a running sandbox.
          # @return [Telnyx::Resources::AI::Sandboxes::Execs::Stdin]
          attr_reader :stdin

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AI::Sandboxes::ExecCreateParams} for more details.
          #
          # Starts a command inside a running sandbox and returns the exec at once:
          # `running`, or `exited` with its `exit_code` if it already finished. It doesn't
          # wait for the command or stream its output: attach to the exec's WebSocket for
          # its output and stdin, or wait for the exit code with
          # `GET /ai/sandboxes/{sandbox_id}/execs/{exec_id}?wait=…`.
          #
          # If the sandbox can't confirm the start within a few seconds (it may still be
          # starting up), the exec comes back `starting`, and the start completes in the
          # background: follow it with `GET /ai/sandboxes/{sandbox_id}/execs/{exec_id}`. A
          # start that can't be confirmed within 5 minutes ends `failed` with reason
          # `agent_unavailable`.
          #
          # The process keeps running when you disconnect. It uses the sandbox's working
          # directory and environment unless you override them.
          #
          # Send an `Idempotency-Key`: a retry with the same key returns the same exec
          # instead of starting the command twice, and completes a start that was still
          # `starting`.
          #
          # @overload create(sandbox_id, command:, env: nil, timeout: nil, workdir: nil, idempotency_key: nil, request_options: {})
          #
          # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
          #
          # @param command [Array<String>] Body param: Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments,
          #
          # @param env [Hash{Symbol=>String}] Body param: Extra environment variables on top of the sandbox's environment. Sam
          #
          # @param timeout [Integer, nil] Body param: Stop the process after this many seconds (status `terminated`, reaso
          #
          # @param workdir [String, nil] Body param: Absolute working directory (else `invalid_workdir`). Defaults to the
          #
          # @param idempotency_key [String] Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters) t
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AI::Sandboxes::ExecRespData]
          #
          # @see Telnyx::Models::AI::Sandboxes::ExecCreateParams
          def create(sandbox_id, params)
            parsed, options = Telnyx::AI::Sandboxes::ExecCreateParams.dump_request(params)
            header_params = {idempotency_key: "idempotency-key"}
            @client.request(
              method: :post,
              path: ["ai/sandboxes/%1$s/execs", sandbox_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Telnyx::AI::Sandboxes::ExecRespData,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AI::Sandboxes::ExecRetrieveParams} for more details.
          #
          # Returns the exec: `status`, `exit_code` and `reason`. With `wait`, it's a
          # long-poll: it returns as soon as the exec has ended, or after at most 10 s,
          # always with `200`; call again until `status` is `exited`, `failed` or
          # `terminated`. If the sandbox can't answer, you get the last known state.
          #
          # @overload retrieve(exec_id, sandbox_id:, wait: nil, request_options: {})
          #
          # @param exec_id [String] Path param: Exec ID (`exec-…`).
          #
          # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
          #
          # @param wait [Integer] Query param: Seconds to wait for the exec to end. `0` (default) returns at once;
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AI::Sandboxes::ExecRespData]
          #
          # @see Telnyx::Models::AI::Sandboxes::ExecRetrieveParams
          def retrieve(exec_id, params)
            parsed, options = Telnyx::AI::Sandboxes::ExecRetrieveParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            sandbox_id =
              parsed.delete(:sandbox_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["ai/sandboxes/%1$s/execs/%2$s", sandbox_id, exec_id],
              query: query,
              model: Telnyx::AI::Sandboxes::ExecRespData,
              options: options
            )
          end

          # Lists the sandbox's execs, newest first, optionally filtered by `status`. Works
          # on terminated sandboxes too, while they're readable. A status here may lag the
          # process by up to about 15 s; `GET /ai/sandboxes/{sandbox_id}/execs/{exec_id}`
          # asks the sandbox.
          #
          # @overload list(sandbox_id, page_number: nil, page_size: nil, status: nil, request_options: {})
          #
          # @param sandbox_id [String] Sandbox ID (`sb-…`).
          #
          # @param page_number [Integer] Page number (1-based).
          #
          # @param page_size [Integer] Number of items per page (max 100).
          #
          # @param status [Array<Symbol, Telnyx::Models::AI::Sandboxes::ExecStatus>] One or more statuses (repeat the parameter).
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AI::Sandboxes::Exec>]
          #
          # @see Telnyx::Models::AI::Sandboxes::ExecListParams
          def list(sandbox_id, params = {})
            parsed, options = Telnyx::AI::Sandboxes::ExecListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["ai/sandboxes/%1$s/execs", sandbox_id],
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::AI::Sandboxes::Exec,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AI::Sandboxes::ExecKillParams} for more details.
          #
          # Sends a signal to the exec's process group (default `SIGKILL`). It's
          # asynchronous: the response shows the exec as it is right after; with `SIGKILL`
          # it ends shortly after with `status` `exited` and `exit_code` 137 (128 + the
          # signal number). Signalling an exec that already ended changes nothing.
          #
          # An exec still `starting` can only be cancelled: `SIGKILL` makes sure the command
          # never runs (it ends `failed` with reason `cancelled`); another signal gets
          # `exec_not_started`. Retry once it's `running`.
          #
          # With an `Idempotency-Key`, a retry replays the first answer. Two overlapping
          # requests with the same key may both deliver the signal.
          #
          # @overload kill(exec_id, sandbox_id:, signal: nil, idempotency_key: nil, request_options: {})
          #
          # @param exec_id [String] Path param: Exec ID (`exec-…`).
          #
          # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
          #
          # @param signal [Symbol, Telnyx::Models::AI::Sandboxes::ExecKillParams::Signal] Body param: Default `SIGKILL`.
          #
          # @param idempotency_key [String] Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters) t
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AI::Sandboxes::ExecRespData]
          #
          # @see Telnyx::Models::AI::Sandboxes::ExecKillParams
          def kill(exec_id, params)
            parsed, options = Telnyx::AI::Sandboxes::ExecKillParams.dump_request(params)
            sandbox_id =
              parsed.delete(:sandbox_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            header_params = {idempotency_key: "idempotency-key"}
            @client.request(
              method: :post,
              path: ["ai/sandboxes/%1$s/execs/%2$s/kill", sandbox_id, exec_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Telnyx::AI::Sandboxes::ExecRespData,
              options: options
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
            @stdin = Telnyx::Resources::AI::Sandboxes::Execs::Stdin.new(client: client)
          end
        end
      end
    end
  end
end
