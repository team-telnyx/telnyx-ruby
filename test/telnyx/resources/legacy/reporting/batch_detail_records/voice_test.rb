# frozen_string_literal: true

require_relative "../../../../test_helper"

class Telnyx::Test::Resources::Legacy::Reporting::BatchDetailRecords::VoiceTest < Telnyx::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.voice.create(
        end_time: "2024-02-12T23:59:59Z",
        start_time: "2024-02-01T00:00:00Z"
      )

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::VoiceCreateResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::CdrDetailedReqResponse | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.voice.retrieve("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::VoiceRetrieveResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::CdrDetailedReqResponse | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @telnyx.legacy.reporting.batch_detail_records.voice.list

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Telnyx::Legacy::Reporting::BatchDetailRecords::CdrDetailedReqResponse
    end

    assert_pattern do
      row => {
        id: String | nil,
        call_types: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        connections: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        created_at: String | nil,
        end_time: String | nil,
        filters: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Legacy::Reporting::Filter]) | nil,
        managed_accounts: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        record_type: String | nil,
        record_types: ^(Telnyx::Internal::Type::ArrayOf[Integer]) | nil,
        report_name: String | nil,
        report_url: String | nil,
        retry_: Integer | nil,
        source: String | nil,
        start_time: String | nil,
        status: Integer | nil,
        timezone: String | nil,
        updated_at: String | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response =
      @telnyx.legacy.reporting.batch_detail_records.voice.delete("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::VoiceDeleteResponse
    end

    assert_pattern do
      response => {
        data: Telnyx::Legacy::Reporting::BatchDetailRecords::CdrDetailedReqResponse | nil
      }
    end
  end

  def test_retrieve_fields
    skip("Mock server tests are disabled")

    response = @telnyx.legacy.reporting.batch_detail_records.voice.retrieve_fields

    assert_pattern do
      response => Telnyx::Models::Legacy::Reporting::BatchDetailRecords::VoiceRetrieveFieldsResponse
    end

    assert_pattern do
      response => {
        billing: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        interaction_data: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        number_information: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil,
        telephony_data: ^(Telnyx::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end
end
