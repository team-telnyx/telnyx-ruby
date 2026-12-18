# typed: strong

module Telnyx
  module Resources
    # Push and import events, and their signed webhook delivery.
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      sig { returns(Telnyx::Resources::AgentRepos::Maintenance) }
      attr_reader :maintenance

      # Groups of repositories in an organization.
      sig { returns(Telnyx::Resources::AgentRepos::Namespaces) }
      attr_reader :namespaces

      # Where the organization's data lives, usage counts and maintenance.
      sig { returns(Telnyx::Resources::AgentRepos::Storage) }
      attr_reader :storage

      # Where the organization's data lives, usage counts and maintenance.
      sig { returns(Telnyx::Resources::AgentRepos::Usage) }
      attr_reader :usage

      # Push and import events, and their signed webhook delivery.
      sig { returns(Telnyx::Resources::AgentRepos::Webhook) }
      attr_reader :webhook

      # Returns the organization's events oldest first, paged with a cursor. limit is 1
      # to 200 and defaults to 50.
      sig do
        params(
          cursor: String,
          limit: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::AgentRepoRetrieveEventsResponse)
      end
      def retrieve_events(
        # The next_cursor of the previous answer, to read the next page.
        cursor: nil,
        # How many events to return, from 1 to 200. Defaults to 50.
        limit: nil,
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
