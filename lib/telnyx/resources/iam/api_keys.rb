# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # The API keys of every user of the organization, the owner's included.
      class APIKeys
        # The API keys of every user of the organization, the owner's included.
        # @return [Telnyx::Resources::Iam::APIKeys::Actions]
        attr_reader :actions

        # Statements on one API key that narrow what it may do.
        # @return [Telnyx::Resources::Iam::APIKeys::Scopes]
        attr_reader :scopes

        # Lists the API keys of every user of the organization, the owner's included,
        # newest first, with each key's user, status, and when it was last used. Deleted
        # keys and the keys of blocked users are not listed. API keys are created in
        # Mission Control Portal or at `POST /v2/api_keys`, and a key's value is never
        # returned here.
        #
        # Its action is `organization_api_keys.read`. The organization owner can always
        # call this endpoint. Once the organization has enabled IAM, so can a user whose
        # roles allow the action. Service account tokens get `403`.
        #
        # @overload list(filter_status: nil, filter_status_ne: nil, filter_user_id: nil, page_number: nil, page_size: nil, request_options: {})
        #
        # @param filter_status [Array<Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatus>] Keeps the keys with these statuses. One value, or several separated by commas.
        #
        # @param filter_status_ne [Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatusNe] Leaves out the keys with this status.
        #
        # @param filter_user_id [String] Keeps the keys of this user.
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] The number of results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::IamAPIKey>]
        #
        # @see Telnyx::Models::Iam::APIKeyListParams
        def list(params = {})
          parsed, options = Telnyx::Iam::APIKeyListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "iam/api_keys",
            query: query.transform_keys(
              filter_status: "filter[status]",
              filter_status_ne: "filter[status][ne]",
              filter_user_id: "filter[user_id]",
              page_number: "page[number]",
              page_size: "page[size]"
            ),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Iam::IamAPIKey,
            options: options
          )
        end

        # Deletes an API key of any user of the organization, which revokes it for good.
        # The response shows the key as it was just before the deletion.
        #
        # Its action is `organization_api_keys.delete`. The organization owner can always
        # call this endpoint. Once the organization has enabled IAM, so can a user whose
        # roles allow the action. Service account tokens get `403`.
        #
        # @overload delete(id, request_options: {})
        #
        # @param id [String] The API key's ID, starting with `KEY`.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::IamAPIKeyResponse]
        #
        # @see Telnyx::Models::Iam::APIKeyDeleteParams
        def delete(id, params = {})
          @client.request(
            method: :delete,
            path: ["iam/api_keys/%1$s", id],
            model: Telnyx::Iam::IamAPIKeyResponse,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @actions = Telnyx::Resources::Iam::APIKeys::Actions.new(client: client)
          @scopes = Telnyx::Resources::Iam::APIKeys::Scopes.new(client: client)
        end
      end
    end
  end
end
