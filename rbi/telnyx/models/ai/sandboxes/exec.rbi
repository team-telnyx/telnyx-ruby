# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class Exec < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::AI::Sandboxes::Exec, Telnyx::Internal::AnyHash)
            end

          # Exec ID (`exec-…`).
          sig { returns(String) }
          attr_accessor :id

          # Argv.
          sig { returns(T::Array[String]) }
          attr_accessor :command

          # When it was started.
          sig { returns(Time) }
          attr_accessor :created_at

          # The extra environment variables given.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :env

          # Set once `exited`. A process killed by a signal reports 128 + the signal number
          # (e.g. 137 for SIGKILL).
          sig { returns(T.nilable(Integer)) }
          attr_accessor :exit_code

          # When it ended.
          sig { returns(T.nilable(Time)) }
          attr_accessor :finished_at

          # Why an exec is `failed` or `terminated`:
          #
          # - `sandbox_terminated`: the sandbox ended (or was ending) first;
          # - `timeout`: the exec's `timeout` was reached;
          # - `agent_unavailable`: the sandbox didn't confirm the start in time;
          # - `cancelled`: killed with `SIGKILL` before its start was confirmed. If the
          #   start had in fact reached the sandbox, the exec moves on to what really ran,
          #   then exits from the kill;
          # - `agent_error`: the sandbox returned an inconsistent answer.
          sig do
            returns(
              T.nilable(Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol)
            )
          end
          attr_accessor :reason

          # The sandbox it runs in.
          sig { returns(String) }
          attr_accessor :sandbox_id

          # `starting` → `running` → `exited`. `failed`: the process was never confirmed
          # started (see `reason`: `sandbox_terminated`, `agent_unavailable`, `cancelled` or
          # `agent_error`). An `agent_unavailable` or `cancelled` exec can still move on to
          # `running`, `exited` or `terminated` if its start did reach the sandbox.
          # `terminated`: the process was stopped because the sandbox ended or the exec's
          # `timeout` was reached.
          sig { returns(Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol) }
          attr_accessor :status

          # Exec timeout in seconds, if set.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :timeout

          # Working directory: the one given, else the sandbox's. `null` when neither is
          # known: the sandbox was created without `workdir` and its image's wasn't read.
          sig { returns(T.nilable(String)) }
          attr_accessor :workdir

          # A process started in a sandbox. It keeps running when clients disconnect. Execs
          # live as long as their sandbox.
          sig do
            params(
              id: String,
              command: T::Array[String],
              created_at: Time,
              env: T::Hash[Symbol, String],
              exit_code: T.nilable(Integer),
              finished_at: T.nilable(Time),
              reason: T.nilable(Telnyx::AI::Sandboxes::Exec::Reason::OrSymbol),
              sandbox_id: String,
              status: Telnyx::AI::Sandboxes::ExecStatus::OrSymbol,
              timeout: T.nilable(Integer),
              workdir: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Exec ID (`exec-…`).
            id:,
            # Argv.
            command:,
            # When it was started.
            created_at:,
            # The extra environment variables given.
            env:,
            # Set once `exited`. A process killed by a signal reports 128 + the signal number
            # (e.g. 137 for SIGKILL).
            exit_code:,
            # When it ended.
            finished_at:,
            # Why an exec is `failed` or `terminated`:
            #
            # - `sandbox_terminated`: the sandbox ended (or was ending) first;
            # - `timeout`: the exec's `timeout` was reached;
            # - `agent_unavailable`: the sandbox didn't confirm the start in time;
            # - `cancelled`: killed with `SIGKILL` before its start was confirmed. If the
            #   start had in fact reached the sandbox, the exec moves on to what really ran,
            #   then exits from the kill;
            # - `agent_error`: the sandbox returned an inconsistent answer.
            reason:,
            # The sandbox it runs in.
            sandbox_id:,
            # `starting` → `running` → `exited`. `failed`: the process was never confirmed
            # started (see `reason`: `sandbox_terminated`, `agent_unavailable`, `cancelled` or
            # `agent_error`). An `agent_unavailable` or `cancelled` exec can still move on to
            # `running`, `exited` or `terminated` if its start did reach the sandbox.
            # `terminated`: the process was stopped because the sandbox ended or the exec's
            # `timeout` was reached.
            status:,
            # Exec timeout in seconds, if set.
            timeout:,
            # Working directory: the one given, else the sandbox's. `null` when neither is
            # known: the sandbox was created without `workdir` and its image's wasn't read.
            workdir:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                command: T::Array[String],
                created_at: Time,
                env: T::Hash[Symbol, String],
                exit_code: T.nilable(Integer),
                finished_at: T.nilable(Time),
                reason:
                  T.nilable(Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol),
                sandbox_id: String,
                status: Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol,
                timeout: T.nilable(Integer),
                workdir: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # Why an exec is `failed` or `terminated`:
          #
          # - `sandbox_terminated`: the sandbox ended (or was ending) first;
          # - `timeout`: the exec's `timeout` was reached;
          # - `agent_unavailable`: the sandbox didn't confirm the start in time;
          # - `cancelled`: killed with `SIGKILL` before its start was confirmed. If the
          #   start had in fact reached the sandbox, the exec moves on to what really ran,
          #   then exits from the kill;
          # - `agent_error`: the sandbox returned an inconsistent answer.
          module Reason
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::AI::Sandboxes::Exec::Reason)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SANDBOX_TERMINATED =
              T.let(
                :sandbox_terminated,
                Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol
              )
            TIMEOUT =
              T.let(:timeout, Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol)
            AGENT_UNAVAILABLE =
              T.let(
                :agent_unavailable,
                Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol
              )
            CANCELLED =
              T.let(
                :cancelled,
                Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol
              )
            AGENT_ERROR =
              T.let(
                :agent_error,
                Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Telnyx::AI::Sandboxes::Exec::Reason::TaggedSymbol]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
