# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::IamTest < Telnyx::Test::ResourceTest
  def test_explain_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.explain(
        action: "number_order.create",
        auth_method: :oauth2,
        principal_id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2",
        principal_type: :service_account
      )

    assert_pattern do
      response => Telnyx::Models::IamExplainResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::IamDecision
      }
    end
  end

  def test_retrieve_access_logs
    skip("Mock server tests are disabled")

    response = @telnyx.iam.retrieve_access_logs

    assert_pattern do
      response => Telnyx::Models::IamRetrieveAccessLogsResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Models::IamRetrieveAccessLogsResponse::Data]),
        metadata: Telnyx::Models::IamRetrieveAccessLogsResponse::Metadata
      }
    end
  end

  def test_simulate_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.simulate(
        principal_id: "b1d7e2c4-9a3f-4e58-8c61-0f2a7d5e9b13",
        principal_type: :user,
        requests: [
          {action: "number_order.create", auth_method: :oauth2},
          {action: "number.delete", auth_method: :oauth2}
        ],
        with_role_ids: ["8c4a9715-0246-4c6f-9eca-390e13bd8af0"]
      )

    assert_pattern do
      response => Telnyx::Models::IamSimulateResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::IamDecision])
      }
    end
  end
end
