# typed: strong

module Telnyx
  module Resources
    # Usage data reporting across Telnyx products
    class UsageReports
      # Get Telnyx usage data by product, broken out by the specified dimensions
      sig do
        params(
          dimensions: T::Array[String],
          metrics: T::Array[String],
          product: String,
          date_range: String,
          end_date: String,
          filter: String,
          format_: Telnyx::UsageReportListParams::Format::OrSymbol,
          managed_accounts: T::Boolean,
          page_number: Integer,
          page_size: Integer,
          sort: T::Array[String],
          start_date: String,
          authorization_bearer: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[T::Hash[Symbol, T.anything]]
        )
      end
      def list(
        # Query param: Breakout by specified product dimensions
        dimensions:,
        # Query param: Specified product usage values
        metrics:,
        # Query param: Product to report on, for example `sip-trunking` or `messaging`.
        # The valid values are the `product` values returned by
        # `GET /usage_reports/options`; `GET /usage_reports/summary` returns the products
        # with usage in a time range.
        product:,
        # Query param: A more user-friendly way to specify the timespan you want to filter
        # by. More options can be found in the Telnyx API Reference docs.
        date_range: nil,
        # Query param: The end date for the time range you are interested in. The maximum
        # time range is 31 days. Format: YYYY-MM-DDTHH:mm:ssZ
        end_date: nil,
        # Query param: Filter records on dimensions
        filter: nil,
        # Query param: Specify the response format (csv or json). JSON is returned by
        # default, even if not specified.
        format_: nil,
        # Query param: Return the aggregations for all Managed Accounts under the user
        # making the request.
        managed_accounts: nil,
        # Query param
        page_number: nil,
        # Query param
        page_size: nil,
        # Query param: Specifies the sort order for results
        sort: nil,
        # Query param: The start date for the time range you are interested in. The
        # maximum time range is 31 days. Format: YYYY-MM-DDTHH:mm:ssZ
        start_date: nil,
        # Header param: Authenticates the request with your Telnyx API V2 KEY
        authorization_bearer: nil,
        request_options: {}
      )
      end

      # Get the Usage Reports options for querying usage, including the products
      # available and their respective metrics and dimensions
      sig do
        params(
          product: String,
          authorization_bearer: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UsageReportGetOptionsResponse)
      end
      def get_options(
        # Query param: Product to return options (dimensions and metrics) for, for example
        # `sip-trunking` or `messaging`. Omit it to return every product, which is the
        # full list of valid `product` values.
        product: nil,
        # Header param: Authenticates the request with your Telnyx API V2 KEY
        authorization_bearer: nil,
        request_options: {}
      )
      end

      # List the products the account has usage on in the time range, with the record
      # count and the total cost in each currency. Products with no usage are omitted.
      # Use it to find which products to request from the usage reports endpoint.
      #
      # Provide either `date_range` or both `start_date` and `end_date`. The time range
      # can span at most 31 days. Usage is counted by the hour, so the range is widened
      # to whole UTC hours, and `meta` returns the range that was counted.
      sig do
        params(
          date_range: String,
          end_date: String,
          start_date: String,
          authorization_bearer: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UsageReportRetrieveSummaryResponse)
      end
      def retrieve_summary(
        # Query param: A date literal that sets the time range, used instead of
        # `start_date` and `end_date`. The range it resolves to can span at most 31 days.
        date_range: nil,
        # Query param: The end of the time range (exclusive). Usage is counted by the
        # hour, so an hour that starts before the end is included in full. The maximum
        # time range is 31 days. Format: YYYY-MM-DDTHH:mm:ssZ
        end_date: nil,
        # Query param: The start of the time range. Usage is counted by the hour, so the
        # start is rounded down to the hour. The maximum time range is 31 days. Format:
        # YYYY-MM-DDTHH:mm:ssZ
        start_date: nil,
        # Header param: Authenticates the request with your Telnyx API V2 KEY
        authorization_bearer: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
