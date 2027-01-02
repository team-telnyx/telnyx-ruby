# frozen_string_literal: true

module Telnyx
  module Models
    module MeetingBotLoginGroups
      # @see Telnyx::Resources::MeetingBotLoginGroups::Logins#create
      class LoginCreateResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #   One bot account in a login group. Passwords, certificates, and private keys are
        #   never returned.
        #
        #   @return [Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin]
        required :data, -> { Telnyx::MeetingBotLoginGroups::MeetingBotLogin }

        # @!method initialize(data:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse} for more details.
        #
        #   @param data [Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin] One bot account in a login group. Passwords, certificates, and private keys are
      end
    end
  end
end
