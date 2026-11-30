# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::APIKeys::ScopesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.api_keys.scopes.create(
        "KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E",
        actions: ["phone_numbers.list", "number_order.create", "number.update"]
      )

    assert_pattern do
      response => Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::APIKeys::IamAPIKeyScope
      }
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.api_keys.scopes.update(
        "5d2e8f14-6a37-4b9c-8e01-7f3a9c2d4b66",
        id: "KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E",
        actions: ["phone_numbers.list", "number_order.*"],
        effect: :allow
      )

    assert_pattern do
      response => Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::APIKeys::IamAPIKeyScope
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.api_keys.scopes.list("KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::APIKeys::IamAPIKeyScope
    end

    assert_pattern do
      row => {
        id: String,
        actions: ^(Telnyx::Internal::Type::ArrayOf[String]),
        api_key_id: String,
        created_at: Time,
        effect: Telnyx::Iam::APIKeys::IamAPIKeyScope::Effect,
        record_type: Telnyx::Iam::APIKeys::IamAPIKeyScope::RecordType,
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.api_keys.scopes.delete(
        "9e4a1c7b-2d58-4f63-a0b9-3c6e8d1f5a27",
        id: "KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E"
      )

    assert_pattern do
      response => Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::APIKeys::IamAPIKeyScope
      }
    end
  end
end
