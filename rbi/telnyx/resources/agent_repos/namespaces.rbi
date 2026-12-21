# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      # Groups of repositories in an organization.
      class Namespaces
        sig { returns(Telnyx::Resources::AgentRepos::Namespaces::Repos) }
        attr_reader :repos

        # Per-repository Git credentials.
        sig { returns(Telnyx::Resources::AgentRepos::Namespaces::Tokens) }
        attr_reader :tokens

        # Creates a namespace, a named group of repositories, in the organization. Names
        # are 2 to 63 characters of letters, digits, `.`, `_` and `-`, start with a letter
        # or digit, and are unique within the organization. Creating a repository in a
        # namespace that does not exist also creates it.
        sig do
          params(
            namespace: String,
            region: String,
            storage:
              Telnyx::AgentRepos::NamespaceCreateParams::Storage::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AgentRepos::NamespaceCreateResponse)
        end
        def create(
          # the name of the namespace to create
          namespace:,
          # empty, "us" or "eu"
          region: nil,
          # Where the namespace's repositories are stored. Always `customer`: repositories
          # live in a bucket in the organization's own Telnyx Cloud Storage account.
          storage: nil,
          request_options: {}
        )
        end

        # Returns one namespace of the organization.
        sig do
          params(
            namespace: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AgentRepos::NamespaceRetrieveResponse)
        end
        def retrieve(
          # the name of the namespace
          namespace,
          request_options: {}
        )
        end

        # Lists the namespaces of the organization in ascending name order, one page at a
        # time. Pass `meta.next_cursor` as `cursor` for the next page; an empty
        # `next_cursor` marks the last page.
        sig do
          params(
            cursor: String,
            limit: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AgentRepos::NamespaceListResponse)
        end
        def list(
          # the next_cursor of a previous page; absent for the first page
          cursor: nil,
          # page size, an integer from 1 to 200; the default is 50
          limit: nil,
          request_options: {}
        )
        end

        # Deletes a namespace that holds no repositories. A namespace that still contains
        # repositories answers `409`.
        sig do
          params(
            namespace: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def delete(
          # the name of the namespace
          namespace,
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
