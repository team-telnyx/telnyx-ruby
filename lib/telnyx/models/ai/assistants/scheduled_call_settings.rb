# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Assistants
        class ScheduledCallSettings < Telnyx::Internal::Type::BaseModel
          # @!attribute sip_region
          #   SIP region passed to Telnyx when initiating an outbound call. Values match the
          #   Telnyx TeXML `SipRegion` parameter exactly. Telnyx defaults to `US` when
          #   omitted.
          #
          #   @return [Symbol, Telnyx::Models::AI::Assistants::SipRegion, nil]
          optional :sip_region, enum: -> { Telnyx::AI::Assistants::SipRegion }

          # @!method initialize(sip_region: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Assistants::ScheduledCallSettings} for more details.
          #
          #   Per-call telephony overrides applied when a scheduled phone-call event
          #   dispatches. Phone-call events only. New per-call dispatch options should be
          #   added here rather than as top-level event fields.
          #
          #   @param sip_region [Symbol, Telnyx::Models::AI::Assistants::SipRegion] SIP region passed to Telnyx when initiating an outbound call. Values
        end
      end
    end
  end
end
