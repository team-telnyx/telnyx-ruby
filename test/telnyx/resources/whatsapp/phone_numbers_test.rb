# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Whatsapp::PhoneNumbersTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Models::Whatsapp::PhoneNumberListResponse
    end

    assert_pattern do
      row => {
        calling_enabled: Telnyx::Internal::Type::Boolean | nil,
        coexistence_state: Telnyx::Models::Whatsapp::PhoneNumberListResponse::CoexistenceState | nil,
        created_at: Time | nil,
        display_name: String | nil,
        enabled: Telnyx::Internal::Type::Boolean | nil,
        is_on_biz_app: Telnyx::Internal::Type::Boolean | nil,
        messaging_limit_tier: String | nil,
        name_status: String | nil,
        phone_number: String | nil,
        phone_number_id: String | nil,
        quality_rating: String | nil,
        record_type: String | nil,
        status: String | nil,
        sync_deadline: Time | nil,
        sync_progress: Telnyx::Models::Whatsapp::PhoneNumberListResponse::SyncProgress | nil,
        user_id: String | nil,
        verified_name: String | nil,
        waba_id: String | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.delete("phone_number")

    assert_pattern do
      response => nil
    end
  end

  def test_get
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.get

    assert_pattern do
      response => Telnyx::Models::Whatsapp::PhoneNumberGetResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Whatsapp::WhatsappPhoneResponse]) | nil,
        meta: Telnyx::MessagingPaginationMeta | nil
      }
    end
  end

  def test_resend_verification
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.resend_verification("phone_number")

    assert_pattern do
      response => nil
    end
  end

  def test_retrieve_conversation_window_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.whatsapp.phone_numbers.retrieve_conversation_window(
        "phone_number",
        destination_number: "+353894650851"
      )

    assert_pattern do
      response => Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowResponse::Data | nil
      }
    end
  end

  def test_retrieve_phone_number
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.retrieve_phone_number("phone_number")

    assert_pattern do
      response => Telnyx::Models::Whatsapp::PhoneNumberRetrievePhoneNumberResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Whatsapp::WhatsappPhoneResponse
      }
    end
  end

  def test_verify_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.whatsapp.phone_numbers.verify("phone_number", code: "string")

    assert_pattern do
      response => nil
    end
  end
end
