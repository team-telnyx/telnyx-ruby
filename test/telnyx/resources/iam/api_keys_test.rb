# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::APIKeysTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.api_keys.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::IamAPIKey
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        expires_at: Time | nil,
        last_used_at: Time | nil,
        organization_id: String,
        record_type: Telnyx::Iam::IamAPIKey::RecordType,
        status: Telnyx::Iam::IamAPIKey::Status,
        tags: ^(Telnyx::Internal::Type::ArrayOf[String]),
        updated_at: Time,
        user_id: String
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.iam.api_keys.delete("KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E")

    assert_pattern do
      response => Telnyx::Iam::IamAPIKeyResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamAPIKey
      }
    end
  end
end
