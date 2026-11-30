# frozen_string_literal: true

module Telnyx
  module Models
    module PhoneNumbers
      # @see Telnyx::Resources::PhoneNumbers::Actions#enable_emergency
      class ActionEnableEmergencyResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings, nil]
        optional :data, -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings }

        # @!method initialize(data: nil)
        #   @param data [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings]
      end
    end
  end
end
