# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoRetrieveLogParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoRetrieveLogParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # how many commits to return, from 1 to 1000
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # how many commits of the chain to skip before the first entry
          sig { returns(T.nilable(Integer)) }
          attr_reader :offset

          sig { params(offset: Integer).void }
          attr_writer :offset

          # the ref to walk: empty or HEAD is the default branch head, a branch name, a tag
          # name, or a 40 hex hash
          sig { returns(T.nilable(String)) }
          attr_reader :ref

          sig { params(ref: String).void }
          attr_writer :ref

          sig do
            params(
              namespace: String,
              name: String,
              limit: Integer,
              offset: Integer,
              ref: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # how many commits to return, from 1 to 1000
            limit: nil,
            # how many commits of the chain to skip before the first entry
            offset: nil,
            # the ref to walk: empty or HEAD is the default branch head, a branch name, a tag
            # name, or a 40 hex hash
            ref: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                limit: Integer,
                offset: Integer,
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
