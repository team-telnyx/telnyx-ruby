# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingBotLoginGroups#list
    class MeetingBotLoginGroupListResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::MeetingBotLoginGroup>]
      required :data, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::MeetingBotLoginGroup] }

      # @!method initialize(data:)
      #   @param data [Array<Telnyx::Models::MeetingBotLoginGroup>]
    end
  end
end
