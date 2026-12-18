# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentRepos::WebhookTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.agent_repos.webhook.create(
        secret: "a-random-secret-of-16-or-more-chars",
        url: "https://hooks.example.com/agent-repos"
      )

    assert_pattern do
      response => Telnyx::Models::AgentRepos::WebhookCreateResponse
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.webhook.list

    assert_pattern do
      response => Telnyx::Models::AgentRepos::WebhookListResponse
    end
  end

  def test_delete_all
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.webhook.delete_all

    assert_pattern do
      response => nil
    end
  end

  def test_deliver
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.webhook.deliver

    assert_pattern do
      response => Telnyx::Models::AgentRepos::WebhookDeliverResponse
    end
  end
end
