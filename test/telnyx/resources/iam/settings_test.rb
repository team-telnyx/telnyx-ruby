# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::SettingsTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.settings.list

    assert_pattern do
      response => Telnyx::Iam::IamSettingsResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamSettingsResponse::Data
      }
    end
  end

  def test_patch_all
    skip("Mock server tests are disabled")

    response = @telnyx.iam.settings.patch_all

    assert_pattern do
      response => Telnyx::Iam::IamSettingsResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamSettingsResponse::Data
      }
    end
  end
end
