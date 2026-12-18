# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingBotLoginGroups#create
    class MeetingBotLoginGroupResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::MeetingBotLoginGroup]
      required :data, -> { Telnyx::MeetingBotLoginGroup }

      # @!method initialize(data:)
      #   @param data [Telnyx::Models::MeetingBotLoginGroup]
    end
  end
end
