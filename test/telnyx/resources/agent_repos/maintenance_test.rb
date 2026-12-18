# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AgentRepos::MaintenanceTest < Telnyx::Test::ResourceTest
  def test_sweep
    skip("Mock server tests are disabled")

    response = @telnyx.agent_repos.maintenance.sweep

    assert_pattern do
      response => Telnyx::Models::AgentRepos::MaintenanceSweepResponse
    end
  end
end
