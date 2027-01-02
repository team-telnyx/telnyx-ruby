# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoRetrieveRawParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoRetrieveRawParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          sig { returns(String) }
          attr_accessor :ref

          sig { returns(String) }
          attr_accessor :path

          sig do
            params(
              namespace: String,
              name: String,
              ref: String,
              path: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(namespace:, name:, ref:, path:, request_options: {})
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                ref: String,
                path: String,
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
