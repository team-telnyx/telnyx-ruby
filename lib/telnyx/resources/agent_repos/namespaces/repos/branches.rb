# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        class Repos
          # Write commits and manage branches over REST.
          class Branches
            # Some parameter documentations has been truncated, see
            # {Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateParams} for more
            # details.
            #
            # Creates one branch, refs/heads/<name>, pointing at the commit the body's from
            # names: a ref or a 40-hex hash; empty means HEAD, the default branch.
            #
            # @overload create(path_name, namespace:, body_name:, from: nil, request_options: {})
            #
            # @param path_name [String] Path param: the name of the repository
            #
            # @param namespace [String] Path param: the namespace of the repository
            #
            # @param body_name [String] Body param: the new branch's name, without the refs/heads/ prefix; no empty name
            #
            # @param from [String] Body param: a ref or 40-character hex hash the branch starts at; empty or omitte
            #
            # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateResponse]
            #
            # @see Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateParams
            def create(path_name, params)
              parsed, options = Telnyx::AgentRepos::Namespaces::Repos::BranchCreateParams.dump_request(params)
              namespace =
                parsed.delete(:namespace) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                method: :post,
                path: ["agent_repos/namespaces/%1$s/repos/%2$s/branches", namespace, path_name],
                body: parsed,
                model: Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateResponse,
                options: options
              )
            end

            # Removes refs/heads/<branch> from the repository. The default branch cannot be
            # deleted. A branch name may contain slashes.
            #
            # @overload delete(branch, namespace:, name:, request_options: {})
            #
            # @param branch [String] the branch to delete, without the refs/heads/ prefix; may contain slashes
            #
            # @param namespace [String] the namespace of the repository
            #
            # @param name [String] the name of the repository
            #
            # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [nil]
            #
            # @see Telnyx::Models::AgentRepos::Namespaces::Repos::BranchDeleteParams
            def delete(branch, params)
              parsed, options = Telnyx::AgentRepos::Namespaces::Repos::BranchDeleteParams.dump_request(params)
              namespace =
                parsed.delete(:namespace) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              name =
                parsed.delete(:name) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                method: :delete,
                path: ["agent_repos/namespaces/%1$s/repos/%2$s/branches/%3$s", namespace, name, branch],
                model: NilClass,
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
end
