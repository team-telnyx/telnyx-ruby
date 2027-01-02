# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::PhoneNumbers::VoiceTest < Telnyx::Test::ResourceTest
  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.phone_numbers.voice.retrieve("1293384261075731499")

    assert_pattern do
      response => Telnyx::Models::PhoneNumbers::VoiceRetrieveResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.phone_numbers.voice.update("1293384261075731499")

    assert_pattern do
      response => Telnyx::Models::PhoneNumbers::VoiceUpdateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.phone_numbers.voice.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings
    end

    assert_pattern do
      row => {
        id: String | nil,
        call_forwarding: Telnyx::PhoneNumbers::CallForwarding | nil,
        call_recording: Telnyx::PhoneNumbers::CallRecording | nil,
        caller_id_name_enabled: Telnyx::Internal::Type::Boolean | nil,
        caller_id_name_lookup_tier: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::CallerIDNameLookupTier | nil,
        cnam_listing: Telnyx::PhoneNumbers::NumbersCnamListing | nil,
        connection_id: String | nil,
        customer_reference: String | nil,
        emergency: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::Emergency | nil,
        inbound_call_screening: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::InboundCallScreening | nil,
        media_features: Telnyx::PhoneNumbers::MediaFeatures | nil,
        phone_number: String | nil,
        record_type: String | nil,
        tech_prefix_enabled: Telnyx::Internal::Type::Boolean | nil,
        translated_number: String | nil,
        usage_payment_method: Telnyx::PhoneNumbers::NumbersPhoneNumberWithVoiceSettings::UsagePaymentMethod | nil
      }
    end
  end
end
