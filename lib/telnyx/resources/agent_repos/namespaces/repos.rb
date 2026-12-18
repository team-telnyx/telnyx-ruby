# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        class Repos
          # Write commits and manage branches over REST.
          # @return [Telnyx::Resources::AgentRepos::Namespaces::Repos::Branches]
          attr_reader :branches

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoCreateParams} for more details.
          #
          # Creates one repository and mints its first write token. The token plaintext is
          # shown once in this answer and never stored.
          #
          # @overload create(namespace, name:, default_branch: nil, description: nil, read_only: nil, request_options: {})
          #
          # @param namespace [String] The namespace that holds the repositories.
          #
          # @param name [String] 2 to 63 characters of letters, digits, '.', '\_' and '-', starting with a letter
          #
          # @param default_branch [String] named without its refs/heads/ prefix
          #
          # @param description [String]
          #
          # @param read_only [Boolean]
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoCreateResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoCreateParams
          def create(namespace, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/repos", namespace],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoCreateResponse,
              options: options
            )
          end

          # One repository's view. The view carries no token.
          #
          # @overload retrieve(name, namespace:, request_options: {})
          #
          # @param name [String] The name of the repository.
          #
          # @param namespace [String] The namespace of the repository.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveParams
          def retrieve(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s", namespace, name],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoUpdateParams} for more details.
          #
          # Changes the fields the body names on a snapshot of the repository and writes the
          # change with one conditional swap of the manifest. A field the body leaves out
          # stays as it is. A repository that changed underneath the snapshot answers 409.
          #
          # @overload update(name, namespace:, default_branch: nil, description: nil, read_only: nil, request_options: {})
          #
          # @param name [String] Path param: The name of the repository.
          #
          # @param namespace [String] Path param: The namespace of the repository.
          #
          # @param default_branch [String] Body param: a valid branch name, without its refs/heads/ prefix; does not move H
          #
          # @param description [String] Body param: at most 500 characters; an empty string clears it
          #
          # @param read_only [Boolean] Body param: a present false lifts the flag
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoUpdateResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoUpdateParams
          def update(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoUpdateParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :patch,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s", namespace, name],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoUpdateResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoListParams} for more details.
          #
          # One page of one namespace's repositories. The order and the matching
          # repositories come from the sort, direction and search query parameters; the page
          # continues from the cursor query parameter.
          #
          # @overload list(namespace, cursor: nil, direction: nil, limit: nil, search: nil, sort: nil, request_options: {})
          #
          # @param namespace [String] The namespace that holds the repositories.
          #
          # @param cursor [String] Opaque continuation token from a previous page's meta.next_cursor; the page star
          #
          # @param direction [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Direction] The order of the sort field: asc or desc.
          #
          # @param limit [Integer] Page size; must be an integer between 1 and 200.
          #
          # @param search [String] Keep only the repositories whose name or description contains this text.
          #
          # @param sort [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Sort] The field the page is ordered by. The order within one sort value is by name.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoListResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoListParams
          def list(namespace, params = {})
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos", namespace],
              query: query,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoListResponse,
              options: options
            )
          end

          # Deletes the repository's manifest. Object files no manifest names are removed
          # later by the sweep.
          #
          # @overload delete(name, namespace:, request_options: {})
          #
          # @param name [String] The name of the repository.
          #
          # @param namespace [String] The namespace of the repository.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoDeleteResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoDeleteParams
          def delete(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoDeleteParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :delete,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s", namespace, name],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoDeleteResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams} for more details.
          #
          # Writes one commit on a branch for callers that have no git client. The branch's
          # current head is the commit's parent; a branch that does not exist yet is
          # created. Like a push, the object files go first and the manifest is swapped
          # second.
          #
          # @overload commits(name, namespace:, author:, branch:, changes:, message:, expected_head: nil, request_options: {})
          #
          # @param name [String] Path param: the name of the repository
          #
          # @param namespace [String] Path param: the namespace of the repository
          #
          # @param author [Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Author] Body param: the identity the commit names as its author and committer
          #
          # @param branch [String] Body param: the branch to commit on; created when it does not exist
          #
          # @param changes [Array<Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Change>] Body param
          #
          # @param message [String] Body param: the commit message; required
          #
          # @param expected_head [String] Body param: when set, the commit is written only when the branch is at this hash
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoCommitsResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams
          def commits(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoCommitsParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/commits", namespace, name],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoCommitsResponse,
              options: options
            )
          end

          # Merges the repository's pack files into one new pack and swaps the manifest. The
          # change is one conditional write of the manifest: when the repository changed
          # during the compaction, nothing was written and the request may be repeated. A
          # repository with zero or one pack is returned unchanged. The request carries no
          # body; any body is ignored.
          #
          # @overload compact(name, namespace:, request_options: {})
          #
          # @param name [String] the name of the repository
          #
          # @param namespace [String] the namespace of the repository
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoCompactResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoCompactParams
          def compact(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoCompactParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/compact", namespace, name],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoCompactResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoForkParams} for more details.
          #
          # The fork's manifest names the same object files as its parent; nothing is copied
          # in the bucket. A write token for the fork is minted; the plaintext is shown once
          # here and never stored.
          #
          # @overload fork_(path_name, namespace:, body_name:, default_branch_only: nil, description: nil, read_only: nil, request_options: {})
          #
          # @param path_name [String] Path param: The name of the repository to fork.
          #
          # @param namespace [String] Path param: The namespace of the parent and of the fork.
          #
          # @param body_name [String] Body param: name of the fork: 2 to 63 characters of letters, digits, '.', '\_'
          # an
          #
          # @param default_branch_only [Boolean] Body param: with true the fork carries only HEAD and the default branch's ref, n
          #
          # @param description [String] Body param
          #
          # @param read_only [Boolean] Body param
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoForkResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoForkParams
          def fork_(path_name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoForkParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/fork", namespace, path_name],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoForkResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoImportParams} for more details.
          #
          # Starts a background job that creates the repository and imports the git source
          # the body names into it, and answers at once with the repository view marked
          # "importing" plus a fresh write token. A namespace that does not exist is
          # created. The token plaintext is shown once here and never stored.
          #
          # @overload import(name, namespace:, branch: nil, depth: nil, github: nil, read_only: nil, url: nil, request_options: {})
          #
          # @param name [String] Path param: The name the imported repository is created under: 2 to 63 character
          #
          # @param namespace [String] Path param: The namespace the imported repository is created in.
          #
          # @param branch [String] Body param: the branch to import; the default when absent
          #
          # @param depth [Integer] Body param: accepted for compatibility; the full history is imported whatever th
          #
          # @param github [String] Body param: a GitHub repository as owner/name, imported from https://github.com/
          #
          # @param read_only [Boolean] Body param
          #
          # @param url [String] Body param: the git source to import; the service refuses URLs it does not allow
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoImportResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoImportParams
          def import(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoImportParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :post,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/import", namespace, name],
              body: parsed,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoImportResponse,
              options: options
            )
          end

          # Answers the raw bytes of the blob that hash names, as application/octet-stream.
          # A hash that names a commit, tree or tag is 404.
          #
          # @overload retrieve_blob(hash_, namespace:, name:, request_options: {})
          #
          # @param hash_ [String] the 40 lowercase hex hash of the blob
          #
          # @param namespace [String] the namespace holding the repository
          #
          # @param name [String] the repository name
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [StringIO]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveBlobParams
          def retrieve_blob(hash_, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveBlobParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            name =
              parsed.delete(:name) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/blob/%3$s", namespace, name, hash_],
              headers: {"accept" => "application/octet-stream"},
              model: StringIO,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveFileParams} for more
          # details.
          #
          # Answers the bytes of the file at the path query parameter in the commit the ref
          # resolves to, as application/octet-stream.
          #
          # @overload retrieve_file(name, namespace:, path:, ref: nil, request_options: {})
          #
          # @param name [String] Path param: the repository name
          #
          # @param namespace [String] Path param: the namespace holding the repository
          #
          # @param path [String] Query param: the path of the file in the commit's tree
          #
          # @param ref [String] Query param: the ref to read at: empty or HEAD is the default branch head, a bra
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [StringIO]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveFileParams
          def retrieve_file(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveFileParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/file", namespace, name],
              query: query,
              headers: {"accept" => "application/octet-stream"},
              model: StringIO,
              options: options
            )
          end

          # Answers one commit in the same git-native shape as a log item, plus tree.
          #
          # @overload retrieve_get(hash_, namespace:, name:, request_options: {})
          #
          # @param hash_ [String] the 40 lowercase hex hash of the commit
          #
          # @param namespace [String] the namespace holding the repository
          #
          # @param name [String] the repository name
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGetResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGetParams
          def retrieve_get(hash_, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveGetParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            name =
              parsed.delete(:name) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/commit/%3$s", namespace, name, hash_],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGetResponse,
              options: options
            )
          end

          # Answers the immediate entries of the tree that hash names, sorted by name;
          # entries of subtrees are not included.
          #
          # @overload retrieve_get_3(hash_, namespace:, name:, request_options: {})
          #
          # @param hash_ [String] the 40 lowercase hex hash of the tree
          #
          # @param namespace [String] the namespace holding the repository
          #
          # @param name [String] the repository name
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGet3Response]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGet3Params
          def retrieve_get_3(hash_, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveGet3Params.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            name =
              parsed.delete(:name) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/tree/%3$s", namespace, name, hash_],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveGet3Response,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogParams} for more
          # details.
          #
          # Walks the first-parent chain from the commit the ref resolves to. An empty ref
          # is HEAD; a ref that does not resolve yields an empty log rather than an error.
          #
          # @overload retrieve_log(name, namespace:, limit: nil, offset: nil, ref: nil, request_options: {})
          #
          # @param name [String] Path param: the repository name
          #
          # @param namespace [String] Path param: the namespace holding the repository
          #
          # @param limit [Integer] Query param: how many commits to return, from 1 to 1000
          #
          # @param offset [Integer] Query param: how many commits of the chain to skip before the first entry
          #
          # @param ref [String] Query param: the ref to walk: empty or HEAD is the default branch head, a branch
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogParams
          def retrieve_log(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveLogParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/log", namespace, name],
              query: query,
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogResponse,
              options: options
            )
          end

          # Serves the bytes of the file at path in the tree of ref. The Content-Type comes
          # from the path's extension, falling back to sniffing; HTML, SVG and JavaScript
          # are never served as such but as text/plain; charset=utf-8.
          #
          # @overload retrieve_raw(name, namespace:, ref:, path:, request_options: {})
          #
          # @param name [String] the repository name
          #
          # @param namespace [String] the namespace holding the repository
          #
          # @param ref [String] the ref to read at: HEAD, a branch name, a tag name, or a 40 hex hash
          #
          # @param path [String] the path of the file in the commit's tree; it may contain slashes
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [StringIO]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRawParams
          def retrieve_raw(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveRawParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            ref =
              parsed.delete(:ref) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            path =
              parsed.delete(:path) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/raw/%3$s/%4$s", namespace, name, ref, path],
              headers: {"accept" => "*/*"},
              model: StringIO,
              options: options
            )
          end

          # One item per ref of the repository, sorted by name, with a leading HEAD item
          # describing where HEAD points. HEAD itself is not among the listed refs; it
          # appears only in the leading item.
          #
          # @overload retrieve_refs(name, namespace:, request_options: {})
          #
          # @param name [String] the name of the repository
          #
          # @param namespace [String] the namespace of the repository
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRefsResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRefsParams
          def retrieve_refs(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveRefsParams.dump_request(params)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/refs", namespace, name],
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveRefsResponse,
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams} for more
          # details.
          #
          # Lists the tokens of one repository, filtered by state. The plaintext of a token
          # is never part of any answer. The matching list is ordered by created_at, newest
          # first, and returned as one page of the page-numbered pagination.
          #
          # @overload retrieve_tokens(name, namespace:, page_number: nil, page_size: nil, state: nil, request_options: {})
          #
          # @param name [String] Path param: The name of the repository whose tokens are listed.
          #
          # @param namespace [String] Path param: The namespace that holds the repository.
          #
          # @param page_number [Integer] Query param: The 1-based page number to answer; the default is 1. page is also a
          #
          # @param page_size [Integer] Query param: The page size, an integer from 1 to 100; the default is 30. per_pag
          #
          # @param state [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams::State] Query param: Which tokens to list: active (the default), expired, revoked or all
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse]
          #
          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams
          def retrieve_tokens(name, params)
            parsed, options = Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            namespace =
              parsed.delete(:namespace) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              method: :get,
              path: ["agent_repos/namespaces/%1$s/repos/%2$s/tokens", namespace, name],
              query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
              model: Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse,
              options: options
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
            @branches = Telnyx::Resources::AgentRepos::Namespaces::Repos::Branches.new(client: client)
          end
        end
      end
    end
  end
end
