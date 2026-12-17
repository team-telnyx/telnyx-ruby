# typed: strong

module Telnyx
  module Resources
    class AgentRepos
      class Namespaces
        class Repos
          # Write commits and manage branches over REST.
          class Branches
            # Creates one branch, refs/heads/<name>, pointing at the commit the body's from
            # names: a ref or a 40-hex hash; empty means HEAD, the default branch.
            sig do
              params(
                path_name: String,
                namespace: String,
                body_name: String,
                from: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).returns(
                Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateResponse
              )
            end
            def create(
              # Path param: the name of the repository
              path_name,
              # Path param: the namespace of the repository
              namespace:,
              # Body param: the new branch's name, without the refs/heads/ prefix; no empty
              # name, no "..", no space or ~^:?\*[, no backslash, no leading or trailing slash,
              # no .lock suffix
              body_name:,
              # Body param: a ref or 40-character hex hash the branch starts at; empty or
              # omitted means HEAD
              from: nil,
              request_options: {}
            )
            end

            # Removes refs/heads/<branch> from the repository. The default branch cannot be
            # deleted. A branch name may contain slashes.
            sig do
              params(
                branch: String,
                namespace: String,
                name: String,
                request_options: Telnyx::RequestOptions::OrHash
              ).void
            end
            def delete(
              # the branch to delete, without the refs/heads/ prefix; may contain slashes
              branch,
              # the namespace of the repository
              namespace:,
              # the name of the repository
              name:,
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
end
