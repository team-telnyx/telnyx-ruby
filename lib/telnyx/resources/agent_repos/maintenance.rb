# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      class Maintenance
        # Removes pack files that no repository manifest of the organization names and
        # that are older than a 24-hour grace period. Deleted repositories leave their
        # pack files in the organization's bucket until a sweep removes them. Reads no
        # request body.
        #
        # @overload sweep(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::MaintenanceSweepResponse]
        #
        # @see Telnyx::Models::AgentRepos::MaintenanceSweepParams
        def sweep(params = {})
          @client.request(
            method: :post,
            path: "agent_repos/maintenance/sweep",
            model: Telnyx::Models::AgentRepos::MaintenanceSweepResponse,
            options: params[:request_options]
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
