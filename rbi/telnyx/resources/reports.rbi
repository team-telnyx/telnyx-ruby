# typed: strong

module Telnyx
  module Resources
    class Reports
      # Voice usage reports
      sig { returns(Telnyx::Resources::Reports::CdrUsageReports) }
      attr_reader :cdr_usage_reports

      # Messaging usage reports
      sig { returns(Telnyx::Resources::Reports::MdrUsageReports) }
      attr_reader :mdr_usage_reports

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
