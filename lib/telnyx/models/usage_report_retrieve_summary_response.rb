# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::UsageReports#retrieve_summary
    class UsageReportRetrieveSummaryResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::UsageReportRetrieveSummaryResponse::Data>, nil]
      optional :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::UsageReportRetrieveSummaryResponse::Data] }

      # @!attribute meta
      #   The time range the summary covers, widened to whole UTC hours
      #
      #   @return [Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta, nil]
      optional :meta, -> { Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta }

      # @!method initialize(data: nil, meta: nil)
      #   @param data [Array<Telnyx::Models::UsageReportRetrieveSummaryResponse::Data>]
      #
      #   @param meta [Telnyx::Models::UsageReportRetrieveSummaryResponse::Meta] The time range the summary covers, widened to whole UTC hours

      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute costs
        #   Total cost per currency. Empty when the product records no cost
        #
        #   @return [Array<Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost>, nil]
        optional :costs,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost] }

        # @!attribute product
        #   Product name, as accepted by the usage reports endpoint
        #
        #   @return [String, nil]
        optional :product, String

        # @!attribute record_count
        #   Number of usage records
        #
        #   @return [Integer, nil]
        optional :record_count, Integer

        # @!method initialize(costs: nil, product: nil, record_count: nil)
        #   Usage of one product in the time range
        #
        #   @param costs [Array<Telnyx::Models::UsageReportRetrieveSummaryResponse::Data::Cost>] Total cost per currency. Empty when the product records no cost
        #
        #   @param product [String] Product name, as accepted by the usage reports endpoint
        #
        #   @param record_count [Integer] Number of usage records

        class Cost < Telnyx::Internal::Type::BaseModel
          # @!attribute amount
          #   Total cost in that currency
          #
          #   @return [Float, nil]
          optional :amount, Float

          # @!attribute currency
          #   ISO 4217 currency code
          #
          #   @return [String, nil]
          optional :currency, String

          # @!method initialize(amount: nil, currency: nil)
          #   Total cost of one product in one currency
          #
          #   @param amount [Float] Total cost in that currency
          #
          #   @param currency [String] ISO 4217 currency code
        end
      end

      # @see Telnyx::Models::UsageReportRetrieveSummaryResponse#meta
      class Meta < Telnyx::Internal::Type::BaseModel
        # @!attribute end_time
        #   End of the range counted (exclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
        #
        #   @return [String, nil]
        optional :end_time, String

        # @!attribute start_time
        #   Start of the range counted (inclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
        #
        #   @return [String, nil]
        optional :start_time, String

        # @!method initialize(end_time: nil, start_time: nil)
        #   The time range the summary covers, widened to whole UTC hours
        #
        #   @param end_time [String] End of the range counted (exclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
        #
        #   @param start_time [String] Start of the range counted (inclusive). UTC, YYYY-MM-DDThh:mm:ss.fffZ
      end
    end
  end
end
