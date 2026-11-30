# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::ServiceAccountsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.create(name: "test-number-ci")

    assert_pattern do
      response => Telnyx::Iam::IamServiceAccountResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamServiceAccount
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.retrieve("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Iam::IamServiceAccountResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamServiceAccount
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.update("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Iam::IamServiceAccountResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamServiceAccount
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::IamServiceAccount
    end

    assert_pattern do
      row => {
        id: String,
        action_ids: ^(Telnyx::Internal::Type::ArrayOf[String]),
        created_at: Time,
        description: String | nil,
        name: String,
        organization_id: String,
        record_type: Telnyx::Iam::IamServiceAccount::RecordType,
        role_ids: ^(Telnyx::Internal::Type::ArrayOf[String]),
        status: Telnyx::Iam::IamServiceAccount::Status,
        updated_at: Time
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.delete("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Iam::IamServiceAccountResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamServiceAccount
      }
    end
  end
end
