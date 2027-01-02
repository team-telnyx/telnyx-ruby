# typed: strong

module Telnyx
  module Resources
    class Iam
      class ServiceAccounts
        # The credentials a service account authenticates with.
        class Tokens
          # The credentials a service account authenticates with.
          sig do
            returns(Telnyx::Resources::Iam::ServiceAccounts::Tokens::Actions)
          end
          attr_reader :actions

          # Creates a token for an active service account and returns its value in `token`.
          # The value is shown only in this response, so store it when it is created. The
          # workload sends it as `Authorization: Bearer <token>`. Once the organization has
          # enabled IAM, the service account's roles decide each request it sends. A token
          # without `expires_at` never expires.
          #
          # This endpoint takes an API key or a Mission Control Portal session, not an OAuth
          # access token.
          #
          # Its action is `service_account_tokens.create`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              name: String,
              expires_at: T.nilable(Time),
              tags: T::Array[String],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse)
          end
          def create(
            # The service account's ID.
            id,
            # The token's name, unique among the service account's tokens.
            name:,
            # When the token expires, in the future. Leave it out for a token that never
            # expires. When IAM lifetime enforcement applies, creation requires an explicit
            # expiry within service_account_token_rules.max_lifetime_days from creation.
            # Existing tokens are not rewritten.
            expires_at: nil,
            # Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
            tags: nil,
            request_options: {}
          )
          end

          # Returns one token of a service account, without its value.
          #
          # Its action is `service_account_tokens.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              token_id: String,
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
            )
          end
          def retrieve(
            # The token's ID, starting with `SAT`.
            token_id,
            # The service account's ID.
            id:,
            request_options: {}
          )
          end

          # Changes a token's name, its tags, or both. A field left out keeps its value. The
          # service account must be active.
          #
          # Its action is `service_account_tokens.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              token_id: String,
              id: String,
              name: String,
              tags: T::Array[String],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
            )
          end
          def update(
            # Path param: The token's ID, starting with `SAT`.
            token_id,
            # Path param: The service account's ID.
            id:,
            # Body param: The token's name, unique among the service account's tokens.
            name: nil,
            # Body param: Up to 10 labels for grouping and filtering tokens, each up to 150
            # characters.
            tags: nil,
            request_options: {}
          )
          end

          # Lists a service account's tokens, newest first, without their values. Deleted
          # tokens are not listed.
          #
          # Its action is `service_account_tokens.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              filter_name_contains: String,
              filter_status:
                T::Array[
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::OrSymbol
                ],
              filter_tags_overlaps: T::Array[String],
              filter_used: T::Boolean,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::Iam::ServiceAccounts::IamServiceAccountToken
              ]
            )
          end
          def list(
            # The service account's ID.
            id,
            # Keeps the tokens whose name contains this text, without regard to case.
            filter_name_contains: nil,
            # Keeps the tokens with these statuses. One value, or several separated by commas.
            filter_status: nil,
            # Keeps the tokens with at least one of these tags. Repeat the parameter for each
            # tag.
            filter_tags_overlaps: nil,
            # `true` keeps the tokens that have authenticated a request, and `false` the
            # tokens never used.
            filter_used: nil,
            # The page to return, counting from 1.
            page_number: nil,
            # The number of results per page.
            page_size: nil,
            request_options: {}
          )
          end

          # Deletes a token. A deleted token no longer authenticates and cannot be activated
          # again.
          #
          # Its action is `service_account_tokens.delete`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              token_id: String,
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse
            )
          end
          def delete(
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
