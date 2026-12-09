# frozen_string_literal: true

module Telnyx
  module Resources
    class Reports
      # Voice usage reports
      # @return [Telnyx::Resources::Reports::CdrUsageReports]
      attr_reader :cdr_usage_reports

      # Messaging usage reports
      # @return [Telnyx::Resources::Reports::MdrUsageReports]
      attr_reader :mdr_usage_reports

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @cdr_usage_reports = Telnyx::Resources::Reports::CdrUsageReports.new(client: client)
        @mdr_usage_reports = Telnyx::Resources::Reports::MdrUsageReports.new(client: client)
      end
    end
  end
end
