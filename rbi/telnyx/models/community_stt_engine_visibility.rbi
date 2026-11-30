# typed: strong

module Telnyx
  module Models
    # `private`: listed only for the owning organization, and usable only by it while
    # `status` is `draft` or `active`. `public`: once `status` is `active`, listed for
    # every organization via `GET /stt_integrations/discoverable` and usable by any
    # organization, by the engine's `name`. A public engine that is not `active`
    # (`draft`, `disabled` or `suspended`) is not usable by other organizations.
    module CommunitySttEngineVisibility
      extend Telnyx::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, Telnyx::CommunitySttEngineVisibility) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      PRIVATE =
        T.let(:private, Telnyx::CommunitySttEngineVisibility::TaggedSymbol)
      PUBLIC =
        T.let(:public, Telnyx::CommunitySttEngineVisibility::TaggedSymbol)

      sig do
        override.returns(
          T::Array[Telnyx::CommunitySttEngineVisibility::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end
