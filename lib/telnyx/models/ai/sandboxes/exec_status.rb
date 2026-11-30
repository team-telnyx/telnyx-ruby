# frozen_string_literal: true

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

          STARTING = :starting
          RUNNING = :running
          EXITED = :exited
          FAILED = :failed
          TERMINATED = :terminated

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
