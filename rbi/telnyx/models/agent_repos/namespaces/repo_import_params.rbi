# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoImportParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoImportParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # the branch to import; the default when absent
          sig { returns(T.nilable(String)) }
          attr_reader :branch

          sig { params(branch: String).void }
          attr_writer :branch

          # accepted for compatibility; the full history is imported whatever the value.
          # Truncated (shallow) imports are not supported yet.
          sig { returns(T.nilable(Integer)) }
          attr_reader :depth

          sig { params(depth: Integer).void }
          attr_writer :depth

          # a GitHub repository as owner/name, imported from
          # https://github.com/owner/name.git. A body names exactly one of url and github.
          sig { returns(T.nilable(String)) }
          attr_reader :github

          sig { params(github: String).void }
          attr_writer :github

          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :read_only

          sig { params(read_only: T::Boolean).void }
          attr_writer :read_only

          # the git source to import; the service refuses URLs it does not allow. A body
          # names exactly one of url and github.
          sig { returns(T.nilable(String)) }
          attr_reader :url

          sig { params(url: String).void }
          attr_writer :url

          sig do
            params(
              namespace: String,
              name: String,
              branch: String,
              depth: Integer,
              github: String,
              read_only: T::Boolean,
              url: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # the branch to import; the default when absent
            branch: nil,
            # accepted for compatibility; the full history is imported whatever the value.
            # Truncated (shallow) imports are not supported yet.
            depth: nil,
            # a GitHub repository as owner/name, imported from
            # https://github.com/owner/name.git. A body names exactly one of url and github.
            github: nil,
            read_only: nil,
            # the git source to import; the service refuses URLs it does not allow. A body
            # names exactly one of url and github.
            url: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                branch: String,
                depth: Integer,
                github: String,
                read_only: T::Boolean,
                url: String,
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
