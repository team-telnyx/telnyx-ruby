# typed: strong

module Telnyx
  module Resources
    class Iam
      class APIKeys
        # Statements on one API key that narrow what it may do.
        class Scopes
          # Adds one scope statement to an API key of any user of the organization, the
          # owner's own keys included. A scope narrows what the key may do and never adds to
          # it. A request with the key needs an allow from the user's roles and an allow
          # from the scope, and a deny in the scope refuses its actions. For the
          # organization owner, who holds no roles, the scope alone narrows the key.
          #
          # A scope statement has an effect, `allow` unless it says `deny`, and a list of
          # actions: exact action IDs, wildcards such as `number_order.*`, or `*`. Scopes
          # apply only while the organization has enabled IAM. While IAM is disabled, a
          # scoped key does whatever its user may do. A change applies to new requests
          # within five seconds.
          #
          # Its action is `organization_api_keys.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              actions: T::Array[String],
              effect: Telnyx::Iam::APIKeys::ScopeCreateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse)
          end
          def create(
            # The API key's ID, starting with `KEY`.
            id,
            # Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
            # which covers every action ID that starts with `number_order.`, or `*`, which
            # covers every action. Every entry must match the catalog. Duplicates are removed.
            actions:,
            # Whether the statement allows or denies its actions to the key.
            effect: nil,
            request_options: {}
          )
          end

          # Replaces a scope statement's effect and actions. Both are required. A change
          # applies to new requests within five seconds.
          #
          # Its action is `organization_api_keys.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              scope_id: String,
              id: String,
              actions: T::Array[String],
              effect: Telnyx::Iam::APIKeys::ScopeUpdateParams::Effect::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse)
          end
          def update(
            # Path param: The scope statement's ID.
            scope_id,
            # Path param: The API key's ID, starting with `KEY`.
            id:,
            # Body param: Exact action IDs from `GET /v2/iam/actions`, wildcards such as
            # `number_order.*`, which covers every action ID that starts with `number_order.`,
            # or `*`, which covers every action. Every entry must match the catalog.
            # Duplicates are removed.
            actions:,
            # Body param: Whether the statement allows or denies its actions to the key.
            effect:,
            request_options: {}
          )
          end

          # Lists the scope statements of an API key, oldest first. A key without scope
          # statements may do everything its user may do.
          #
          # Its action is `organization_api_keys.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              id: String,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Internal::DefaultFlatPagination[
                Telnyx::Iam::APIKeys::IamAPIKeyScope
              ]
            )
          end
          def list(
            # The API key's ID, starting with `KEY`.
            id,
            # The page to return, counting from 1.
            page_number: nil,
            # The number of results per page.
            page_size: nil,
            request_options: {}
          )
          end

          # Deletes one scope statement. A key left without scope statements is no longer
          # narrowed.
          #
          # Its action is `organization_api_keys.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          sig do
            params(
              scope_id: String,
              id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse)
          end
          def delete(
            # The scope statement's ID.
            scope_id,
            # The API key's ID, starting with `KEY`.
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
