# typed: strong

module Telnyx
  module Models
    module AI
      # Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
      # `scheduled` → `starting` (pulling the image) → `running` → `terminated`. Any
      # non-terminal state can go straight to `terminated`, which is final.
      module SandboxState
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Telnyx::AI::SandboxState) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QUEUED = T.let(:queued, Telnyx::AI::SandboxState::TaggedSymbol)
        PREPARING = T.let(:preparing, Telnyx::AI::SandboxState::TaggedSymbol)
        SCHEDULED = T.let(:scheduled, Telnyx::AI::SandboxState::TaggedSymbol)
        STARTING = T.let(:starting, Telnyx::AI::SandboxState::TaggedSymbol)
        RUNNING = T.let(:running, Telnyx::AI::SandboxState::TaggedSymbol)
        TERMINATED = T.let(:terminated, Telnyx::AI::SandboxState::TaggedSymbol)

        sig do
          override.returns(T::Array[Telnyx::AI::SandboxState::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
