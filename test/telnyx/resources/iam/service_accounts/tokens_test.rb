# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::ServiceAccounts::TokensTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.create(
        "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2",
        name: "release-pipeline"
      )

    assert_pattern do
      response => Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse::Data
      }
    end
  end

  def test_retrieve_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.retrieve(
        "SAT01A1D0299A618C233DCFFB31B8490913",
        id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2"
      )

    assert_pattern do
      response => Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken
      }
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.update(
        "SAT01A1D0299A618C233DCFFB31B8490913",
        id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2"
      )

    assert_pattern do
      response => Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.tokens.list("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::ServiceAccounts::IamServiceAccountToken
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        expires_at: Time | nil,
        last_used_at: Time | nil,
        name: String,
        record_type: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::RecordType,
        service_account_id: String,
        status: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken::Status,
        tags: ^(Telnyx::Internal::Type::ArrayOf[String]),
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.delete(
        "SAT01A1D0299A618C233DCFFB31B8490913",
        id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2"
      )

    assert_pattern do
      response => Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken
      }
    end
  end
end
