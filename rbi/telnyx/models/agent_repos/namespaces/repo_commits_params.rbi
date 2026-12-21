# typed: strong

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        class RepoCommitsParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AgentRepos::Namespaces::RepoCommitsParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :namespace

          sig { returns(String) }
          attr_accessor :name

          # the identity the commit names as its author and committer
          sig do
            returns(Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author)
          end
          attr_reader :author

          sig do
            params(
              author:
                Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author::OrHash
            ).void
          end
          attr_writer :author

          # the branch to commit on; created when it does not exist
          sig { returns(String) }
          attr_accessor :branch

          sig do
            returns(
              T::Array[
                Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change
              ]
            )
          end
          attr_accessor :changes

          # the commit message; required
          sig { returns(String) }
          attr_accessor :message

          # when set, the commit is written only when the branch is at this hash; a stale
          # value is 409
          sig { returns(T.nilable(String)) }
          attr_reader :expected_head

          sig { params(expected_head: String).void }
          attr_writer :expected_head

          sig do
            params(
              namespace: String,
              name: String,
              author:
                Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author::OrHash,
              branch: String,
              changes:
                T::Array[
                  Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change::OrHash
                ],
              message: String,
              expected_head: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            namespace:,
            name:,
            # the identity the commit names as its author and committer
            author:,
            # the branch to commit on; created when it does not exist
            branch:,
            changes:,
            # the commit message; required
            message:,
            # when set, the commit is written only when the branch is at this hash; a stale
            # value is 409
            expected_head: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                namespace: String,
                name: String,
                author:
                  Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author,
                branch: String,
                changes:
                  T::Array[
                    Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change
                  ],
                message: String,
                expected_head: String,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          class Author < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author,
                  Telnyx::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :email

            sig { returns(String) }
            attr_accessor :name

            # the identity the commit names as its author and committer
            sig do
              params(email: String, name: String).returns(T.attached_class)
            end
            def self.new(email:, name:)
            end

            sig { override.returns({ email: String, name: String }) }
            def to_hash
            end
          end

          class Change < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change,
                  Telnyx::Internal::AnyHash
                )
              end

            # file path inside the repository
            sig { returns(String) }
            attr_accessor :path

            # new file content, standard base64 with padding; ignored when delete is true
            sig { returns(T.nilable(String)) }
            attr_reader :content_base64

            sig { params(content_base64: String).void }
            attr_writer :content_base64

            # true to delete the file
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :delete

            sig { params(delete: T::Boolean).void }
            attr_writer :delete

            # true to set the executable bit on the file
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :executable

            sig { params(executable: T::Boolean).void }
            attr_writer :executable

            sig do
              params(
                path: String,
                content_base64: String,
                delete: T::Boolean,
                executable: T::Boolean
              ).returns(T.attached_class)
            end
            def self.new(
              # file path inside the repository
              path:,
              # new file content, standard base64 with padding; ignored when delete is true
              content_base64: nil,
              # true to delete the file
              delete: nil,
              # true to set the executable bit on the file
              executable: nil
            )
            end

            sig do
              override.returns(
                {
                  path: String,
                  content_base64: String,
                  delete: T::Boolean,
                  executable: T::Boolean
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
end
