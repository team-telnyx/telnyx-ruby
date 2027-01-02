# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      # The catalog of actions that routes declare and statements allow or deny.
      class Actions
        # Returns one action of the catalog and the operations it covers.
        #
        # Its action is `actions.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload retrieve(id, request_options: {})
        #
        # @param id [String] An exact action ID.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Iam::ActionRetrieveResponse]
        #
        # @see Telnyx::Models::Iam::ActionRetrieveParams
        def retrieve(id, params = {})
          @client.request(
            method: :get,
            path: ["iam/actions/%1$s", id],
            model: Telnyx::Models::Iam::ActionRetrieveResponse,
            options: params[:request_options]
          )
        end

        # Lists the actions that routes declare and statements allow or deny, with the
        # operations each action covers. The catalog is the same for every organization.
        # Search it by action ID, description, or path, or filter it by product or by the
        # path of an operation.
        #
        # Its action is `actions.read`. The organization owner can always call this
        # endpoint. Once the organization has enabled IAM, so can a user whose roles allow
        # the action. Service account tokens get `403`.
        #
        # @overload list(filter_path: nil, filter_path_contains: nil, filter_product_id: nil, filter_search: nil, page_number: nil, page_size: nil, request_options: {})
        #
        # @param filter_path [String] Keeps the actions with an operation at exactly this path.
        #
        # @param filter_path_contains [String] Keeps the actions with an operation whose path contains this text.
        #
        # @param filter_product_id [String] Keeps the actions of one product.
        #
        # @param filter_search [String] Matches the action ID, its description, or the path of an operation it covers.
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] The number of results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::IamAction>]
        #
        # @see Telnyx::Models::Iam::ActionListParams
        def list(params = {})
          parsed, options = Telnyx::Iam::ActionListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "iam/actions",
            query: query.transform_keys(
              filter_path: "filter[path]",
              filter_path_contains: "filter[path][contains]",
              filter_product_id: "filter[product_id]",
              filter_search: "filter[search]",
              page_number: "page[number]",
              page_size: "page[size]"
            ),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Iam::IamAction,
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
