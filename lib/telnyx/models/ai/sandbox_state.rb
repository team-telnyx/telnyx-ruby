# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
      # `scheduled` → `starting` (pulling the image) → `running` → `terminated`. Any
      # non-terminal state can go straight to `terminated`, which is final.
      module SandboxState
        extend Telnyx::Internal::Type::Enum

        QUEUED = :queued
        PREPARING = :preparing
        SCHEDULED = :scheduled
        STARTING = :starting
        RUNNING = :running
        TERMINATED = :terminated

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
