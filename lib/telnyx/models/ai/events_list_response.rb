# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class EventsListResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Array<Telnyx::Models::AI::Missions::Runs::EventData>]
        required :data, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::Missions::Runs::EventData] }

        # @!attribute meta
        #
        #   @return [Telnyx::Models::AI::InferenceMissionsMeta]
        required :meta, -> { Telnyx::AI::InferenceMissionsMeta }

        # @!method initialize(data:, meta:)
        #   @param data [Array<Telnyx::Models::AI::Missions::Runs::EventData>]
        #   @param meta [Telnyx::Models::AI::InferenceMissionsMeta]
      end
    end
  end
end
