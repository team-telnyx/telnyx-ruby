# frozen_string_literal: true

module Telnyx
  module Models
    module PhoneNumbers
      # @see Telnyx::Resources::PhoneNumbers::Actions#update_disable_pidflo_mime
      class ActionUpdateDisablePidfloMimeResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [Telnyx::Models::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings]
        required :data, -> { Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings]
      end
    end
  end
end
