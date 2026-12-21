# frozen_string_literal: true

module Telnyx
  module Models
    module PhoneNumbers
      class NumbersPhoneNumberWithVoiceSettings < Telnyx::Internal::Type::BaseModel
        # @!attribute call_forwarding
        #   The call forwarding settings for a phone number.
        #
        #   @return [Telnyx::Models::PhoneNumbers::CallForwarding, nil]
        optional :call_forwarding, -> { Telnyx::PhoneNumbers::CallForwarding }

        # @!attribute call_recording
        #   The call recording settings for a phone number.
        #
        #   @return [Telnyx::Models::PhoneNumbers::CallRecording, nil]
        optional :call_recording, -> { Telnyx::PhoneNumbers::CallRecording }

        # @!attribute caller_id_name_enabled
        #   Enables inbound caller name lookup for calls to this phone number. Turning
        #   lookup off retains the saved lookup tier.
        #
        #   @return [Boolean, nil]
        optional :caller_id_name_enabled, Telnyx::Internal::Type::Boolean

        # @!attribute caller_id_name_lookup_tier
        #   The inbound caller name lookup tier. The initial tier is `standard`. This
        #   setting applies when `caller_id_name_enabled` is true. The field may be omitted
        #   when tier selection is unavailable.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier, nil]
        optional :caller_id_name_lookup_tier,
                 enum: -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier }

        # @!attribute cnam_listing
        #   The CNAM listing settings for a phone number. See the
        #   [Caller ID & CNAM guide](https://developers.telnyx.com/docs/numbers/phone-numbers/caller-id-cnam)
        #   for setup steps and coverage details.
        #
        #   @return [Telnyx::Models::PhoneNumbers::NumbersCnamListing, nil]
        optional :cnam_listing, -> { Telnyx::PhoneNumbers::NumbersCnamListing }

        # @!attribute connection_id
        #   Identifies the connection associated with this phone number.
        #
        #   @return [String, nil]
        optional :connection_id, String

        # @!attribute customer_reference
        #   A customer reference string for customer look ups.
        #
        #   @return [String, nil]
        optional :customer_reference, String

        # @!attribute emergency
        #   The emergency services settings for a phone number.
        #
        #   @return [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency, nil]
        optional :emergency, -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency }

        # @!attribute inbound_call_screening
        #   The inbound_call_screening setting is a phone number configuration option
        #   variable that allows users to configure their settings to block or flag
        #   fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
        #   feature has an additional per-number monthly cost associated with it.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening, nil]
        optional :inbound_call_screening,
                 enum: -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening }

        # @!attribute media_features
        #   The media features settings for a phone number.
        #
        #   @return [Telnyx::Models::PhoneNumbers::MediaFeatures, nil]
        optional :media_features, -> { Telnyx::PhoneNumbers::MediaFeatures }

        # @!attribute tech_prefix_enabled
        #   Controls whether a tech prefix is enabled for this phone number.
        #
        #   @return [Boolean, nil]
        optional :tech_prefix_enabled, Telnyx::Internal::Type::Boolean

        # @!attribute translated_number
        #   This field allows you to rewrite the destination number of an inbound call
        #   before the call is routed to you. The value of this field may be any
        #   alphanumeric value, and the value will replace the number originally dialed.
        #
        #   @return [String, nil]
        optional :translated_number, String

        # @!attribute usage_payment_method
        #   Controls whether a number is billed per minute or uses your concurrent channels.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod, nil]
        optional :usage_payment_method,
                 enum: -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod }

        response_only do
          # @!attribute id
          #   Identifies the type of resource.
          #
          #   @return [String, nil]
          optional :id, String

          # @!attribute phone_number
          #   The phone number in +E164 format.
          #
          #   @return [String, nil]
          optional :phone_number, String

          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [String, nil]
          optional :record_type, String
        end

        # @!method initialize(id: nil, call_forwarding: nil, call_recording: nil, caller_id_name_enabled: nil, caller_id_name_lookup_tier: nil, cnam_listing: nil, connection_id: nil, customer_reference: nil, emergency: nil, inbound_call_screening: nil, media_features: nil, phone_number: nil, record_type: nil, tech_prefix_enabled: nil, translated_number: nil, usage_payment_method: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings} for more
        #   details.
        #
        #   @param id [String] Identifies the type of resource.
        #
        #   @param call_forwarding [Telnyx::Models::PhoneNumbers::CallForwarding] The call forwarding settings for a phone number.
        #
        #   @param call_recording [Telnyx::Models::PhoneNumbers::CallRecording] The call recording settings for a phone number.
        #
        #   @param caller_id_name_enabled [Boolean] Enables inbound caller name lookup for calls to this phone number. Turning looku
        #
        #   @param caller_id_name_lookup_tier [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier] The inbound caller name lookup tier. The initial tier is `standard`. This settin
        #
        #   @param cnam_listing [Telnyx::Models::PhoneNumbers::NumbersCnamListing] The CNAM listing settings for a phone number. See the [Caller ID & CNAM guide](h
        #
        #   @param connection_id [String] Identifies the connection associated with this phone number.
        #
        #   @param customer_reference [String] A customer reference string for customer look ups.
        #
        #   @param emergency [Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency] The emergency services settings for a phone number.
        #
        #   @param inbound_call_screening [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening] The inbound_call_screening setting is a phone number configuration option variab
        #
        #   @param media_features [Telnyx::Models::PhoneNumbers::MediaFeatures] The media features settings for a phone number.
        #
        #   @param phone_number [String] The phone number in +E164 format.
        #
        #   @param record_type [String] Identifies the type of the resource.
        #
        #   @param tech_prefix_enabled [Boolean] Controls whether a tech prefix is enabled for this phone number.
        #
        #   @param translated_number [String] This field allows you to rewrite the destination number of an inbound call befor
        #
        #   @param usage_payment_method [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod] Controls whether a number is billed per minute or uses your concurrent channels.

        # The inbound caller name lookup tier. The initial tier is `standard`. This
        # setting applies when `caller_id_name_enabled` is true. The field may be omitted
        # when tier selection is unavailable.
        #
        # @see Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings#caller_id_name_lookup_tier
        module CallerIDNameLookupTier
          extend Telnyx::Internal::Type::Enum

          STANDARD = :standard
          ENHANCED = :enhanced

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings#emergency
        class Emergency < Telnyx::Internal::Type::BaseModel
          # @!attribute emergency_address_id
          #   Identifies the address to be used with emergency services.
          #
          #   @return [String, nil]
          optional :emergency_address_id, String

          # @!attribute emergency_enabled
          #   Allows you to enable or disable emergency services on the phone number. In order
          #   to enable emergency services, you must also set an emergency_address_id.
          #
          #   @return [Boolean, nil]
          optional :emergency_enabled, Telnyx::Internal::Type::Boolean

          # @!attribute emergency_status
          #   Represents the state of the number regarding emergency activation.
          #
          #   @return [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus, nil]
          optional :emergency_status,
                   enum: -> { Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus }

          response_only do
            # @!attribute pidflo_mime_enabled
            #   Whether dynamic emergency calling with PIDF-LO MIME is enabled for this phone
            #   number. If the field is omitted, the response does not report this setting.
            #
            #   @return [Boolean, nil]
            optional :pidflo_mime_enabled, Telnyx::Internal::Type::Boolean
          end

          # @!method initialize(emergency_address_id: nil, emergency_enabled: nil, emergency_status: nil, pidflo_mime_enabled: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency}
          #   for more details.
          #
          #   The emergency services settings for a phone number.
          #
          #   @param emergency_address_id [String] Identifies the address to be used with emergency services.
          #
          #   @param emergency_enabled [Boolean] Allows you to enable or disable emergency services on the phone number. In order
          #
          #   @param emergency_status [Symbol, Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus] Represents the state of the number regarding emergency activation.
          #
          #   @param pidflo_mime_enabled [Boolean] Whether dynamic emergency calling with PIDF-LO MIME is enabled for this phone nu

          # Represents the state of the number regarding emergency activation.
          #
          # @see Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency#emergency_status
          module EmergencyStatus
            extend Telnyx::Internal::Type::Enum

            DISABLED = :disabled
            ACTIVE = :active
            PROVISIONING = :provisioning
            DEPROVISIONING = :deprovisioning
            PROVISIONING_FAILED = :"provisioning-failed"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The inbound_call_screening setting is a phone number configuration option
        # variable that allows users to configure their settings to block or flag
        # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
        # feature has an additional per-number monthly cost associated with it.
        #
        # @see Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings#inbound_call_screening
        module InboundCallScreening
          extend Telnyx::Internal::Type::Enum

          DISABLED = :disabled
          REJECT_CALLS = :reject_calls
          FLAG_CALLS = :flag_calls

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Controls whether a number is billed per minute or uses your concurrent channels.
        #
        # @see Telnyx::Models::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings#usage_payment_method
        module UsagePaymentMethod
          extend Telnyx::Internal::Type::Enum

          PAY_PER_MINUTE = :"pay-per-minute"
          CHANNEL = :channel

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
