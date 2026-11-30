# typed: strong

module Telnyx
  module Resources
    class Iam
      class APIKeys
        # The API keys of every user of the organization, the owner's included.
        class Actions
          # Sets an API key of any user of the organization to `active`, so it authenticates
          # again. An expired key cannot be activated and answers `422`.
          #
          # Only the organization owner can call this endpoint. Its action is
          # `organization_api_keys.activate`. Other users and service account tokens get
          # `403`.
          sig do
            params(
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::IamAPIKeyResponse)
          end
          def activate(
            # The API key's ID, starting with `KEY`.
            id,
            request_options: {}
          )
          end

          # Sets an API key of any user of the organization to `inactive`, so it stops
          # authenticating until it is activated again. An expired key answers `422`.
          #
          # Only the organization owner can call this endpoint. Its action is
          # `organization_api_keys.deactivate`. Other users and service account tokens get
          # `403`.
          sig do
            params(
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::IamAPIKeyResponse)
          end
          def deactivate(
            # The API key's ID, starting with `KEY`.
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
