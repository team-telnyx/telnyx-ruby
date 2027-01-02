# typed: strong

module Telnyx
  module Resources
    class Iam
      # The API keys of every user of the organization, the owner's included.
      class APIKeys
        # The API keys of every user of the organization, the owner's included.
        sig { returns(Telnyx::Resources::Iam::APIKeys::Actions) }
        attr_reader :actions

        # Statements on one API key that narrow what it may do.
        sig { returns(Telnyx::Resources::Iam::APIKeys::Scopes) }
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
        sig do
          params(
            filter_status:
              T::Array[Telnyx::Iam::APIKeyListParams::FilterStatus::OrSymbol],
            filter_status_ne:
              Telnyx::Iam::APIKeyListParams::FilterStatusNe::OrSymbol,
            filter_user_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[Telnyx::Iam::IamAPIKey]
          )
        end
        def list(
          # Keeps the keys with these statuses. One value, or several separated by commas.
          filter_status: nil,
          # Leaves out the keys with this status.
          filter_status_ne: nil,
          # Keeps the keys of this user.
          filter_user_id: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        # Deletes an API key of any user of the organization, which revokes it for good.
        # The response shows the key as it was just before the deletion.
        #
        # Its action is `organization_api_keys.delete`. The organization owner can always
        # call this endpoint. Once the organization has enabled IAM, so can a user whose
        # roles allow the action. Service account tokens get `403`.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Iam::IamAPIKeyResponse)
        end
        def delete(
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
