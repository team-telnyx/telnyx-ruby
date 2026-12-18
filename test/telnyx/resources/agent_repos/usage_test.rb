# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentRepos::UsageTest < Telnyx::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.usage.list

    assert_pattern do
      response => Telnyx::Models::AgentRepos::UsageListResponse
    end
  end

  def test_retrieve_operations
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.usage.retrieve_operations

    assert_pattern do
      response => Telnyx::Models::AgentRepos::UsageRetrieveOperationsResponse
    end
  end
end
