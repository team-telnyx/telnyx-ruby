# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        class Repos
          # Write commits and manage branches over REST.
          sig do
            returns(Telnyx::Resources::AgentRepos::Namespaces::Repos::Branches)
          end
          attr_reader :branches

          # Creates one repository and mints its first write token. The token plaintext is
          # shown once in this answer and never stored.
          sig do
            params(
              namespace: String,
              name: String,
              default_branch: String,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoCreateResponse
            )
          end
          def create(
            # The namespace that holds the repositories.
            namespace,
            # 2 to 63 characters of letters, digits, '.', '\_' and '-', starting with a letter
            # or digit
            name:,
            # named without its refs/heads/ prefix
            default_branch: nil,
            description: nil,
            read_only: nil,
            request_options: {}
          )
          end

          # One repository's view. The view carries no token.
          sig do
            params(
              name: String,
              namespace: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveResponse
            )
          end
          def retrieve(
            # The name of the repository.
            name,
            # The namespace of the repository.
            namespace:,
            request_options: {}
          )
          end

          # Changes the fields the body names on a snapshot of the repository and writes the
          # change with one conditional swap of the manifest. A field the body leaves out
          # stays as it is. A repository that changed underneath the snapshot answers 409.
          sig do
            params(
              name: String,
              namespace: String,
              default_branch: String,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoUpdateResponse
            )
          end
          def update(
            # Path param: The name of the repository.
            name,
            # Path param: The namespace of the repository.
            namespace:,
            # Body param: a valid branch name, without its refs/heads/ prefix; does not move
            # HEAD
            default_branch: nil,
            # Body param: at most 500 characters; an empty string clears it
            description: nil,
            # Body param: a present false lifts the flag
            read_only: nil,
            request_options: {}
          )
          end

          # One page of one namespace's repositories. The order and the matching
          # repositories come from the sort, direction and search query parameters; the page
          # continues from the cursor query parameter.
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
            ).returns(Telnyx::Models::AgentRepos::Namespaces::RepoListResponse)
          end
          def list(
            # The namespace that holds the repositories.
            namespace,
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

          # Deletes the repository's manifest. Object files no manifest names are removed
          # later by the sweep.
          sig do
            params(
              name: String,
              namespace: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoDeleteResponse
            )
          end
          def delete(
            # The name of the repository.
            name,
            # The namespace of the repository.
            namespace:,
            request_options: {}
          )
          end

          # Writes one commit on a branch for callers that have no git client. The branch's
          # current head is the commit's parent; a branch that does not exist yet is
          # created. Like a push, the object files go first and the manifest is swapped
          # second.
          sig do
            params(
              name: String,
              namespace: String,
              author:
                Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author::OrHash,
              branch: String,
              changes:
                T::Array[
                  Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change::OrHash
                ],
              message: String,
              expected_head: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoCommitsResponse
            )
          end
          def commits(
            # Path param: the name of the repository
            name,
            # Path param: the namespace of the repository
            namespace:,
            # Body param: the identity the commit names as its author and committer
            author:,
            # Body param: the branch to commit on; created when it does not exist
            branch:,
            # Body param
            changes:,
            # Body param: the commit message; required
            message:,
            # Body param: when set, the commit is written only when the branch is at this
            # hash; a stale value is 409
            expected_head: nil,
            request_options: {}
          )
          end

          # Merges the repository's pack files into one new pack and swaps the manifest. The
          # change is one conditional write of the manifest: when the repository changed
          # during the compaction, nothing was written and the request may be repeated. A
          # repository with zero or one pack is returned unchanged. The request carries no
          # body; any body is ignored.
          sig do
            params(
              name: String,
              namespace: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoCompactResponse
            )
          end
          def compact(
            # the name of the repository
            name,
            # the namespace of the repository
            namespace:,
            request_options: {}
          )
          end

          # The fork's manifest names the same object files as its parent; nothing is copied
          # in the bucket. A write token for the fork is minted; the plaintext is shown once
          # here and never stored.
          sig do
            params(
              path_name: String,
              namespace: String,
              body_name: String,
              default_branch_only: T::Boolean,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Models::AgentRepos::Namespaces::RepoForkResponse)
          end
          def fork_(
            # Path param: The name of the repository to fork.
            path_name,
            # Path param: The namespace of the parent and of the fork.
            namespace:,
            # Body param: name of the fork: 2 to 63 characters of letters, digits, '.', '\_'
            # and '-', starting with a letter or digit
            body_name:,
            # Body param: with true the fork carries only HEAD and the default branch's ref,
            # not every ref of the parent
            default_branch_only: nil,
            # Body param
            description: nil,
            # Body param
            read_only: nil,
            request_options: {}
          )
          end

          # Starts a background job that creates the repository and imports the git source
          # the body names into it, and answers at once with the repository view marked
          # "importing" plus a fresh write token. A namespace that does not exist is
          # created. The token plaintext is shown once here and never stored.
          sig do
            params(
              name: String,
              namespace: String,
              branch: String,
              depth: Integer,
              github: String,
              read_only: T::Boolean,
              url: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoImportResponse
            )
          end
          def import(
            # Path param: The name the imported repository is created under: 2 to 63
            # characters of letters, digits, '.', '\_' and '-', starting with a letter or
            # digit.
            name,
            # Path param: The namespace the imported repository is created in.
            namespace:,
            # Body param: the branch to import; the default when absent
            branch: nil,
            # Body param: accepted for compatibility; the full history is imported whatever
            # the value. Truncated (shallow) imports are not supported yet.
            depth: nil,
            # Body param: a GitHub repository as owner/name, imported from
            # https://github.com/owner/name.git. A body names exactly one of url and github.
            github: nil,
            # Body param
            read_only: nil,
            # Body param: the git source to import; the service refuses URLs it does not
            # allow. A body names exactly one of url and github.
            url: nil,
            request_options: {}
          )
          end

          # Answers the raw bytes of the blob that hash names, as application/octet-stream.
          # A hash that names a commit, tree or tag is 404.
          sig do
            params(
              hash_: String,
              namespace: String,
              name: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def retrieve_blob(
            # the 40 lowercase hex hash of the blob
            hash_,
            # the namespace holding the repository
            namespace:,
            # the repository name
            name:,
            request_options: {}
          )
          end

          # Answers the bytes of the file at the path query parameter in the commit the ref
          # resolves to, as application/octet-stream.
          sig do
            params(
              name: String,
              namespace: String,
              path: String,
              ref: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def retrieve_file(
            # Path param: the repository name
            name,
            # Path param: the namespace holding the repository
            namespace:,
            # Query param: the path of the file in the commit's tree
            path:,
            # Query param: the ref to read at: empty or HEAD is the default branch head, a
            # branch name, a tag name, or a 40 hex hash
            ref: nil,
            request_options: {}
          )
          end

          # Answers one commit in the same git-native shape as a log item, plus tree.
          sig do
            params(
              hash_: String,
              namespace: String,
              name: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGetResponse
            )
          end
          def retrieve_get(
            # the 40 lowercase hex hash of the commit
            hash_,
            # the namespace holding the repository
            namespace:,
            # the repository name
            name:,
            request_options: {}
          )
          end

          # Answers the immediate entries of the tree that hash names, sorted by name;
          # entries of subtrees are not included.
          sig do
            params(
              hash_: String,
              namespace: String,
              name: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGet3Response
            )
          end
          def retrieve_get_3(
            # the 40 lowercase hex hash of the tree
            hash_,
            # the namespace holding the repository
            namespace:,
            # the repository name
            name:,
            request_options: {}
          )
          end

          # Walks the first-parent chain from the commit the ref resolves to. An empty ref
          # is HEAD; a ref that does not resolve yields an empty log rather than an error.
          sig do
            params(
              name: String,
              namespace: String,
              limit: Integer,
              offset: Integer,
              ref: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogResponse
            )
          end
          def retrieve_log(
            # Path param: the repository name
            name,
            # Path param: the namespace holding the repository
            namespace:,
            # Query param: how many commits to return, from 1 to 1000
            limit: nil,
            # Query param: how many commits of the chain to skip before the first entry
            offset: nil,
            # Query param: the ref to walk: empty or HEAD is the default branch head, a branch
            # name, a tag name, or a 40 hex hash
            ref: nil,
            request_options: {}
          )
          end

          # Serves the bytes of the file at path in the tree of ref. The Content-Type comes
          # from the path's extension, falling back to sniffing; HTML, SVG and JavaScript
          # are never served as such but as text/plain; charset=utf-8.
          sig do
            params(
              name: String,
              namespace: String,
              ref: String,
              path: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def retrieve_raw(
            # the repository name
            name,
            # the namespace holding the repository
            namespace:,
            # the ref to read at: HEAD, a branch name, a tag name, or a 40 hex hash
            ref:,
            # the path of the file in the commit's tree; it may contain slashes
            path:,
            request_options: {}
          )
          end

          # One item per ref of the repository, sorted by name, with a leading HEAD item
          # describing where HEAD points. HEAD itself is not among the listed refs; it
          # appears only in the leading item.
          sig do
            params(
              name: String,
              namespace: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRefsResponse
            )
          end
          def retrieve_refs(
            # the name of the repository
            name,
            # the namespace of the repository
            namespace:,
            request_options: {}
          )
          end

          # Lists the tokens of one repository, filtered by state. The plaintext of a token
          # is never part of any answer. The matching list is ordered by created_at, newest
          # first, and returned as one page of the page-numbered pagination.
          sig do
            params(
              name: String,
              namespace: String,
              page_number: Integer,
              page_size: Integer,
              state:
                Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse
            )
          end
          def retrieve_tokens(
            # Path param: The name of the repository whose tokens are listed.
            name,
            # Path param: The namespace that holds the repository.
            namespace:,
            # Query param: The 1-based page number to answer; the default is 1. page is also
            # accepted as the plain spelling page.
            page_number: nil,
            # Query param: The page size, an integer from 1 to 100; the default is 30.
            # per_page is also accepted as the plain spelling.
            page_size: nil,
            # Query param: Which tokens to list: active (the default), expired, revoked or
            # all, judged at the time of the request.
            state: nil,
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
