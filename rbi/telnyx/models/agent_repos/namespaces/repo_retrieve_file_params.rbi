# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoRetrieveFileParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoRetrieveFileParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # the path of the file in the commit's tree
          sig { returns(String) }
          attr_accessor :path

          # the ref to read at: empty or HEAD is the default branch head, a branch name, a
          # tag name, or a 40 hex hash
          sig { returns(T.nilable(String)) }
          attr_reader :ref

          sig { params(ref: String).void }
          attr_writer :ref

          sig do
            params(
              namespace: String,
              name: String,
              path: String,
              ref: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # the path of the file in the commit's tree
            path:,
            # the ref to read at: empty or HEAD is the default branch head, a branch name, a
            # tag name, or a 40 hex hash
            ref: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                path: String,
                ref: String,
                request_options: Telnyx::RequestOptions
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
