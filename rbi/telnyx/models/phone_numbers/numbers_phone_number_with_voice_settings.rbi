# typed: strong

module Telnyx
  module Models
    module PhoneNumbers
      class NumbersPhoneNumberWithVoiceSettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings,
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
        # setting applies when `caller_id_name_enabled` is true. The field may be omitted
        # when tier selection is unavailable.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::TaggedSymbol
            )
          )
        end
        attr_reader :caller_id_name_lookup_tier

        sig do
          params(
            caller_id_name_lookup_tier:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::OrSymbol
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

        # Identifies the connection associated with this phone number.
        sig { returns(T.nilable(String)) }
        attr_reader :connection_id

        sig { params(connection_id: String).void }
        attr_writer :connection_id

        # A customer reference string for customer look ups.
        sig { returns(T.nilable(String)) }
        attr_reader :customer_reference

        sig { params(customer_reference: String).void }
        attr_writer :customer_reference

        # The emergency services settings for a phone number.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency
            )
          )
        end
        attr_reader :emergency

        sig do
          params(
            emergency:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::OrHash
          ).void
        end
        attr_writer :emergency

        # The inbound_call_screening setting is a phone number configuration option
        # variable that allows users to configure their settings to block or flag
        # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
        # feature has an additional per-number monthly cost associated with it.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol
            )
          )
        end
        attr_reader :inbound_call_screening

        sig do
          params(
            inbound_call_screening:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::OrSymbol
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
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::TaggedSymbol
            )
          )
        end
        attr_reader :usage_payment_method

        sig do
          params(
            usage_payment_method:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::OrSymbol
          ).void
        end
        attr_writer :usage_payment_method

        # Identifies the type of resource.
        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        # The phone number in +E164 format.
        sig { returns(T.nilable(String)) }
        attr_reader :phone_number

        sig { params(phone_number: String).void }
        attr_writer :phone_number

        # Identifies the type of the resource.
        sig { returns(T.nilable(String)) }
        attr_reader :record_type

        sig { params(record_type: String).void }
        attr_writer :record_type

        sig do
          params(
            id: String,
            call_forwarding: Telnyx::PhoneNumbers::CallForwarding::OrHash,
            call_recording: Telnyx::PhoneNumbers::CallRecording::OrHash,
            caller_id_name_enabled: T::Boolean,
            caller_id_name_lookup_tier:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::OrSymbol,
            cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing::OrHash,
            connection_id: String,
            customer_reference: String,
            emergency:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::OrHash,
            inbound_call_screening:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::OrSymbol,
            media_features: Telnyx::PhoneNumbers::MediaFeatures::OrHash,
            phone_number: String,
            record_type: String,
            tech_prefix_enabled: T::Boolean,
            translated_number: String,
            usage_payment_method:
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Identifies the type of resource.
          id: nil,
          # The call forwarding settings for a phone number.
          call_forwarding: nil,
          # The call recording settings for a phone number.
          call_recording: nil,
          # Enables inbound caller name lookup for calls to this phone number. Turning
          # lookup off retains the saved lookup tier.
          caller_id_name_enabled: nil,
          # The inbound caller name lookup tier. The initial tier is `standard`. This
          # setting applies when `caller_id_name_enabled` is true. The field may be omitted
          # when tier selection is unavailable.
          caller_id_name_lookup_tier: nil,
          # The CNAM listing settings for a phone number. See the
          # [Caller ID & CNAM guide](https://developers.telnyx.com/docs/numbers/phone-numbers/caller-id-cnam)
          # for setup steps and coverage details.
          cnam_listing: nil,
          # Identifies the connection associated with this phone number.
          connection_id: nil,
          # A customer reference string for customer look ups.
          customer_reference: nil,
          # The emergency services settings for a phone number.
          emergency: nil,
          # The inbound_call_screening setting is a phone number configuration option
          # variable that allows users to configure their settings to block or flag
          # fraudulent calls. It can be set to disabled, reject_calls, or flag_calls. This
          # feature has an additional per-number monthly cost associated with it.
          inbound_call_screening: nil,
          # The media features settings for a phone number.
          media_features: nil,
          # The phone number in +E164 format.
          phone_number: nil,
          # Identifies the type of the resource.
          record_type: nil,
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
              id: String,
              call_forwarding: Telnyx::PhoneNumbers::CallForwarding,
              call_recording: Telnyx::PhoneNumbers::CallRecording,
              caller_id_name_enabled: T::Boolean,
              caller_id_name_lookup_tier:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::TaggedSymbol,
              cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing,
              connection_id: String,
              customer_reference: String,
              emergency:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency,
              inbound_call_screening:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol,
              media_features: Telnyx::PhoneNumbers::MediaFeatures,
              phone_number: String,
              record_type: String,
              tech_prefix_enabled: T::Boolean,
              translated_number: String,
              usage_payment_method:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # The inbound caller name lookup tier. The initial tier is `standard`. This
        # setting applies when `caller_id_name_enabled` is true. The field may be omitted
        # when tier selection is unavailable.
        module CallerIDNameLookupTier
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STANDARD =
            T.let(
              :standard,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::TaggedSymbol
            )
          ENHANCED =
            T.let(
              :enhanced,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Emergency < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency,
                Telnyx::Internal::AnyHash
              )
            end

          # Identifies the address to be used with emergency services.
          sig { returns(T.nilable(String)) }
          attr_reader :emergency_address_id

          sig { params(emergency_address_id: String).void }
          attr_writer :emergency_address_id

          # Allows you to enable or disable emergency services on the phone number. In order
          # to enable emergency services, you must also set an emergency_address_id.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :emergency_enabled

          sig { params(emergency_enabled: T::Boolean).void }
          attr_writer :emergency_enabled

          # Represents the state of the number regarding emergency activation.
          sig do
            returns(
              T.nilable(
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )
            )
          end
          attr_reader :emergency_status

          sig do
            params(
              emergency_status:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::OrSymbol
            ).void
          end
          attr_writer :emergency_status

          # Whether dynamic emergency calling with PIDF-LO MIME is enabled for this phone
          # number. If the field is omitted, the response does not report this setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :pidflo_mime_enabled

          sig { params(pidflo_mime_enabled: T::Boolean).void }
          attr_writer :pidflo_mime_enabled

          # The emergency services settings for a phone number.
          sig do
            params(
              emergency_address_id: String,
              emergency_enabled: T::Boolean,
              emergency_status:
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::OrSymbol,
              pidflo_mime_enabled: T::Boolean
            ).returns(T.attached_class)
          end
          def self.new(
            # Identifies the address to be used with emergency services.
            emergency_address_id: nil,
            # Allows you to enable or disable emergency services on the phone number. In order
            # to enable emergency services, you must also set an emergency_address_id.
            emergency_enabled: nil,
            # Represents the state of the number regarding emergency activation.
            emergency_status: nil,
            # Whether dynamic emergency calling with PIDF-LO MIME is enabled for this phone
            # number. If the field is omitted, the response does not report this setting.
            pidflo_mime_enabled: nil
          )
          end

          sig do
            override.returns(
              {
                emergency_address_id: String,
                emergency_enabled: T::Boolean,
                emergency_status:
                  Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol,
                pidflo_mime_enabled: T::Boolean
              }
            )
          end
          def to_hash
          end

          # Represents the state of the number regarding emergency activation.
          module EmergencyStatus
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DISABLED =
              T.let(
                :disabled,
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )
            ACTIVE =
              T.let(
                :active,
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )
            PROVISIONING =
              T.let(
                :provisioning,
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )
            DEPROVISIONING =
              T.let(
                :deprovisioning,
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )
            PROVISIONING_FAILED =
              T.let(
                :"provisioning-failed",
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency::EmergencyStatus::TaggedSymbol
                ]
              )
            end
            def self.values
            end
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
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DISABLED =
            T.let(
              :disabled,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol
            )
          REJECT_CALLS =
            T.let(
              :reject_calls,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol
            )
          FLAG_CALLS =
            T.let(
              :flag_calls,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening::TaggedSymbol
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
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PAY_PER_MINUTE =
            T.let(
              :"pay-per-minute",
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::TaggedSymbol
            )
          CHANNEL =
            T.let(
              :channel,
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod::TaggedSymbol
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
