# frozen_string_literal: true

module Telnyx
  module Models
    module PhoneNumbers
      class PhoneNumberWithEmbeddedVoiceSettings < Telnyx::Models::NumbersPhoneNumberDetailed
        # @!attribute voice
        #
        #   @return [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings]
        required :voice, -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings }

        # @!method initialize(voice:)
        #   @param voice [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings]
      end
    end

    PhoneNumberWithEmbeddedVoiceSettings = PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings
  end
end
