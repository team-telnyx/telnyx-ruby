# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AI::Sandboxes::StdinTest < Telnyx::Test::ResourceTest
  def test_close
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.stdin.close("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::AI::SandboxRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandbox
      }
    end
  end
end
