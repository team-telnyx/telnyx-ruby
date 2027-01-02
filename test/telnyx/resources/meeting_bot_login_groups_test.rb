# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::MeetingBotLoginGroupsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.meeting_bot_login_groups.create(name: "Teams bots", platform: :teams)

    assert_pattern do
      response => Telnyx::MeetingBotLoginGroupResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::MeetingBotLoginGroup
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.meeting_bot_login_groups.retrieve("id")

    assert_pattern do
      response => Telnyx::MeetingBotLoginGroupResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::MeetingBotLoginGroup
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.meeting_bot_login_groups.list

    assert_pattern do
      response => Telnyx::Models::MeetingBotLoginGroupListResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::MeetingBotLoginGroup])
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.meeting_bot_login_groups.delete("id")

    assert_pattern do
      response => nil
    end
  end
end
