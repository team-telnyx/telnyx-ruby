# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        # `starting` → `running` → `exited`. `failed`: the process was never confirmed
        # started (see `reason`: `sandbox_terminated`, `agent_unavailable`, `cancelled` or
        # `agent_error`). An `agent_unavailable` or `cancelled` exec can still move on to
        # `running`, `exited` or `terminated` if its start did reach the sandbox.
        # `terminated`: the process was stopped because the sandbox ended or the exec's
        # `timeout` was reached.
        module ExecStatus
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::AI::Sandboxes::ExecStatus) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STARTING =
            T.let(:starting, Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol)
          RUNNING =
            T.let(:running, Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol)
          EXITED =
            T.let(:exited, Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol)
          FAILED =
            T.let(:failed, Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol)
          TERMINATED =
            T.let(:terminated, Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::AI::Sandboxes::ExecStatus::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
