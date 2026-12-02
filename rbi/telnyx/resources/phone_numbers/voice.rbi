# typed: strong

module Telnyx
  module Resources
    class PhoneNumbers
      # Configure your phone numbers
      class Voice
        # Returns the specified phone number together with its current voice
        # configuration.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::PhoneNumbers::VoiceRetrieveResponse)
        end
        def retrieve(
          # Identifies the resource.
          id,
          request_options: {}
        )
        end

        # Updates the voice configuration for the specified phone number. The response
        # contains the phone number with its updated voice settings.
        sig do
          params(
            id: String,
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
              Telnyx::PhoneNumbers::NumbersUpdatePhoneNumberVoiceSettingsRequest::UsagePaymentMethod::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::PhoneNumbers::VoiceUpdateResponse)
        end
        def update(
          # Identifies the resource.
          id,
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
          usage_payment_method: nil,
          request_options: {}
        )
        end

        # Returns account phone numbers together with their voice settings. Results
        # support pagination, sorting, and filters for number, connection name, customer
        # reference, and voice usage payment method.
        sig do
          params(
            filter: Telnyx::PhoneNumbers::VoiceListParams::Filter::OrHash,
            page_number: Integer,
            page_size: Integer,
            sort: Telnyx::PhoneNumbers::VoiceListParams::Sort::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[
              Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings
            ]
          )
        end
        def list(
          # Consolidated filter parameter (deepObject style). Originally:
          # filter[phone_number], filter[connection_name], filter[customer_reference],
          # filter[voice.usage_payment_method]
          filter: nil,
          page_number: nil,
          page_size: nil,
          # Specifies the sort order for results. If not given, results are sorted by
          # created_at in descending order.
          sort: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
