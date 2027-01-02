# typed: strong

module Telnyx
  module Resources
    class MeetingBotLoginGroups
      # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
      # join as.
      class Logins
        # Add a bot account to a login group, or replace the secret of an address already
        # in the group. Teams logins take `email` and `password`; Google Meet logins take
        # `email`, `certificate`, and `private_key`. Secrets are stored encrypted and
        # never returned. A group holds up to 100 logins.
        sig do
          params(
            id: String,
            body:
              T.any(
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin::OrHash,
                Telnyx::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse)
        end
        def create(
          # Login group ID.
          id,
          # The body depends on the group's platform. Uploading an address that is already
          # in the group replaces its secret and resets its sign-in status.
          body:,
          request_options: {}
        )
        end

        # Remove one bot account from a login group.
        sig do
          params(
            login_id: String,
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def delete(
          # Login ID.
          login_id,
          # Login group ID.
          id:,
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
