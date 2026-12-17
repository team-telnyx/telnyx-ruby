# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          # 2 to 63 characters of letters, digits, '.', '\_' and '-', starting with a letter
          # or digit
          sig { returns(String) }
          attr_accessor :name

          # named without its refs/heads/ prefix
          sig { returns(T.nilable(String)) }
          attr_reader :default_branch

          sig { params(default_branch: String).void }
          attr_writer :default_branch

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
              name: String,
              default_branch: String,
              description: String,
              read_only: T::Boolean,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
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
