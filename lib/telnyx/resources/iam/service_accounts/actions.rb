# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class ServiceAccounts
        # Principals for workloads, such as servers, pipelines, and integrations.
        class Actions
          # Sets a service account to `inactive` and deactivates every active token it
          # holds, so none of them authenticates until the service account is enabled and
          # each token is activated again.
          #
          # Only the organization owner can call this endpoint. Its action is
          # `service_accounts.disable`. Other users and service account tokens get `403`.
          #
          # @overload disable(id, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::ActionDisableParams
          def disable(id, params = {})
            @client.request(
              method: :post,
              path: ["iam/service_accounts/%1$s/actions/disable", id],
              model: Telnyx::Iam::IamServiceAccountResponse,
              options: params[:request_options]
            )
          end

          # Sets a service account back to `active`. Its tokens keep their status, so a
          # token that was deactivated, including by
          # `POST /v2/iam/service_accounts/{id}/actions/disable`, stays `inactive` until it
          # is activated.
          #
          # Only the organization owner can call this endpoint. Its action is
          # `service_accounts.enable`. Other users and service account tokens get `403`.
          #
          # @overload enable(id, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::IamServiceAccountResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::ActionEnableParams
          def enable(id, params = {})
            @client.request(
              method: :post,
              path: ["iam/service_accounts/%1$s/actions/enable", id],
              model: Telnyx::Iam::IamServiceAccountResponse,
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
end
