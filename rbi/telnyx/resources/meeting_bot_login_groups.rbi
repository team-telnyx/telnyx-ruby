# typed: strong

module Telnyx
  module Resources
    # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
    # join as.
    class MeetingBotLoginGroups
      # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
      # join as.
      sig { returns(Telnyx::Resources::MeetingBotLoginGroups::Logins) }
      attr_reader :logins

      # Create an empty group of bot accounts for one meeting platform. Add accounts
      # with [Add a login](/api-reference/meeting-bot-login-groups/add-a-login), then
      # reference the group in `sign_in.login_group_id` when creating a meeting session.
      # An account can hold up to 50 login groups.
      sig do
        params(
          name: String,
          platform:
            Telnyx::MeetingBotLoginGroupCreateParams::Platform::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::MeetingBotLoginGroupResponse)
      end
      def create(
        # Letters, digits, spaces, and underscores, with at least one letter or digit.
        # Unique per platform within the account.
        name:,
        platform:,
        request_options: {}
      )
      end

      # Retrieve a login group with the sign-in status of each login. A group owned by
      # another account returns `404`.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::MeetingBotLoginGroupResponse)
      end
      def retrieve(
        # Login group ID.
        id,
        request_options: {}
      )
      end

      # List the authenticated account's login groups and their logins.
      sig do
        params(request_options: Telnyx::RequestOptions::OrHash).returns(
          Telnyx::Models::MeetingBotLoginGroupListResponse
        )
      end
      def list(request_options: {})
      end

      # Delete a login group and all of its logins. New sessions can no longer reference
      # the group.
      sig do
        params(id: String, request_options: Telnyx::RequestOptions::OrHash).void
      end
      def delete(
        # Login group ID.
        id,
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
