# frozen_string_literal: true

require_relative "../../../../test_helper"

class Telnyx::Test::Resources::AI::Sandboxes::Execs::StdinTest < Telnyx::Test::ResourceTest
  def test_close_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.execs.stdin.close(
        "exec-0192f1c9-3e2a-7b1d-8c4f-5a6b7c8d9e0f",
        sandbox_id: "sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e"
      )

    assert_pattern do
      response => Telnyx::AI::Sandboxes::ExecRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandboxes::Exec
      }
    end
  end
end
