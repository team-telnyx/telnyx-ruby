# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::APIKeys::ActionsTest < Telnyx::Test::ResourceTest
  def test_activate
    skip("Mock server tests are disabled")

    response = @telnyx.iam.api_keys.actions.activate("KEY019A4B1D3C6E8F0A2B4C6D8E0F1A3B5C")

    assert_pattern do
      response => Telnyx::Iam::IamAPIKeyResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamAPIKey
      }
    end
  end

  def test_deactivate
    skip("Mock server tests are disabled")

    response = @telnyx.iam.api_keys.actions.deactivate("KEY019A6C2E5B7D4F1A8C3E9B0D2F4A6C8E")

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
