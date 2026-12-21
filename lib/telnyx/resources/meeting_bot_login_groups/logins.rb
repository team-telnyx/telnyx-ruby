# frozen_string_literal: true

module Telnyx
  module Resources
    class MeetingBotLoginGroups
      # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
      # join as.
      class Logins
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams} for more details.
        #
        # Add a bot account to a login group, or replace the secret of an address already
        # in the group. Teams logins take `email` and `password`; Google Meet logins take
        # `email`, `certificate`, and `private_key`. Secrets are stored encrypted and
        # never returned. A group holds up to 100 logins.
        #
        # @overload create(id, body:, request_options: {})
        #
        # @param id [String] Login group ID.
        #
        # @param body [Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::TeamsLogin, Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams::Body::GoogleMeetLogin] The body depends on the group's platform. Uploading an address that is already i
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse]
        #
        # @see Telnyx::Models::MeetingBotLoginGroups::LoginCreateParams
        def create(id, params)
          parsed, options = Telnyx::MeetingBotLoginGroups::LoginCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["meeting_bot_login_groups/%1$s/logins", id],
            body: parsed[:body],
            model: Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse,
            options: options
          )
        end

        # Remove one bot account from a login group.
        #
        # @overload delete(login_id, id:, request_options: {})
        #
        # @param login_id [String] Login ID.
        #
        # @param id [String] Login group ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::MeetingBotLoginGroups::LoginDeleteParams
        def delete(login_id, params)
          parsed, options = Telnyx::MeetingBotLoginGroups::LoginDeleteParams.dump_request(params)
          id =
            parsed.delete(:id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["meeting_bot_login_groups/%1$s/logins/%2$s", id, login_id],
            model: NilClass,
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
