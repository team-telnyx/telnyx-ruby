# typed: strong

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
            # Only the organization owner can call this endpoint. Its action is
            # `service_account_tokens.activate`. Other users and service account tokens get
            # `403`.
            sig do
              params(
                token_id: String,
                id: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
              )
            end
            def activate(
              # The token's ID, starting with `SAT`.
              token_id,
              # The service account's ID.
              id:,
              request_options: {}
            )
            end

            # Sets a token to `inactive`, so it stops authenticating until it is activated
            # again. The service account must be active. To stop every token of a service
            # account at once, disable the service account.
            #
            # Only the organization owner can call this endpoint. Its action is
            # `service_account_tokens.deactivate`. Other users and service account tokens get
            # `403`.
            sig do
              params(
                token_id: String,
                id: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
              )
            end
            def deactivate(
              # The token's ID, starting with `SAT`.
              token_id,
              # The service account's ID.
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
  end
end
