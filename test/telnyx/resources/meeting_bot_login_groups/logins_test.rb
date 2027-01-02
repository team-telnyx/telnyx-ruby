# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::MeetingBotLoginGroups::LoginsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.meeting_bot_login_groups.logins.create(
        "id",
        body: {email: "bot1@bots.example.com", password: "example-password"}
      )

    assert_pattern do
      response => Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::MeetingBotLoginGroups::MeetingBotLogin
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.meeting_bot_login_groups.logins.delete("login_id", id: "id")

    assert_pattern do
      response => nil
    end
  end
end
