# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentRepos::StorageTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.storage.create(region: "us-east-1")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::StorageCreateResponse
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.storage.list

    assert_pattern do
      response => Telnyx::Models::AgentRepos::StorageListResponse
    end
  end

  def test_delete_all
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.storage.delete_all

    assert_pattern do
      response => nil
    end
  end
end
