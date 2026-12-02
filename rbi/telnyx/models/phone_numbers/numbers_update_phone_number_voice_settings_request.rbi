# typed: strong

module Telnyx
  module Models
    module PhoneNumbers
      class NumbersUpdatePhoneNumberVoiceSettingsRequest < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest,
              Telnyx::Internal::AnyHash
            )
          end

        # The call forwarding settings for a phone number.
        sig { returns(T.nilable(Telnyx::PhoneNumbers::CallForwarding)) }
        attr_reader :call_forwarding

        sig do
          params(
            call_forwarding: Telnyx::PhoneNumbers::CallForwarding::OrHash
          ).void
        end
        attr_writer :call_forwarding

        # The call recording settings for a phone number.
        sig { returns(T.nilable(Telnyx::PhoneNumbers::CallRecording)) }
        attr_reader :call_recording

        sig do
          params(
            call_recording: Telnyx::PhoneNumbers::CallRecording::OrHash
          ).void
        end
        attr_writer :call_recording

        # Enables inbound caller name lookup for calls to this phone number. Turning
        # lookup off retains the saved lookup tier.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :caller_id_name_enabled

        sig { params(caller_id_name_enabled: T::Boolean).void }
        attr_writer :caller_id_name_enabled

        # The inbound caller name lookup tier. The initial tier is `standard`. This
        # setting applies when `caller_id_name_enabled` is true. Omit this field to keep
        # the saved tier.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::OrSymbol
            )
          )
        end
        attr_reader :caller_id_name_lookup_tier

        sig do
          params(
            caller_id_name_lookup_tier:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::OrSymbol
          ).void
        end
        attr_writer :caller_id_name_lookup_tier

        # The CNAM listing settings for a phone number. See the
        # [Caller ID & CNAM guide](https://developers.telnyx.com/docs/numbers/phone-numbers/caller-id-cnam)
        # for setup steps and coverage details.
        sig { returns(T.nilable(Telnyx::PhoneNumbers::NumbersCnamListing)) }
        attr_reader :cnam_listing

        sig do
          params(
            cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing::OrHash
          ).void
        end
        attr_writer :cnam_listing

        # The inbound_call_screening setting is a phone number configuration option
        # variable that allows users to configure their settings to block or flag
        # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
        # feature has an additional per-number monthly cost associated with it.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::OrSymbol
            )
          )
        end
        attr_reader :inbound_call_screening

        sig do
          params(
            inbound_call_screening:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::OrSymbol
          ).void
        end
        attr_writer :inbound_call_screening

        # The media features settings for a phone number.
        sig { returns(T.nilable(Telnyx::PhoneNumbers::MediaFeatures)) }
        attr_reader :media_features

        sig do
          params(
            media_features: Telnyx::PhoneNumbers::MediaFeatures::OrHash
          ).void
        end
        attr_writer :media_features

        # Controls whether a tech prefix is enabled for this phone number.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :tech_prefix_enabled

        sig { params(tech_prefix_enabled: T::Boolean).void }
        attr_writer :tech_prefix_enabled

        # This field allows you to rewrite the destination number of an inbound call
        # before the call is routed to you. The value of this field may be any
        # alphanumeric value, and the value will replace the number originally dialed.
        sig { returns(T.nilable(String)) }
        attr_reader :translated_number

        sig { params(translated_number: String).void }
        attr_writer :translated_number

        # Controls whether a number is billed per minute or uses your concurrent channels.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::OrSymbol
            )
          )
        end
        attr_reader :usage_payment_method

        sig do
          params(
            usage_payment_method:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::OrSymbol
          ).void
        end
        attr_writer :usage_payment_method

        sig do
          params(
            call_forwarding: Telnyx::PhoneNumbers::CallForwarding::OrHash,
            call_recording: Telnyx::PhoneNumbers::CallRecording::OrHash,
            caller_id_name_enabled: T::Boolean,
            caller_id_name_lookup_tier:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::OrSymbol,
            cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing::OrHash,
            inbound_call_screening:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::OrSymbol,
            media_features: Telnyx::PhoneNumbers::MediaFeatures::OrHash,
            tech_prefix_enabled: T::Boolean,
            translated_number: String,
            usage_payment_method:
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The call forwarding settings for a phone number.
          call_forwarding: nil,
          # The call recording settings for a phone number.
          call_recording: nil,
          # Enables inbound caller name lookup for calls to this phone number. Turning
          # lookup off retains the saved lookup tier.
          caller_id_name_enabled: nil,
          # The inbound caller name lookup tier. The initial tier is `standard`. This
          # setting applies when `caller_id_name_enabled` is true. Omit this field to keep
          # the saved tier.
          caller_id_name_lookup_tier: nil,
          # The CNAM listing settings for a phone number. See the
          # [Caller ID & CNAM guide](https://developers.telnyx.com/docs/numbers/phone-numbers/caller-id-cnam)
          # for setup steps and coverage details.
          cnam_listing: nil,
          # The inbound_call_screening setting is a phone number configuration option
          # variable that allows users to configure their settings to block or flag
          # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
          # feature has an additional per-number monthly cost associated with it.
          inbound_call_screening: nil,
          # The media features settings for a phone number.
          media_features: nil,
          # Controls whether a tech prefix is enabled for this phone number.
          tech_prefix_enabled: nil,
          # This field allows you to rewrite the destination number of an inbound call
          # before the call is routed to you. The value of this field may be any
          # alphanumeric value, and the value will replace the number originally dialed.
          translated_number: nil,
          # Controls whether a number is billed per minute or uses your concurrent channels.
          usage_payment_method: nil
        )
        end

        sig do
          override.returns(
            {
              call_forwarding: Telnyx::PhoneNumbers::CallForwarding,
              call_recording: Telnyx::PhoneNumbers::CallRecording,
              caller_id_name_enabled: T::Boolean,
              caller_id_name_lookup_tier:
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::OrSymbol,
              cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing,
              inbound_call_screening:
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::OrSymbol,
              media_features: Telnyx::PhoneNumbers::MediaFeatures,
              tech_prefix_enabled: T::Boolean,
              translated_number: String,
              usage_payment_method:
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::OrSymbol
            }
          )
        end
        def to_hash
        end

        # The inbound caller name lookup tier. The initial tier is `standard`. This
        # setting applies when `caller_id_name_enabled` is true. Omit this field to keep
        # the saved tier.
        module CallerIDNameLookupTier
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STANDARD =
            T.let(
              :standard,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::TaggedSymbol
            )
          ENHANCED =
            T.let(
              :enhanced,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::CallerIDNameLookupTier::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The inbound_call_screening setting is a phone number configuration option
        # variable that allows users to configure their settings to block or flag
        # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
        # feature has an additional per-number monthly cost associated with it.
        module InboundCallScreening
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DISABLED =
            T.let(
              :disabled,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::TaggedSymbol
            )
          REJECT_CALLS =
            T.let(
              :reject_calls,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::TaggedSymbol
            )
          FLAG_CALLS =
            T.let(
              :flag_calls,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::InboundCallScreening::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Controls whether a number is billed per minute or uses your concurrent channels.
        module UsagePaymentMethod
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PAY_PER_MINUTE =
            T.let(
              :"pay-per-minute",
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::TaggedSymbol
            )
          CHANNEL =
            T.let(
              :channel,
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
