# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class TokenCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::TokenCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          # The name of the repository the token may act on.
          sig { returns(String) }
          attr_accessor :repo

          # What the token lets a git client do; read or write. The default is write.
          sig do
            returns(
              T.nilable(
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::OrSymbol
              )
            )
          end
          attr_reader :scope

          sig do
            params(
              scope:
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::OrSymbol
            ).void
          end
          attr_writer :scope

          # The lifetime of the token, in seconds; between 60 and one year. The default is
          # 86400, one day.
          sig { returns(T.nilable(Integer)) }
          attr_reader :ttl

          sig { params(ttl: Integer).void }
          attr_writer :ttl

          sig do
            params(
              namespace: String,
              repo: String,
              scope:
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::OrSymbol,
              ttl: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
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

          sig do
            override.returns(
              {
                namespace: String,
                repo: String,
                scope:
                  Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::OrSymbol,
                ttl: Integer,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # What the token lets a git client do; read or write. The default is write.
          module Scope
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            READ =
              T.let(
                :read,
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::TaggedSymbol
              )
            WRITE =
              T.let(
                :write,
                Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
