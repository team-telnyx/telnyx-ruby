# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoRetrieveTokensResponse < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse,
                Telnyx::Internal::AnyHash
              )
            end

          sig do
            returns(
              T::Array[
                Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data
              ]
            )
          end
          attr_accessor :data

          sig do
            returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta
            )
          end
          attr_reader :meta

          sig do
            params(
              meta:
                Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta::OrHash
            ).void
          end
          attr_writer :meta

          sig do
            params(
              data:
                T::Array[
                  Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data::OrHash
                ],
              meta:
                Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta::OrHash
            ).returns(T.attached_class)
          end
          def self.new(data:, meta:)
          end

          sig do
            override.returns(
              {
                data:
                  T::Array[
                    Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data
                  ],
                meta:
                  Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta
              }
            )
          end
          def to_hash
          end

          class Data < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data,
                  Telnyx::Internal::AnyHash
                )
              end

            # The identifier of the token, used to revoke it.
            sig { returns(String) }
            attr_accessor :id

            # The moment the token was minted.
            sig { returns(Time) }
            attr_accessor :created_at

            # The moment the token expires.
            sig { returns(Time) }
            attr_accessor :expires_at

            # The scope of the token, read or write.
            sig { returns(String) }
            attr_accessor :scope

            # The state of the token at the time of the request: active, expired or revoked.
            sig { returns(String) }
            attr_accessor :state

            sig do
              params(
                id: String,
                created_at: Time,
                expires_at: Time,
                scope: String,
                state: String
              ).returns(T.attached_class)
            end
            def self.new(
              # The identifier of the token, used to revoke it.
              id:,
              # The moment the token was minted.
              created_at:,
              # The moment the token expires.
              expires_at:,
              # The scope of the token, read or write.
              scope:,
              # The state of the token at the time of the request: active, expired or revoked.
              state:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  created_at: Time,
                  expires_at: Time,
                  scope: String,
                  state: String
                }
              )
            end
            def to_hash
            end
          end

          class Meta < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta,
                  Telnyx::Internal::AnyHash
                )
              end

            # The 1-based number of this page.
            sig { returns(Integer) }
            attr_accessor :page_number

            # The page size this page was asked for.
            sig { returns(Integer) }
            attr_accessor :page_size

            # The number of pages the whole matching list fills.
            sig { returns(Integer) }
            attr_accessor :total_pages

            # The number of tokens in the whole matching list.
            sig { returns(Integer) }
            attr_accessor :total_results

            sig do
              params(
                page_number: Integer,
                page_size: Integer,
                total_pages: Integer,
                total_results: Integer
              ).returns(T.attached_class)
            end
            def self.new(
              # The 1-based number of this page.
              page_number:,
              # The page size this page was asked for.
              page_size:,
              # The number of pages the whole matching list fills.
              total_pages:,
              # The number of tokens in the whole matching list.
              total_results:
            )
            end

            sig do
              override.returns(
                {
                  page_number: Integer,
                  page_size: Integer,
                  total_pages: Integer,
                  total_results: Integer
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
