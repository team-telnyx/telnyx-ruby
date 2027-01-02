# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::Guardrail::StatementsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.iam.guardrail.statements.create(actions: ["*"])

    assert_pattern do
      response => Telnyx::Iam::Guardrail::IamGuardrailStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Guardrail::IamGuardrailStatement
      }
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.guardrail.statements.update(
        "b7e2d9f4-1a3c-4f6e-8d20-5c9a0e3f7b61",
        actions: ["number.delete"],
        effect: :deny
      )

    assert_pattern do
      response => Telnyx::Iam::Guardrail::IamGuardrailStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Guardrail::IamGuardrailStatement
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.guardrail.statements.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::Guardrail::IamGuardrailStatement
    end

    assert_pattern do
      row => {
        id: String,
        actions: ^(Telnyx::Internal::Type::ArrayOf[String]),
        conditions: Telnyx::Iam::Guardrail::IamGuardrailStatementConditions,
        created_at: Time,
        effect: Telnyx::Iam::Guardrail::IamGuardrailStatement::Effect,
        organization_id: String,
        record_type: Telnyx::Iam::Guardrail::IamGuardrailStatement::RecordType,
        updated_at: Time
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.iam.guardrail.statements.delete("b7e2d9f4-1a3c-4f6e-8d20-5c9a0e3f7b61")

    assert_pattern do
      response => Telnyx::Iam::Guardrail::IamGuardrailStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Guardrail::IamGuardrailStatement
      }
    end
  end
end
