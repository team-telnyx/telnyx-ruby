# frozen_string_literal: true

require_relative "../../../../test_helper"

class Telnyx::Test::Resources::Iam::ServiceAccounts::Tokens::ActionsTest < Telnyx::Test::ResourceTest
  def test_activate_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.actions.activate(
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

  def test_deactivate_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.service_accounts.tokens.actions.deactivate(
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
