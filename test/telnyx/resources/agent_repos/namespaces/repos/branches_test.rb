# frozen_string_literal: true

require_relative "../../../../test_helper"

class Telnyx::Test::Resources::AgentRepos::Namespaces::Repos::BranchesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.branches.create(
        "name",
        namespace: "namespace",
        body_name: "experiment"
      )

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateResponse
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.namespaces.repos.branches.delete("branch", namespace: "namespace", name: "name")

    assert_pattern do
      response => nil
    end
  end
end
