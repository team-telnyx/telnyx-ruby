# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Assistants
        # SIP region passed to Telnyx when initiating an outbound call. Values match the
        # Telnyx TeXML `SipRegion` parameter exactly. Telnyx defaults to `US` when
        # omitted.
        module SipRegion
          extend Telnyx::Internal::Type::Enum

          US = :US
          EUROPE = :Europe
          CANADA = :Canada
          AUSTRALIA = :Australia
          MIDDLE_EAST = :"Middle East"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
