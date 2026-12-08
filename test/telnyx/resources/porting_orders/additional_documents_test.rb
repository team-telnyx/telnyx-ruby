# frozen_string_literal: true

require_relative "../../test_helper"

class Telnyx::Test::Resources::PortingOrders::AdditionalDocumentsTest < Telnyx::Test::ResourceTest
  def test_create
    skip("Mock server tests are disabled")

    response = @telnyx.porting_orders.additional_documents.create("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::PortingOrders::AdditionalDocumentCreateResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::PortingOrders::PortingAdditionalDocument]) | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.porting_orders.additional_documents.list("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::PortingOrders::PortingAdditionalDocument
    end

    assert_pattern do
      row => {
        id: String | nil,
        content_type: String | nil,
        created_at: Time | nil,
        document_id: String | nil,
        document_type: Telnyx::PortingOrders::PortingAdditionalDocument::DocumentType | nil,
        filename: String | nil,
        porting_order_id: String | nil,
        record_type: String | nil,
        reject_details: String | nil,
        reject_reason: Telnyx::PortingOrders::PortingAdditionalDocument::RejectReason | nil,
        updated_at: Time | nil,
        validation_status: Telnyx::PortingOrders::PortingAdditionalDocument::ValidationStatus | nil
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.porting_orders.additional_documents.delete(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        id: "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e"
      )

    assert_pattern do
      response => nil
    end
  end
end
