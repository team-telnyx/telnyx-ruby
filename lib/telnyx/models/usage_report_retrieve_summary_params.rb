# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::UsageReports#retrieve_summary
    class UsageReportRetrieveSummaryParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute date_range
      #   A date literal that sets the time range, used instead of `start_date` and
      #   `end_date`. The range it resolves to can span at most 31 days.
      #
      #   @return [String, nil]
      optional :date_range, String

      # @!attribute end_date
      #   The end of the time range (exclusive). Usage is counted by the hour, so an hour
      #   that starts before the end is included in full. The maximum time range is 31
      #   days. Format: YYYY-MM-DDTHH:mm:ssZ
      #
      #   @return [String, nil]
      optional :end_date, String

      # @!attribute start_date
      #   The start of the time range. Usage is counted by the hour, so the start is
      #   rounded down to the hour. The maximum time range is 31 days. Format:
      #   YYYY-MM-DDTHH:mm:ssZ
      #
      #   @return [String, nil]
      optional :start_date, String

      # @!attribute authorization_bearer
      #   Authenticates the request with your Telnyx API V2 KEY
      #
      #   @return [String, nil]
      optional :authorization_bearer, String

      # @!method initialize(date_range: nil, end_date: nil, start_date: nil, authorization_bearer: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::UsageReportRetrieveSummaryParams} for more details.
      #
      #   @param date_range [String] A date literal that sets the time range, used instead of `start_date` and `end_d
      #
      #   @param end_date [String] The end of the time range (exclusive). Usage is counted by the hour, so an hour
      #
      #   @param start_date [String] The start of the time range. Usage is counted by the hour, so the start is round
      #
      #   @param authorization_bearer [String] Authenticates the request with your Telnyx API V2 KEY
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
