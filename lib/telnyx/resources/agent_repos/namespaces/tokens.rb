# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        # Per-repository Git credentials.
        class Tokens
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams} for more details.
          #
          # Mints a token for one repository. The plaintext token is shown once, in this
          # answer, and only its digest is stored. A token without an explicit scope
          # defaults to write and one without an explicit ttl defaults to 86400 seconds; ttl
          # must be between 60 seconds and one year.
          #
          # @overload create(namespace, repo:, scope: nil, ttl: nil, request_options: {})
          #
          # @param namespace [String] The namespace that holds the repository the token may act on.
          #
          # @param repo [String] The name of the repository the token may act on.
          #
          # @param scope [Symbol, Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams::Scope] What the token lets a git client do; read or write. The default is write.
          #
          # @param ttl [Integer] The lifetime of the token, in seconds; between 60 and one year. The default is 8
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::TokenCreateResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams
          def create(namespace, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::TokenCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/tokens", namespace],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::TokenCreateResponse,
              options: options
            )
          end

          # Revokes the token with this id. The token is identified by id alone; the
          # namespace in the path is not checked against the token record.
          #
          # @overload delete(id, namespace:, request_options: {})
          #
          # @param id [String] The identifier of the token to revoke.
          #
          # @param namespace [String] The namespace of the request.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::TokenDeleteResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::TokenDeleteParams
          def delete(id, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::TokenDeleteParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["agent_repos/namespaces/%1$s/tokens/%2$s", namespace, id],
              model: Telnyx::Models::AgentRepos::Namespaces::TokenDeleteResponse,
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
