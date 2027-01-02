# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoUpdateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # a valid branch name, without its refs/heads/ prefix; does not move HEAD
          sig { returns(T.nilable(String)) }
          attr_reader :default_branch

          sig { params(default_branch: String).void }
          attr_writer :default_branch

          # at most 500 characters; an empty string clears it
          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          # a present false lifts the flag
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :read_only

          sig { params(read_only: T::Boolean).void }
          attr_writer :read_only

          sig do
            params(
              namespace: String,
              name: String,
              default_branch: String,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # a valid branch name, without its refs/heads/ prefix; does not move HEAD
            default_branch: nil,
            # at most 500 characters; an empty string clears it
            description: nil,
            # a present false lifts the flag
            read_only: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                default_branch: String,
                description: String,
                read_only: T::Boolean,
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
