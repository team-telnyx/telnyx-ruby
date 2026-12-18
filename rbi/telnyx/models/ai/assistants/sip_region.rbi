# typed: strong

module Telnyx
  module Models
    module AI
      module Assistants
        # SIP region passed to Telnyx when initiating an outbound call. Values match the
        # Telnyx TeXML `SipRegion` parameter exactly. Telnyx defaults to `US` when
        # omitted.
        module SipRegion
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::AI::Assistants::SipRegion) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          US = T.let(:US, Telnyx::AI::Assistants::SipRegion::TaggedSymbol)
          EUROPE =
            T.let(:Europe, Telnyx::AI::Assistants::SipRegion::TaggedSymbol)
          CANADA =
            T.let(:Canada, Telnyx::AI::Assistants::SipRegion::TaggedSymbol)
          AUSTRALIA =
            T.let(:Australia, Telnyx::AI::Assistants::SipRegion::TaggedSymbol)
          MIDDLE_EAST =
            T.let(
              :"Middle East",
              Telnyx::AI::Assistants::SipRegion::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::AI::Assistants::SipRegion::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
