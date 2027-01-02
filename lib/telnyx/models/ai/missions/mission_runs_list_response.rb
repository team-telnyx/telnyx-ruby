# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Missions
        class MissionRunsListResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Array<Telnyx::Models::AI::Missions::MissionRunData>]
          required :data, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::Missions::MissionRunData] }

          # @!attribute meta
          #
          #   @return [Telnyx::Models::AI::InferenceMissionsMeta]
          required :meta, -> { Telnyx::AI::InferenceMissionsMeta }

          # @!method initialize(data:, meta:)
          #   @param data [Array<Telnyx::Models::AI::Missions::MissionRunData>]
          #   @param meta [Telnyx::Models::AI::InferenceMissionsMeta]
        end
      end

      MissionRunsListResponse = Missions::MissionRunsListResponse
    end
  end
end
