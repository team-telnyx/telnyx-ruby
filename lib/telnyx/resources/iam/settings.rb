# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # Whether the organization has enabled IAM.
      class Settings
        # Whether the organization has enabled IAM.
        # @return [Telnyx::Resources::Iam::Settings::Actions]
        attr_reader :actions

        # Returns IAM enablement and the organization's API-key and service account token
        # rules. An organization starts with IAM disabled, and `updated_at` is `null`
        # until its settings are first changed.
        #
        # Rules apply when IAM is enabled and enforcement is active. API-key lifetime caps
        # apply on creation and user updates; service account token lifetime caps apply on
        # creation only. Existing credentials are not rewritten.
        #
        # Its action is `iam_settings.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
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

        # Updates IAM enablement and the organization's API-key and service account token
        # rules.
        #
        # Once IAM is enabled, the roles granted to each user, group, and service account
        # decide what it may do, and a user or a service account without a grant is
        # refused every action. A user signed in with a session or an OAuth token always
        # keeps seven actions that no role can remove: `account_levels.read`,
        # `in_app_notification.read`, `organization.read`, `self.read`, `self.update`,
        # `whoami.read`, and `workspace.read`. The organization owner holds no roles and
        # is never refused for a missing grant. Once IAM is on, a scope on one of the
        # owner's own API keys still narrows that key.
        #
        # While IAM is disabled, grants, API key scopes, and credential rules change
        # nothing, and users and service accounts keep their existing permissions. Roles,
        # grants, scopes, and rules stay as they are, so IAM can be enabled again without
        # rewriting them. Omitted fields keep their current values; setting a lifetime cap
        # to `null` clears it. Existing credentials are not rewritten. A change applies to
        # new requests within five seconds.
        #
        # Its action is `iam_settings.update`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload patch_all(enabled: nil, service_account_token_rules: nil, v2_api_key_rules: nil, request_options: {})
        #
        # @param enabled [Boolean] `true` enables IAM for the organization, and `false` disables it.
        #
        # @param service_account_token_rules [Telnyx::Models::Iam::IamServiceAccountTokenRules]
        #
        # @param v2_api_key_rules [Telnyx::Models::Iam::IamV2APIKeyRules]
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
          @actions = Telnyx::Resources::Iam::Settings::Actions.new(client: client)
        end
      end
    end
  end
end
