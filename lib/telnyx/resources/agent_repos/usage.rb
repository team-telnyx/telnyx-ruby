# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      class Usage
        # Returns the stored usage of the request's organization: the number of
        # namespaces, repositories, object files and stored bytes.
        #
        # @overload list(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::UsageListResponse]
        #
        # @see Telnyx::Models::AgentRepos::UsageListParams
        def list(params = {})
          @client.request(
            method: :get,
            path: "agent_repos/usage",
            model: Telnyx::Models::AgentRepos::UsageListResponse,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AgentRepos::UsageRetrieveOperationsParams} for more details.
        #
        # Returns how often each billable operation was counted for the request's
        # organization, added up over a time range. The range defaults to the current
        # calendar month so far, from to the first of the month at 00:00 UTC; to defaults
        # to now. from and to are RFC 3339 times, a to before from or a range over 92 days
        # is refused.
        #
        # @overload retrieve_operations(from: nil, to: nil, request_options: {})
        #
        # @param from [Time] The start of the range, an RFC 3339 time. Defaults to the first day of the curre
        #
        # @param to [Time] The end of the range, an RFC 3339 time. Defaults to now.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::UsageRetrieveOperationsResponse]
        #
        # @see Telnyx::Models::AgentRepos::UsageRetrieveOperationsParams
        def retrieve_operations(params = {})
          parsed, options = Telnyx::AgentRepos::UsageRetrieveOperationsParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "agent_repos/usage/operations",
            query: query,
            model: Telnyx::Models::AgentRepos::UsageRetrieveOperationsResponse,
            options: options
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
