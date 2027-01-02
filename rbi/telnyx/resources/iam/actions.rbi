# typed: strong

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
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Iam::ActionRetrieveResponse)
        end
        def retrieve(
          # An exact action ID.
          id,
          request_options: {}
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
        sig do
          params(
            filter_path: String,
            filter_path_contains: String,
            filter_product_id: String,
            filter_search: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[Telnyx::Iam::IamAction]
          )
        end
        def list(
          # Keeps the actions with an operation at exactly this path.
          filter_path: nil,
          # Keeps the actions with an operation whose path contains this text.
          filter_path_contains: nil,
          # Keeps the actions of one product.
          filter_product_id: nil,
          # Matches the action ID, its description, or the path of an operation it covers.
          filter_search: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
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
