# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AgentRepos::Namespaces::TokensTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.tokens.create("namespace", repo: "run-42")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::TokenCreateResponse
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.tokens.delete("id", namespace: "namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::Namespaces::TokenDeleteResponse
    end
  end
end
