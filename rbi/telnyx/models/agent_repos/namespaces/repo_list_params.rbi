# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoListParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          # Opaque continuation token from a previous page's meta.next_cursor; the page
          # starts with the first repository named after the cursor's repository.
          sig { returns(T.nilable(String)) }
          attr_reader :cursor

          sig { params(cursor: String).void }
          attr_writer :cursor

          # The order of the sort field: asc or desc.
          sig do
            returns(
              T.nilable(
                Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::OrSymbol
              )
            )
          end
          attr_reader :direction

          sig do
            params(
              direction:
                Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::OrSymbol
            ).void
          end
          attr_writer :direction

          # Page size; must be an integer between 1 and 200.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Keep only the repositories whose name or description contains this text.
          sig { returns(T.nilable(String)) }
          attr_reader :search

          sig { params(search: String).void }
          attr_writer :search

          # The field the page is ordered by. The order within one sort value is by name.
          sig do
            returns(
              T.nilable(
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::OrSymbol
              )
            )
          end
          attr_reader :sort

          sig do
            params(
              sort:
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::OrSymbol
            ).void
          end
          attr_writer :sort

          sig do
            params(
              namespace: String,
              cursor: String,
              direction:
                Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::OrSymbol,
              limit: Integer,
              search: String,
              sort:
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            # Opaque continuation token from a previous page's meta.next_cursor; the page
            # starts with the first repository named after the cursor's repository.
            cursor: nil,
            # The order of the sort field: asc or desc.
            direction: nil,
            # Page size; must be an integer between 1 and 200.
            limit: nil,
            # Keep only the repositories whose name or description contains this text.
            search: nil,
            # The field the page is ordered by. The order within one sort value is by name.
            sort: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                cursor: String,
                direction:
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::OrSymbol,
                limit: Integer,
                search: String,
                sort:
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # The order of the sort field: asc or desc.
          module Direction
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Direction
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ASC =
              T.let(
                :asc,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::TaggedSymbol
              )
            DESC =
              T.let(
                :desc,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Direction::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The field the page is ordered by. The order within one sort value is by name.
          module Sort
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Sort
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CREATED_AT =
              T.let(
                :created_at,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::TaggedSymbol
              )
            UPDATED_AT =
              T.let(
                :updated_at,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::TaggedSymbol
              )
            LAST_PUSH_AT =
              T.let(
                :last_push_at,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::TaggedSymbol
              )
            NAME =
              T.let(
                :name,
                Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AgentRepos::Namespaces::RepoListParams::Sort::TaggedSymbol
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
