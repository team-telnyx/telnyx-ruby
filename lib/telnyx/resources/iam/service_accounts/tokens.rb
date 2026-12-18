# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class ServiceAccounts
        # The credentials a service account authenticates with.
        class Tokens
          # The credentials a service account authenticates with.
          # @return [Telnyx::Resources::Iam::ServiceAccounts::Tokens::Actions]
          attr_reader :actions

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::ServiceAccounts::TokenCreateParams} for more details.
          #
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
          #
          # @overload create(id, name:, expires_at: nil, tags: nil, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param name [String] The token's name, unique among the service account's tokens.
          #
          # @param expires_at [Time, nil] When the token expires, in the future. Leave it out for a token that never expir
          #
          # @param tags [Array<String>] Up to 10 labels for grouping and filtering tokens, each up to 150 characters.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::TokenCreateParams
          def create(id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::TokenCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["iam/service_accounts/%1$s/tokens", id],
              body: parsed,
              model: Telnyx::Models::Iam::ServiceAccounts::TokenCreateResponse,
              options: options
            )
          end

          # Returns one token of a service account, without its value.
          #
          # Its action is `service_account_tokens.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload retrieve(token_id, id:, request_options: {})
          #
          # @param token_id [String] The token's ID, starting with `SAT`.
          #
          # @param id [String] The service account's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountTokenResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::TokenRetrieveParams
          def retrieve(token_id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::TokenRetrieveParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["iam/service_accounts/%1$s/tokens/%2$s", id, token_id],
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::ServiceAccounts::TokenUpdateParams} for more details.
          #
          # Changes a token's name, its tags, or both. A field left out keeps its value. The
          # service account must be active.
          #
          # Its action is `service_account_tokens.update`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload update(token_id, id:, name: nil, tags: nil, request_options: {})
          #
          # @param token_id [String] Path param: The token's ID, starting with `SAT`.
          #
          # @param id [String] Path param: The service account's ID.
          #
          # @param name [String] Body param: The token's name, unique among the service account's tokens.
          #
          # @param tags [Array<String>] Body param: Up to 10 labels for grouping and filtering tokens, each up to 150 ch
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountTokenResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::TokenUpdateParams
          def update(token_id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::TokenUpdateParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :patch,
              path: ["iam/service_accounts/%1$s/tokens/%2$s", id, token_id],
              body: parsed,
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Iam::ServiceAccounts::TokenListParams} for more details.
          #
          # Lists a service account's tokens, newest first, without their values. Deleted
          # tokens are not listed.
          #
          # Its action is `service_account_tokens.read`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload list(id, filter_name_contains: nil, filter_status: nil, filter_tags_overlaps: nil, filter_used: nil, page_number: nil, page_size: nil, request_options: {})
          #
          # @param id [String] The service account's ID.
          #
          # @param filter_name_contains [String] Keeps the tokens whose name contains this text, without regard to case.
          #
          # @param filter_status [Array<Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenListParams::FilterStatus>] Keeps the tokens with these statuses. One value, or several separated by commas.
          #
          # @param filter_tags_overlaps [Array<String>] Keeps the tokens with at least one of these tags. Repeat the parameter for each
          #
          # @param filter_used [Boolean] `true` keeps the tokens that have authenticated a request, and `false` the token
          #
          # @param page_number [Integer] The page to return, counting from 1.
          #
          # @param page_size [Integer] The number of results per page.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountToken>]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::TokenListParams
          def list(id, params = {})
            parsed, options = Telnyx::Iam::ServiceAccounts::TokenListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["iam/service_accounts/%1$s/tokens", id],
              query: query.transform_keys(
                filter_name_contains: "filter[name][contains]",
                filter_status: "filter[status]",
                filter_tags_overlaps: "filter[tags][overlaps]",
                filter_used: "filter[used]",
                page_number: "page[number]",
                page_size: "page[size]"
              ),
              page: Telnyx::Internal::DefaultFlatPagination,
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountToken,
              options: options
            )
          end

          # Deletes a token. A deleted token no longer authenticates and cannot be activated
          # again.
          #
          # Its action is `service_account_tokens.delete`. The organization owner can always
          # call this endpoint. Once the organization has enabled IAM, so can a user whose
          # roles allow the action. Service account tokens get `403`.
          #
          # @overload delete(token_id, id:, request_options: {})
          #
          # @param token_id [String] The token's ID, starting with `SAT`.
          #
          # @param id [String] The service account's ID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountTokenResponse]
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::TokenDeleteParams
          def delete(token_id, params)
            parsed, options = Telnyx::Iam::ServiceAccounts::TokenDeleteParams.dump_request(params)
            id =
              parsed.delete(:id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["iam/service_accounts/%1$s/tokens/%2$s", id, token_id],
              model: Telnyx::Iam::ServiceAccounts::IamServiceAccountTokenResponse,
              options: options
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
            @actions = Telnyx::Resources::Iam::ServiceAccounts::Tokens::Actions.new(client: client)
          end
        end
      end
    end
  end
end
