# frozen_string_literal: true

require_relative "../../../test_helper"

class Telnyx::Test::Resources::Iam::Roles::StatementsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.roles.statements.create(
        "8c4a9715-0246-4c6f-9eca-390e13bd8af0",
        actions: ["phone_numbers.list", "number_order.create", "number.update"]
      )

    assert_pattern do
      response => Telnyx::Iam::Roles::IamRoleStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Roles::IamRoleStatement
      }
    end
  end

  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.roles.statements.update(
        "f319340f-b0f0-4c3e-a0e5-d5f65bc1bc4a",
        role_id: "8c4a9715-0246-4c6f-9eca-390e13bd8af0",
        actions: ["number.*", "number_order.*", "phone_numbers.list"],
        effect: :allow
      )

    assert_pattern do
      response => Telnyx::Iam::Roles::IamRoleStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Roles::IamRoleStatement
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.statements.list("8c4a9715-0246-4c6f-9eca-390e13bd8af0")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::Roles::IamRoleStatement
    end

    assert_pattern do
      row => {
        id: String,
        actions: ^(Telnyx::Internal::Type::ArrayOf[String]),
        conditions: Telnyx::Iam::Roles::IamRoleStatementConditions,
        created_at: Time,
        effect: Telnyx::Iam::Roles::IamRoleStatement::Effect,
        record_type: Telnyx::Iam::Roles::IamRoleStatement::RecordType,
        role_id: String,
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.roles.statements.delete(
        "a52c8e71-3d94-4f0b-b6e2-9c17d4f8a023",
        role_id: "8c4a9715-0246-4c6f-9eca-390e13bd8af0"
      )

    assert_pattern do
      response => Telnyx::Iam::Roles::IamRoleStatementResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::Roles::IamRoleStatement
      }
    end
  end
end
