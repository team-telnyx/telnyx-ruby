# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::ServiceAccounts::FederatedCredentialsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.federated_credentials.create(
        "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2",
        params: {owner: "acme", repository: "voice-ivr"},
        type: :github
      )

    assert_pattern do
      response => Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.federated_credentials.list("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        params: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams,
        record_type: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType,
        service_account_id: String,
        type: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type,
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.federated_credentials.delete(
        "7c9e6679-7425-40de-944b-e07fc1f90ae7",
        id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2"
      )

    assert_pattern do
      response => Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential
      }
    end
  end
end
