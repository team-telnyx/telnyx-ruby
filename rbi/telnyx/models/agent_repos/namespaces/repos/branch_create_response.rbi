# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        module Repos
          class BranchCreateResponse < Telnyx::Models::Envelope
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AgentRepos::Namespaces::Repos::BranchCreateResponse,
                  Telnyx::Internal::AnyHash
                )
              end

            sig { returns(T.attached_class) }
            def self.new
            end

            sig { override.returns({}) }
            def to_hash
            end
          end
        end
      end
    end
  end
end
