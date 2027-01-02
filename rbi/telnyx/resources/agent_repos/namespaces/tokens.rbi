# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        # Per-repository Git credentials.
        class Tokens
          # Mints a token for one repository. The plaintext token is shown once, in this
          # answer, and only its digest is stored. A token without an explicit scope
          # defaults to write and one without an explicit ttl defaults to 86400 seconds; ttl
          # must be between 60 seconds and one year.
          sig do
            params(
              namespace: String,
              repo: String,
              scope:
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::OrSymbol,
              ttl: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::TokenCreateResponse
            )
          end
          def create(
            # The namespace that holds the repository the token may act on.
            namespace,
            # The name of the repository the token may act on.
            repo:,
            # What the token lets a git client do; read or write. The default is write.
            scope: nil,
            # The lifetime of the token, in seconds; between 60 and one year. The default is
            # 86400, one day.
            ttl: nil,
            request_options: {}
          )
          end

          # Revokes the token with this id. The token is identified by id alone; the
          # namespace in the path is not checked against the token record.
          sig do
            params(
              id: String,
              namespace: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::TokenDeleteResponse
            )
          end
          def delete(
            # The identifier of the token to revoke.
            id,
            # The namespace of the request.
            namespace:,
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
