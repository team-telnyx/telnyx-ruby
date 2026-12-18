# typed: strong

module Telnyx
  module Models
    module PhoneNumbers
      class ActionUpdateDisablePidfloMimeResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::PhoneNumbers::ActionUpdateDisablePidfloMimeResponse,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings)
        end
        attr_reader :data

        sig do
          params(
            data:
              Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings::OrHash
          ).void
        end
        attr_writer :data

        sig do
          params(
            data:
              Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings::OrHash
          ).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig do
          override.returns(
            { data: Telnyx::PhoneNumbers::PhoneNumberWithEmbeddedVoiceSettings }
          )
        end
        def to_hash
        end
      end
    end
  end
end
