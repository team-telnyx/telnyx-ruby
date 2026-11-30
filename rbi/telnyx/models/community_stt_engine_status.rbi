# typed: strong

module Telnyx
  module Models
    # Whether the engine can serve traffic right now — independent of `visibility` and
    # `review_status`. `draft`: not yet approved (new and awaiting its first review,
    # rejected and awaiting a fix, or approved earlier and awaiting re-review after a
    # review-sensitive change). `active`: serving traffic. `disabled`: owner-paused,
    # reversible via `enable`. `suspended`: Telnyx-paused (an SLA or abuse action) —
    # the owner cannot clear this by calling `enable`; Telnyx can reinstate it.
    module CommunitySttEngineStatus
      extend Telnyx::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Telnyx::CommunitySttEngineStatus) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      DRAFT = T.let(:draft, Telnyx::CommunitySttEngineStatus::TaggedSymbol)
      ACTIVE = T.let(:active, Telnyx::CommunitySttEngineStatus::TaggedSymbol)
      DISABLED =
        T.let(:disabled, Telnyx::CommunitySttEngineStatus::TaggedSymbol)
      SUSPENDED =
        T.let(:suspended, Telnyx::CommunitySttEngineStatus::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Telnyx::CommunitySttEngineStatus::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end
