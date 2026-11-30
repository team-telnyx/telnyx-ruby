# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::GrantsTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.iam.grants.create(
        principal_id: "e6cd1ff6-6e3a-4ff3-88d5-2234142c1df2",
        principal_type: :service_account,
        role_id: "8c4a9715-0246-4c6f-9eca-390e13bd8af0"
      )

    assert_pattern do
      response => Telnyx::Iam::IamGrantResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamGrant
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.grants.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::IamGrant
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        organization_id: String,
        principal_id: String,
        principal_type: Telnyx::Iam::IamGrant::PrincipalType,
        record_type: Telnyx::Iam::IamGrant::RecordType,
        role_id: String,
        updated_at: Time
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @telnyx.iam.grants.delete("c93f1a5e-7b24-4d86-9e0a-1f5b3c7d2e48")

    assert_pattern do
      response => Telnyx::Iam::IamGrantResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamGrant
      }
    end
  end
end
