# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::ServiceAccounts::ActionsTest < Telnyx::Test::ResourceTest
  def test_disable
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.actions.disable("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

    assert_pattern do
      response => Telnyx::Iam::IamServiceAccountResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamServiceAccount
      }
    end
  end

  def test_enable
    skip("Mock server tests are disabled")

    response = @telnyx.iam.service_accounts.actions.enable("e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2")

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
