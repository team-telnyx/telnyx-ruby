# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::AI::Sandboxes::ExecsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.execs.create(
        "sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e",
        command: ["python", "evaluate.py", "--split", "test"]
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

  def test_retrieve_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.execs.retrieve(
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

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.execs.list("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AI::Sandboxes::Exec
    end

    assert_pattern do
      row => {
        id: String,
        command: ^(Telnyx::Internal::Type::ArrayOf[String]),
        created_at: Time,
        env: ^(Telnyx::Internal::Type::HashOf[String]),
        exit_code: Integer | nil,
        finished_at: Time | nil,
        reason: Telnyx::AI::Sandboxes::Exec::Reason | nil,
        sandbox_id: String,
        status: Telnyx::AI::Sandboxes::ExecStatus,
        timeout: Integer | nil,
        workdir: String | nil
      }
    end
  end

  def test_kill_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.execs.kill(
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
