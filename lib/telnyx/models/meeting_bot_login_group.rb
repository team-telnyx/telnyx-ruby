# frozen_string_literal: true

module Telnyx
  module Models
    class MeetingBotLoginGroup < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #   Login group ID: `blg_` followed by 16 letters or digits.
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute logins
      #
      #   @return [Array<Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin>]
      required :logins, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::MeetingBotLoginGroups::MeetingBotLogin] }

      # @!attribute name
      #   Group name, unique per platform within the account.
      #
      #   @return [String]
      required :name, String

      # @!attribute platform
      #   The meeting platform the group's accounts sign in to.
      #
      #   @return [Symbol, Telnyx::Models::MeetingBotLoginGroup::Platform]
      required :platform, enum: -> { Telnyx::MeetingBotLoginGroup::Platform }

      # @!method initialize(id:, created_at:, logins:, name:, platform:)
      #   @param id [String] Login group ID: `blg_` followed by 16 letters or digits.
      #
      #   @param created_at [Time]
      #
      #   @param logins [Array<Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin>]
      #
      #   @param name [String] Group name, unique per platform within the account.
      #
      #   @param platform [Symbol, Telnyx::Models::MeetingBotLoginGroup::Platform] The meeting platform the group's accounts sign in to.

      # The meeting platform the group's accounts sign in to.
      #
      # @see Telnyx::Models::MeetingBotLoginGroup#platform
      module Platform
        extend Telnyx::Internal::Type::Enum

        GOOGLE_MEET = :google_meet
        TEAMS = :teams

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
