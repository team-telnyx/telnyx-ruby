# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::AI::SandboxesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.create(gpu: {count: 8, type: "B300"}, image: {ref: "ghcr.io/acme/trainer:1.4"})

    assert_pattern do
      response => Telnyx::AI::SandboxRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandbox
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.retrieve("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::AI::SandboxRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandbox
      }
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.ai.sandboxes.update(
        "sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e",
        tags: {project: "llm-ft", stage: "eval"}
      )

    assert_pattern do
      response => Telnyx::AI::SandboxRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandbox
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::AI::Sandbox
    end

    assert_pattern do
      row => {
        id: String,
        cidr_allowlist: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        command: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        cpu: Float,
        created_at: Time,
        disk_gib: Integer,
        env: ^(Telnyx::Internal::Type::HashOf[String]),
        exit_code: Integer | nil,
        gpu: Telnyx::AI::GPUSpec,
        idle_timeout: Integer | nil,
        image: Telnyx::AI::ImageSpec,
        log_bucket: String | nil,
        logs_incomplete: Telnyx::Internal::Type::Boolean,
        logs_incomplete_reason: Telnyx::AI::Sandbox::LogsIncompleteReason | nil,
        memory_mib: Integer,
        name: String | nil,
        network_mode: Telnyx::AI::Sandbox::NetworkMode,
        queue_timeout: Integer,
        readiness_probe: Telnyx::AI::ReadinessProbe | nil,
        ready: Telnyx::Internal::Type::Boolean,
        resolved: Telnyx::AI::Sandbox::Resolved | nil,
        secrets: ^(Telnyx::Internal::Type::ArrayOf[String]),
        started_at: Time | nil,
        state: Telnyx::AI::SandboxState,
        tags: ^(Telnyx::Internal::Type::HashOf[String]),
        terminated_at: Time | nil,
        termination_message: String | nil,
        termination_reason: Telnyx::AI::Sandbox::TerminationReason | nil,
        timeout: Integer | nil,
        workdir: String | nil
      }
    end
  end

  def test_retrieve_logs
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.retrieve_logs("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::Models::AI::SandboxRetrieveLogsResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[union: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Data]),
        meta: Telnyx::Models::AI::SandboxRetrieveLogsResponse::Meta
      }
    end
  end

  def test_retrieve_metrics
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.retrieve_metrics("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::Models::AI::SandboxRetrieveMetricsResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data
      }
    end
  end

  def test_retrieve_wait
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.retrieve_wait("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

    assert_pattern do
      response => Telnyx::AI::SandboxRespData
    end

    assert_pattern do
      response => {
        data: Telnyx::AI::Sandbox
      }
    end
  end

  def test_terminate
    skip("Mock server tests are disabled")

    response = @telnyx.ai.sandboxes.terminate("sb-0192f1c2-7a4b-7c3e-9d1e-2f3a4b5c6d7e")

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
