# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::RolesTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.create(name: "test-number-provisioner")

    assert_pattern do
      response => Telnyx::Iam::IamRoleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamRole
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.retrieve("8c4a9715-0246-4c6f-9eca-390e13bd8af0")

    assert_pattern do
      response => Telnyx::Iam::IamRoleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamRole
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.update("8c4a9715-0246-4c6f-9eca-390e13bd8af0")

    assert_pattern do
      response => Telnyx::Iam::IamRoleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamRole
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::IamRole
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        description: String | nil,
        name: String,
        organization_id: String,
        record_type: Telnyx::Iam::IamRole::RecordType,
        updated_at: Time
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.iam.roles.delete("2f9c4e71-6a05-4d38-9b1e-c4a7f2d8e530")

    assert_pattern do
      response => Telnyx::Iam::IamRoleResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamRole
      }
    end
  end
end
