# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class APIKeys
        # The API keys of every user of the organization, the owner's included.
        class Actions
          # Sets an API key of any user of the organization to `active`, so it authenticates
          # again. An expired key cannot be activated and answers `422`.
          #
          # Its action is `organization_api_keys.activate`. The organization owner can
          # always call this endpoint. Once the organization has enabled IAM, so can a user
          # whose roles allow the action. Service account tokens get `403`.
          #
          # @overload activate(id, request_options: {})
          #
          # @param id [String] The API key's ID, starting with `KEY`.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::IamAPIKeyResponse]
          #
          # @see Telnyx::Models::Iam::APIKeys::ActionActivateParams
          def activate(id, params = {})
            @client.request(
              method: :post,
              path: ["iam/api_keys/%1$s/actions/activate", id],
              model: Telnyx::Iam::IamAPIKeyResponse,
              options: params[:request_options]
            )
          end

          # Sets an API key of any user of the organization to `inactive`, so it stops
          # authenticating until it is activated again. An expired key answers `422`.
          #
          # Its action is `organization_api_keys.deactivate`. The organization owner can
          # always call this endpoint. Once the organization has enabled IAM, so can a user
          # whose roles allow the action. Service account tokens get `403`.
          #
          # @overload deactivate(id, request_options: {})
          #
          # @param id [String] The API key's ID, starting with `KEY`.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::IamAPIKeyResponse]
          #
          # @see Telnyx::Models::Iam::APIKeys::ActionDeactivateParams
          def deactivate(id, params = {})
            @client.request(
              method: :post,
              path: ["iam/api_keys/%1$s/actions/deactivate", id],
              model: Telnyx::Iam::IamAPIKeyResponse,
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
