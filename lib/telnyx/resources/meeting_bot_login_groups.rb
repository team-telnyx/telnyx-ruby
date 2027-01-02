# frozen_string_literal: true

module Telnyx
  module Resources
    # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
    # join as.
    class MeetingBotLoginGroups
      # Manage the customer-owned Google Meet and Teams accounts that signed-in bots
      # join as.
      # @return [Telnyx::Resources::MeetingBotLoginGroups::Logins]
      attr_reader :logins

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::MeetingBotLoginGroupCreateParams} for more details.
      #
      # Create an empty group of bot accounts for one meeting platform. Add accounts
      # with [Add a login](/api-reference/meeting-bot-login-groups/add-a-login), then
      # reference the group in `sign_in.login_group_id` when creating a meeting session.
      # An account can hold up to 50 login groups.
      #
      # @overload create(name:, platform:, request_options: {})
      #
      # @param name [String] Letters, digits, spaces, and underscores, with at least one letter or digit. Uni
      #
      # @param platform [Symbol, Telnyx::Models::MeetingBotLoginGroupCreateParams::Platform]
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MeetingBotLoginGroupResponse]
      #
      # @see Telnyx::Models::MeetingBotLoginGroupCreateParams
      def create(params)
        parsed, options = Telnyx::MeetingBotLoginGroupCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "meeting_bot_login_groups",
          body: parsed,
          model: Telnyx::MeetingBotLoginGroupResponse,
          options: options
        )
      end

      # Retrieve a login group with the sign-in status of each login. A group owned by
      # another account returns `404`.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] Login group ID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MeetingBotLoginGroupResponse]
      #
      # @see Telnyx::Models::MeetingBotLoginGroupRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["meeting_bot_login_groups/%1$s", id],
          model: Telnyx::MeetingBotLoginGroupResponse,
          options: params[:request_options]
        )
      end

      # List the authenticated account's login groups and their logins.
      #
      # @overload list(request_options: {})
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MeetingBotLoginGroupListResponse]
      #
      # @see Telnyx::Models::MeetingBotLoginGroupListParams
      def list(params = {})
        @client.request(
          method: :get,
          path: "meeting_bot_login_groups",
          model: Telnyx::Models::MeetingBotLoginGroupListResponse,
          options: params[:request_options]
        )
      end

      # Delete a login group and all of its logins. New sessions can no longer reference
      # the group.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Login group ID.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Telnyx::Models::MeetingBotLoginGroupDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["meeting_bot_login_groups/%1$s", id],
          model: NilClass,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @logins = Telnyx::Resources::MeetingBotLoginGroups::Logins.new(client: client)
      end
    end
  end
end
