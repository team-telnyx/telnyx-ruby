# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::AgentReposTest < Telnyx::Test::ResourceTest
  def test_retrieve_events
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.retrieve_events

    assert_pattern do
      response => Telnyx::Models::AgentRepoRetrieveEventsResponse
    end
  end
end
