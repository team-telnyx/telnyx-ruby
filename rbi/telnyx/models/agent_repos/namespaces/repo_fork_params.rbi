# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoForkParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoForkParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :path_name

          # name of the fork: 2 to 63 characters of letters, digits, '.', '\_' and '-',
          # starting with a letter or digit
          sig { returns(String) }
          attr_accessor :body_name

          # with true the fork carries only HEAD and the default branch's ref, not every ref
          # of the parent
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :default_branch_only

          sig { params(default_branch_only: T::Boolean).void }
          attr_writer :default_branch_only

          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :read_only

          sig { params(read_only: T::Boolean).void }
          attr_writer :read_only

          sig do
            params(
              namespace: String,
              path_name: String,
              body_name: String,
              default_branch_only: T::Boolean,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            path_name:,
            # name of the fork: 2 to 63 characters of letters, digits, '.', '\_' and '-',
            # starting with a letter or digit
            body_name:,
            # with true the fork carries only HEAD and the default branch's ref, not every ref
            # of the parent
            default_branch_only: nil,
            description: nil,
            read_only: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                path_name: String,
                body_name: String,
                default_branch_only: T::Boolean,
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
