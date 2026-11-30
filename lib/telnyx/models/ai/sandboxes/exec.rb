# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#list
        class Exec < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   Exec ID (`exec-…`).
          #
          #   @return [String]
          required :id, String

          # @!attribute command
          #   Argv.
          #
          #   @return [Array<String>]
          required :command, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute created_at
          #   When it was started.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute env
          #   The extra environment variables given.
          #
          #   @return [Hash{Symbol=>String}]
          required :env, Telnyx::Internal::Type::HashOf[String]

          # @!attribute exit_code
          #   Set once `exited`. A process killed by a signal reports 128 + the signal number
          #   (e.g. 137 for SIGKILL).
          #
          #   @return [Integer, nil]
          required :exit_code, Integer, nil?: true

          # @!attribute finished_at
          #   When it ended.
          #
          #   @return [Time, nil]
          required :finished_at, Time, nil?: true

          # @!attribute reason
          #   Why an exec is `failed` or `terminated`:
          #
          #   - `sandbox_terminated`: the sandbox ended (or was ending) first;
          #   - `timeout`: the exec's `timeout` was reached;
          #   - `agent_unavailable`: the sandbox didn't confirm the start in time;
          #   - `cancelled`: killed with `SIGKILL` before its start was confirmed. If the
          #     start had in fact reached the sandbox, the exec moves on to what really ran,
          #     then exits from the kill;
          #   - `agent_error`: the sandbox returned an inconsistent answer.
          #
          #   @return [Symbol, Telnyx::Models::AI::Sandboxes::Exec::Reason, nil]
          required :reason, enum: -> { Telnyx::AI::Sandboxes::Exec::Reason }, nil?: true

          # @!attribute sandbox_id
          #   The sandbox it runs in.
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute status
          #   `starting` → `running` → `exited`. `failed`: the process was never confirmed
          #   started (see `reason`: `sandbox_terminated`, `agent_unavailable`, `cancelled` or
          #   `agent_error`). An `agent_unavailable` or `cancelled` exec can still move on to
          #   `running`, `exited` or `terminated` if its start did reach the sandbox.
          #   `terminated`: the process was stopped because the sandbox ended or the exec's
          #   `timeout` was reached.
          #
          #   @return [Symbol, Telnyx::Models::AI::Sandboxes::ExecStatus]
          required :status, enum: -> { Telnyx::AI::Sandboxes::ExecStatus }

          # @!attribute timeout
          #   Exec timeout in seconds, if set.
          #
          #   @return [Integer, nil]
          required :timeout, Integer, nil?: true

          # @!attribute workdir
          #   Working directory: the one given, else the sandbox's. `null` when neither is
          #   known: the sandbox was created without `workdir` and its image's wasn't read.
          #
          #   @return [String, nil]
          required :workdir, String, nil?: true

          # @!method initialize(id:, command:, created_at:, env:, exit_code:, finished_at:, reason:, sandbox_id:, status:, timeout:, workdir:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::Exec} for more details.
          #
          #   A process started in a sandbox. It keeps running when clients disconnect. Execs
          #   live as long as their sandbox.
          #
          #   @param id [String] Exec ID (`exec-…`).
          #
          #   @param command [Array<String>] Argv.
          #
          #   @param created_at [Time] When it was started.
          #
          #   @param env [Hash{Symbol=>String}] The extra environment variables given.
          #
          #   @param exit_code [Integer, nil] Set once `exited`. A process killed by a signal reports 128 + the signal number
          #
          #   @param finished_at [Time, nil] When it ended.
          #
          #   @param reason [Symbol, Telnyx::Models::AI::Sandboxes::Exec::Reason, nil] Why an exec is `failed` or `terminated`:
          #
          #   @param sandbox_id [String] The sandbox it runs in.
          #
          #   @param status [Symbol, Telnyx::Models::AI::Sandboxes::ExecStatus] `starting` → `running` → `exited`. `failed`: the process was never confirmed sta
          #
          #   @param timeout [Integer, nil] Exec timeout in seconds, if set.
          #
          #   @param workdir [String, nil] Working directory: the one given, else the sandbox's. `null` when neither is kno

          # Why an exec is `failed` or `terminated`:
          #
          # - `sandbox_terminated`: the sandbox ended (or was ending) first;
          # - `timeout`: the exec's `timeout` was reached;
          # - `agent_unavailable`: the sandbox didn't confirm the start in time;
          # - `cancelled`: killed with `SIGKILL` before its start was confirmed. If the
          #   start had in fact reached the sandbox, the exec moves on to what really ran,
          #   then exits from the kill;
          # - `agent_error`: the sandbox returned an inconsistent answer.
          #
          # @see Telnyx::Models::AI::Sandboxes::Exec#reason
          module Reason
            extend Telnyx::Internal::Type::Enum

            SANDBOX_TERMINATED = :sandbox_terminated
            TIMEOUT = :timeout
            AGENT_UNAVAILABLE = :agent_unavailable
            CANCELLED = :cancelled
            AGENT_ERROR = :agent_error

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
