# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Whether the organization has enabled IAM.
      class Settings
        # Returns whether the organization has enabled IAM. An organization starts with
        # IAM disabled, and `updated_at` is `null` until its settings are first changed.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_settings.read`. Other users and service account tokens get `403`.
        #
        # @overload list(request_options: {})
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamSettingsResponse]
        #
        # @see Telnyx::Models::Iam::SettingListParams
        def list(params = {})
          @client.request(
            method: :get,
            path: "iam/settings",
            model: Telnyx::Iam::IamSettingsResponse,
            options: params[:request_options]
          )
        end

        # Enables or disables IAM for the organization.
        #
        # Once IAM is enabled, the roles granted to each user and service account decide
        # what it may do, and a user or a service account without a grant is refused every
        # action. A user signed in with a session or an OAuth token always keeps seven
        # actions that no role can remove: `account_levels.read`,
        # `in_app_notification.read`, `organization.read`, `self.read`, `self.update`,
        # `whoami.read`, and `workspace.read`. The organization owner holds no roles and
        # is never refused for a missing grant. Once IAM is on, a scope on one of the
        # owner's own API keys still narrows that key.
        #
        # While IAM is disabled, grants and API key scopes change nothing, and users and
        # service accounts keep their existing permissions. Roles, grants, and scopes stay
        # as they are, so IAM can be enabled again without rewriting them. A change
        # applies to new requests within five seconds.
        #
        # Only the organization owner can call this endpoint. Its action is
        # `iam_settings.update`. Other users and service account tokens get `403`.
        #
        # @overload patch_all(enabled: nil, request_options: {})
        #
        # @param enabled [Boolean] `true` enables IAM for the organization, and `false` disables it.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamSettingsResponse]
        #
        # @see Telnyx::Models::Iam::SettingPatchAllParams
        def patch_all(params = {})
          parsed, options = Telnyx::Iam::SettingPatchAllParams.dump_request(params)
          @client.request(
            method: :patch,
            path: "iam/settings",
            body: parsed,
            model: Telnyx::Iam::IamSettingsResponse,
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
