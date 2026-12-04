# frozen_string_literal: true

require_relative "../test_helper"

class Telnyx::Test::Resources::UsageReportsTest < Telnyx::Test::ResourceTest
  def test_list_required_params
    skip("Mock server tests are disabled")

    response = @telnyx.usage_reports.list(dimensions: ["string"], metrics: ["string"], product: "product")

    assert_pattern do
      response => Telnyx::Internal::DefaultFlatPagination
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => ^(Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown])
    end
  end

  def test_get_options
    skip("Mock server tests are disabled")

    response = @telnyx.usage_reports.get_options

    assert_pattern do
      response => Telnyx::Models::UsageReportGetOptionsResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Models::UsageReportGetOptionsResponse::Data]) | nil
      }
    end
  end

  def test_retrieve_summary
    skip("Mock server tests are disabled")

    response = @telnyx.usage_reports.retrieve_summary

    assert_pattern do
      response => Telnyx::Models::UsageReportRetrieveSummaryResponse
    end

    assert_pattern do
      response => {
        data: ^(Telnyx::Internal::Type::ArrayOf[Telnyx::Models::UsageReportRetrieveSummaryResponse::Data]) | nil,
        meta: Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta | nil
      }
    end
  end
end
