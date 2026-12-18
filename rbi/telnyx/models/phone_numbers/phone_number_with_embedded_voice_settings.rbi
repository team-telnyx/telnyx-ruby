# typed: strong

module Telnyx
  module Models
    PhoneNumberWithEmbeddedVoiceSettings =
      PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings

    module PhoneNumbers
      class PhoneNumberWithEmbeddedVoiceSettings < Telnyx::Models::NumbersPhoneNumberDetailed
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings)
        end
        attr_reader :voice

        sig do
          params(
            voice:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::OrHash
          ).void
        end
        attr_writer :voice

        sig do
          params(
            voice:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::OrHash
          ).returns(T.attached_class)
        end
        def self.new(voice:)
        end

        sig do
          override.returns(
            { voice: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings }
          )
        end
        def to_hash
        end
      end
    end
  end
end
