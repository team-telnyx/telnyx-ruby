# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoRetrieveTokensParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # The 1-based page number to answer; the default is 1. page is also accepted as
          # the plain spelling page.
          sig { returns(T.nilable(Integer)) }
          attr_reader :page_number

          sig { params(page_number: Integer).void }
          attr_writer :page_number

          # The page size, an integer from 1 to 100; the default is 30. per_page is also
          # accepted as the plain spelling.
          sig { returns(T.nilable(Integer)) }
          attr_reader :page_size

          sig { params(page_size: Integer).void }
          attr_writer :page_size

          # Which tokens to list: active (the default), expired, revoked or all, judged at
          # the time of the request.
          sig do
            returns(
              T.nilable(
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::OrSymbol
              )
            )
          end
          attr_reader :state

          sig do
            params(
              state:
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::OrSymbol
            ).void
          end
          attr_writer :state

          sig do
            params(
              namespace: String,
              name: String,
              page_number: Integer,
              page_size: Integer,
              state:
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # The 1-based page number to answer; the default is 1. page is also accepted as
            # the plain spelling page.
            page_number: nil,
            # The page size, an integer from 1 to 100; the default is 30. per_page is also
            # accepted as the plain spelling.
            page_size: nil,
            # Which tokens to list: active (the default), expired, revoked or all, judged at
            # the time of the request.
            state: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                page_number: Integer,
                page_size: Integer,
                state:
                  Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Which tokens to list: active (the default), expired, revoked or all, judged at
          # the time of the request.
          module State
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACTIVE =
              T.let(
                :active,
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::TaggedSymbol
              )
            REVOKED =
              T.let(
                :revoked,
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::TaggedSymbol
              )
            ALL =
              T.let(
                :all,
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::TaggedSymbol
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
