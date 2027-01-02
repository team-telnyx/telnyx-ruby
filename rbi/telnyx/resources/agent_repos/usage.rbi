# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      class Usage
        # Returns the stored usage of the request's organization: the number of
        # namespaces, repositories, object files and stored bytes.
        sig do
          params(request_options: Telnyx::RequestOptions::OrHash).returns(
            Telnyx::Models::AgentRepos::UsageListResponse
          )
        end
        def list(request_options: {})
        end

        # Returns how often each billable operation was counted for the request's
        # organization, added up over a time range. The range defaults to the current
        # calendar month so far, from to the first of the month at 00:00 UTC; to defaults
        # to now. from and to are RFC 3339 times, a to before from or a range over 92 days
        # is refused.
        sig do
          params(
            from: Time,
            to: Time,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AgentRepos::UsageRetrieveOperationsResponse)
        end
        def retrieve_operations(
          # The start of the range, an RFC 3339 time. Defaults to the first day of the
          # current month at 00:00 UTC.
          from: nil,
          # The end of the range, an RFC 3339 time. Defaults to now.
          to: nil,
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
end
