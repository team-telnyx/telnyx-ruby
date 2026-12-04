# typed: strong

module Telnyx
  module Models
    class UsageReportRetrieveSummaryParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::UsageReportRetrieveSummaryParams,
            Telnyx::Internal::AnyHash
          )
        end

      # A date literal that sets the time range, used instead of `start_date` and
      # `end_date`. The range it resolves to can span at most 31 days.
      sig { returns(T.nilable(String)) }
      attr_reader :date_range

      sig { params(date_range: String).void }
      attr_writer :date_range

      # The end of the time range (exclusive). Usage is counted by the hour, so an hour
      # that starts before the end is included in full. The maximum time range is 31
      # days. Format: YYYY-MM-DDTHH:mm:ssZ
      sig { returns(T.nilable(String)) }
      attr_reader :end_date

      sig { params(end_date: String).void }
      attr_writer :end_date

      # The start of the time range. Usage is counted by the hour, so the start is
      # rounded down to the hour. The maximum time range is 31 days. Format:
      # YYYY-MM-DDTHH:mm:ssZ
      sig { returns(T.nilable(String)) }
      attr_reader :start_date

      sig { params(start_date: String).void }
      attr_writer :start_date

      # Authenticates the request with your Telnyx API V2 KEY
      sig { returns(T.nilable(String)) }
      attr_reader :authorization_bearer

      sig { params(authorization_bearer: String).void }
      attr_writer :authorization_bearer

      sig do
        params(
          date_range: String,
          end_date: String,
          start_date: String,
          authorization_bearer: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # A date literal that sets the time range, used instead of `start_date` and
        # `end_date`. The range it resolves to can span at most 31 days.
        date_range: nil,
        # The end of the time range (exclusive). Usage is counted by the hour, so an hour
        # that starts before the end is included in full. The maximum time range is 31
        # days. Format: YYYY-MM-DDTHH:mm:ssZ
        end_date: nil,
        # The start of the time range. Usage is counted by the hour, so the start is
        # rounded down to the hour. The maximum time range is 31 days. Format:
        # YYYY-MM-DDTHH:mm:ssZ
        start_date: nil,
        # Authenticates the request with your Telnyx API V2 KEY
        authorization_bearer: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            date_range: String,
            end_date: String,
            start_date: String,
            authorization_bearer: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
