# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class ServiceAccounts
        class Tokens
          # The credentials a service account authenticates with.
          class Actions
            # Sets a token to `active`. The service account must be active. A token
            # authenticates while it is `active`, its service account is `active`, and it has
            # not expired.
            #
            # Its action is `service_account_tokens.activate`. The organization owner can
            # always call this endpoint. Once the organization has enabled IAM, so can a user
            # whose roles allow the action. Service account tokens get `403`.
            #
            # @overload activate(token_id, id:, request_options: {})
            #
            # @param token_id [String] The token's ID, starting with `SAT`.
            #
            # @param id [String] The service account's ID.
            #
            # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountTokenResponse]
            #
            # @see Telnyx::Models::Iam::ServiceAccounts::Tokens::ActionActivateParams
            def activate(token_id, params)
              parsed, options = Telnyx::Iam::ServiceAccounts::Tokens::ActionActivateParams.dump_request(params)
              id =
                parsed.delete(:id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                method: :post,
                path: ["iam/service_accounts/%1$s/tokens/%2$s/actions/activate", id, token_id],
                model: Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
                options: options
              )
            end

            # Sets a token to `inactive`, so it stops authenticating until it is activated
            # again. The service account must be active. To stop every token of a service
            # account at once, disable the service account.
            #
            # Its action is `service_account_tokens.deactivate`. The organization owner can
            # always call this endpoint. Once the organization has enabled IAM, so can a user
            # whose roles allow the action. Service account tokens get `403`.
            #
            # @overload deactivate(token_id, id:, request_options: {})
            #
            # @param token_id [String] The token's ID, starting with `SAT`.
            #
            # @param id [String] The service account's ID.
            #
            # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountTokenResponse]
            #
            # @see Telnyx::Models::Iam::ServiceAccounts::Tokens::ActionDeactivateParams
            def deactivate(token_id, params)
              parsed, options = Telnyx::Iam::ServiceAccounts::Tokens::ActionDeactivateParams.dump_request(params)
              id =
                parsed.delete(:id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                method: :post,
                path: ["iam/service_accounts/%1$s/tokens/%2$s/actions/deactivate", id, token_id],
                model: Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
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
  end
end
