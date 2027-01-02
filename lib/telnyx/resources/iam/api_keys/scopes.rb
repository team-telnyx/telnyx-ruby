# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class APIKeys
        # Statements on one API key that narrow what it may do.
        class Scopes
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::APIKeys::ScopeCreateParams} for more details.
          #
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
          #
          # @overload create(id, actions:, effect: nil, request_options: {})
          #
          # @param id [String] The API key's ID, starting with `KEY`.
          #
          # @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #
          # @param effect [Symbol, Telnyx::Models::Iam::APIKeys::ScopeCreateParams::Effect] Whether the statement allows or denies its actions to the key.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::APIKeys::IamAPIKeyScopeResponse]
          #
          # @see Telnyx::Models::Iam::APIKeys::ScopeCreateParams
          def create(id, params)
            parsed, options = Telnyx::Iam::APIKeys::ScopeCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["iam/api_keys/%1$s/scopes", id],
              body: parsed,
              model: Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::APIKeys::ScopeUpdateParams} for more details.
          #
          # Replaces a scope statement's effect and actions. Both are required. A change
          # applies to new requests within five seconds.
          #
          # Its action is `organization_api_keys.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload update(scope_id, id:, actions:, effect:, request_options: {})
          #
          # @param scope_id [String] Path param: The scope statement's ID.
          #
          # @param id [String] Path param: The API key's ID, starting with `KEY`.
          #
          # @param actions [Array<String>] Body param: Exact action IDs from `GET /v2/iam/actions`, wildcards such as `numb
          #
          # @param effect [Symbol, Telnyx::Models::Iam::APIKeys::ScopeUpdateParams::Effect] Body param: Whether the statement allows or denies its actions to the key.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::APIKeys::IamAPIKeyScopeResponse]
          #
          # @see Telnyx::Models::Iam::APIKeys::ScopeUpdateParams
          def update(scope_id, params)
            parsed, options = Telnyx::Iam::APIKeys::ScopeUpdateParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :put,
              path: ["iam/api_keys/%1$s/scopes/%2$s", id, scope_id],
              body: parsed,
              model: Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse,
              options: options
            )
          end

          # Lists the scope statements of an API key, oldest first. A key without scope
          # statements may do everything its user may do.
          #
          # Its action is `organization_api_keys.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload list(id, page_number: nil, page_size: nil, request_options: {})
          #
          # @param id [String] The API key's ID, starting with `KEY`.
          #
          # @param page_number [Integer] The page to return, counting from 1.
          #
          # @param page_size [Integer] The number of results per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::APIKeys::IamAPIKeyScope>]
          #
          # @see Telnyx::Models::Iam::APIKeys::ScopeListParams
          def list(id, params = {})
            parsed, options = Telnyx::Iam::APIKeys::ScopeListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["iam/api_keys/%1$s/scopes", id],
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::Iam::APIKeys::IamAPIKeyScope,
              options: options
            )
          end

          # Deletes one scope statement. A key left without scope statements is no longer
          # narrowed.
          #
          # Its action is `organization_api_keys.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload delete(scope_id, id:, request_options: {})
          #
          # @param scope_id [String] The scope statement's ID.
          #
          # @param id [String] The API key's ID, starting with `KEY`.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::APIKeys::IamAPIKeyScopeResponse]
          #
          # @see Telnyx::Models::Iam::APIKeys::ScopeDeleteParams
          def delete(scope_id, params)
            parsed, options = Telnyx::Iam::APIKeys::ScopeDeleteParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["iam/api_keys/%1$s/scopes/%2$s", id, scope_id],
              model: Telnyx::Iam::APIKeys::IamAPIKeyScopeResponse,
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
end
