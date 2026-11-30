# typed: strong

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Run commands in a running sandbox.
        class Execs
          # Run commands in a running sandbox.
          sig { returns(Telnyx::Resources::AI::Sandboxes::Execs::Stdin) }
          attr_reader :stdin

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
          sig do
            params(
              sandbox_id: String,
              command: T::Array[String],
              env: T::Hash[Symbol, String],
              timeout: T.nilable(Integer),
              workdir: T.nilable(String),
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::AI::Sandboxes::ExecRespData)
          end
          def create(
            # Path param: Sandbox ID (`sb-…`).
            sandbox_id,
            # Body param: Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments,
            # each at most 131071 bytes in UTF-8, at most 1 MiB in total, with no NUL byte
            # (else `invalid_command`).
            command:,
            # Body param: Extra environment variables on top of the sandbox's environment.
            # Same rules as on create: POSIX names, no `TELNYX_SANDBOX_` prefix, size limits
            # (else `invalid_env`).
            env: nil,
            # Body param: Stop the process after this many seconds (status `terminated`,
            # reason `timeout`). Default: no limit. At most 2147483647 (about 68 years); it
            # never outlives the sandbox.
            timeout: nil,
            # Body param: Absolute working directory (else `invalid_workdir`). Defaults to the
            # sandbox's working directory.
            workdir: nil,
            # Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters)
            # that makes the call safe to retry. Within 24 h, the same key with the same
            # request returns the stored response instead of acting twice; the same key with a
            # different request fails with `idempotency_key_reused`; a request with a key
            # that's still being processed fails with `request_in_progress`.
            idempotency_key: nil,
            request_options: {}
          )
          end

          # Returns the exec: `status`, `exit_code` and `reason`. With `wait`, it's a
          # long-poll: it returns as soon as the exec has ended, or after at most 10 s,
          # always with `200`; call again until `status` is `exited`, `failed` or
          # `terminated`. If the sandbox can't answer, you get the last known state.
          sig do
            params(
              exec_id: String,
              sandbox_id: String,
              wait: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::AI::Sandboxes::ExecRespData)
          end
          def retrieve(
            # Path param: Exec ID (`exec-…`).
            exec_id,
            # Path param: Sandbox ID (`sb-…`).
            sandbox_id:,
            # Query param: Seconds to wait for the exec to end. `0` (default) returns at once;
            # the server waits at most 10 s and clamps larger values.
            wait: nil,
            request_options: {}
          )
          end

          # Lists the sandbox's execs, newest first, optionally filtered by `status`. Works
          # on terminated sandboxes too, while they're readable. A status here may lag the
          # process by up to about 15 s; `GET /ai/sandboxes/{sandbox_id}/execs/{exec_id}`
          # asks the sandbox.
          sig do
            params(
              sandbox_id: String,
              page_number: Integer,
              page_size: Integer,
              status: T::Array[Telnyx::AI::Sandboxes::ExecStatus::OrSymbol],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::AI::Sandboxes::Exec
              ]
            )
          end
          def list(
            # Sandbox ID (`sb-…`).
            sandbox_id,
            # Page number (1-based).
            page_number: nil,
            # Number of items per page (max 100).
            page_size: nil,
            # One or more statuses (repeat the parameter).
            status: nil,
            request_options: {}
          )
          end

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
          sig do
            params(
              exec_id: String,
              sandbox_id: String,
              signal: Telnyx::AI::Sandboxes::ExecKillParams::Signal::OrSymbol,
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::AI::Sandboxes::ExecRespData)
          end
          def kill(
            # Path param: Exec ID (`exec-…`).
            exec_id,
            # Path param: Sandbox ID (`sb-…`).
            sandbox_id:,
            # Body param: Default `SIGKILL`.
            signal: nil,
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
