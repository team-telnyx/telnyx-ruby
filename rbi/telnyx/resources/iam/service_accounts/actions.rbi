# typed: strong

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
          sig do
            params(
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::IamServiceAccountResponse)
          end
          def disable(
            # The service account's ID.
            id,
            request_options: {}
          )
          end

          # Sets a service account back to `active`. Its tokens keep their status, so a
          # token that was deactivated, including by
          # `POST /v2/iam/service_accounts/{id}/actions/disable`, stays `inactive` until it
          # is activated.
          #
          # Only the organization owner can call this endpoint. Its action is
          # `service_accounts.enable`. Other users and service account tokens get `403`.
          sig do
            params(
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::IamServiceAccountResponse)
          end
          def enable(
            # The service account's ID.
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
  end
end
