# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      # Groups of repositories in an organization.
      class Namespaces
        # @return [Telnyx::Resources::AgentRepos::Namespaces::Repos]
        attr_reader :repos

        # Per-repository Git credentials.
        # @return [Telnyx::Resources::AgentRepos::Namespaces::Tokens]
        attr_reader :tokens

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AgentRepos::NamespaceCreateParams} for more details.
        #
        # Creates a namespace, a named group of repositories, in the organization. Names
        # are 2 to 63 characters of letters, digits, `.`, `_` and `-`, start with a letter
        # or digit, and are unique within the organization. Creating a repository in a
        # namespace that does not exist also creates it.
        #
        # @overload create(namespace:, region: nil, storage: nil, request_options: {})
        #
        # @param namespace [String] the name of the namespace to create
        #
        # @param region [String] empty, "us" or "eu"
        #
        # @param storage [Symbol, Telnyx::Models::AgentRepos::NamespaceCreateParams::Storage] Where the namespace's repositories are stored. Always `customer`: repositories l
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::NamespaceCreateResponse]
        #
        # @see Telnyx::Models::AgentRepos::NamespaceCreateParams
        def create(params)
          parsed, options = Telnyx::AgentRepos::NamespaceCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "agent_repos/namespaces",
            body: parsed,
            model: Telnyx::Models::AgentRepos::NamespaceCreateResponse,
            options: options
          )
        end

        # Returns one namespace of the organization.
        #
        # @overload retrieve(namespace, request_options: {})
        #
        # @param namespace [String] the name of the namespace
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::NamespaceRetrieveResponse]
        #
        # @see Telnyx::Models::AgentRepos::NamespaceRetrieveParams
        def retrieve(namespace, params = {})
          @client.request(
            method: :get,
            path: ["agent_repos/namespaces/%1$s", namespace],
            model: Telnyx::Models::AgentRepos::NamespaceRetrieveResponse,
            options: params[:request_options]
          )
        end

        # Lists the namespaces of the organization in ascending name order, one page at a
        # time. Pass `meta.next_cursor` as `cursor` for the next page; an empty
        # `next_cursor` marks the last page.
        #
        # @overload list(cursor: nil, limit: nil, request_options: {})
        #
        # @param cursor [String] the next_cursor of a previous page; absent for the first page
        #
        # @param limit [Integer] page size, an integer from 1 to 200; the default is 50
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentRepos::NamespaceListResponse]
        #
        # @see Telnyx::Models::AgentRepos::NamespaceListParams
        def list(params = {})
          parsed, options = Telnyx::AgentRepos::NamespaceListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "agent_repos/namespaces",
            query: query,
            model: Telnyx::Models::AgentRepos::NamespaceListResponse,
            options: options
          )
        end

        # Deletes a namespace that holds no repositories. A namespace that still contains
        # repositories answers `409`.
        #
        # @overload delete(namespace, request_options: {})
        #
        # @param namespace [String] the name of the namespace
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::AgentRepos::NamespaceDeleteParams
        def delete(namespace, params = {})
          @client.request(
            method: :delete,
            path: ["agent_repos/namespaces/%1$s", namespace],
            model: NilClass,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @repos = Telnyx::Resources::AgentRepos::Namespaces::Repos.new(client: client)
          @tokens = Telnyx::Resources::AgentRepos::Namespaces::Tokens.new(client: client)
        end
      end
    end
  end
end
