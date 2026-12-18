# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentRepos::NamespacesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.create(namespace: "prod-agents")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::NamespaceCreateResponse
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.retrieve("namespace")

    assert_pattern do
      response => Telnyx::Models::AgentRepos::NamespaceRetrieveResponse
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.list

    assert_pattern do
      response => Telnyx::Models::AgentRepos::NamespaceListResponse
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.namespaces.delete("namespace")

    assert_pattern do
      response => nil
    end
  end
end
