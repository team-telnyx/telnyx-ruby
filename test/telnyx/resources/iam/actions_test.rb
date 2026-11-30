# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::Iam::ActionsTest < Telnyx::Test::ResourceTest
  def test_retrieve
    skip("Mock server tests are disabled")

    response = @telnyx.iam.actions.retrieve("number_order.create")

    assert_pattern do
      response => Telnyx::Models::Iam::ActionRetrieveResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Iam::IamAction
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.iam.actions.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Iam::IamAction
    end

    assert_pattern do
      row => {
        id: String,
        description: String,
        endpoints: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Iam::IamAction::Endpoint]),
        product_id: String | nil,
        record_type: Telnyx::Iam::IamAction::RecordType
      }
    end
  end
end
