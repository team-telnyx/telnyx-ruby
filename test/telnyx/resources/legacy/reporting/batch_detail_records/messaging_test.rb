# frozen_string_literal: true

require_relative "../../../../test_helper"

class Telnyx::Test::Resources::Legacy::Reporting::BatchDetailRecords::MessagingTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.messaging.create(
        end_time: "2024-02-12T23:59:59Z",
        start_time: "2024-02-01T00:00:00Z"
      )

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::MessagingCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.messaging.retrieve("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::MessagingRetrieveResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.legacy.reporting.batch_detail_records.messaging.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse
    end

    assert_pattern do
      row => {
        id: String | nil,
        connections: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        created_at: Time | nil,
        directions: ^(Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse::Direction]) | nil,
        end_date: Time | nil,
        filters: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Legacy::Reporting::Filter]) | nil,
        profiles: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        record_type: String | nil,
        record_types: ^(Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse::RecordType]) | nil,
        report_name: String | nil,
        report_url: String | nil,
        start_date: Time | nil,
        status: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse::Status | nil,
        updated_at: Time | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.messaging.delete("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::MessagingDeleteResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::MdrDetailReportResponse | nil
      }
    end
  end
end
