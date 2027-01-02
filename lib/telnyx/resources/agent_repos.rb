# frozen_string_literal: true

module Telnyx
  module Resources
    # Push and import events, and their signed webhook delivery.
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      # @return [Telnyx::Resources::AgentRepos::Maintenance]
      attr_reader :maintenance

      # Groups of repositories in an organization.
      # @return [Telnyx::Resources::AgentRepos::Namespaces]
      attr_reader :namespaces

      # Where the organization's data lives, usage counts and maintenance.
      # @return [Telnyx::Resources::AgentRepos::Storage]
      attr_reader :storage

      # Where the organization's data lives, usage counts and maintenance.
      # @return [Telnyx::Resources::AgentRepos::Usage]
      attr_reader :usage

      # Push and import events, and their signed webhook delivery.
      # @return [Telnyx::Resources::AgentRepos::Webhook]
      attr_reader :webhook

      # Returns the organization's events oldest first, paged with a cursor. limit is 1
      # to 200 and defaults to 50.
      #
      # @overload retrieve_events(cursor: nil, limit: nil, request_options: {})
      #
      # @param cursor [String] The next_cursor of the previous answer, to read the next page.
      #
      # @param limit [Integer] How many events to return, from 1 to 200. Defaults to 50.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AgentRepoRetrieveEventsResponse]
      #
      # @see Telnyx::Models::AgentRepoRetrieveEventsParams
      def retrieve_events(params = {})
        parsed, options = Telnyx::AgentRepoRetrieveEventsParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "agent_repos/events",
          query: query,
          model: Telnyx::Models::AgentRepoRetrieveEventsResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @maintenance = Telnyx::Resources::AgentRepos::Maintenance.new(client: client)
        @namespaces = Telnyx::Resources::AgentRepos::Namespaces.new(client: client)
        @storage = Telnyx::Resources::AgentRepos::Storage.new(client: client)
        @usage = Telnyx::Resources::AgentRepos::Usage.new(client: client)
        @webhook = Telnyx::Resources::AgentRepos::Webhook.new(client: client)
      end
    end
  end
end
