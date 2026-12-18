# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      # Where the organization's data lives, usage counts and maintenance.
      class Maintenance
        # Removes pack files that no repository manifest of the organization names and
        # that are older than a 24-hour grace period. Deleted repositories leave their
        # pack files in the organization's bucket until a sweep removes them. Reads no
        # request body.
        sig do
          params(request_options: Telnyx::RequestOptions::OrHash).returns(
            Telnyx::Models::AgentRepos::MaintenanceSweepResponse
          )
        end
        def sweep(request_options: {})
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
