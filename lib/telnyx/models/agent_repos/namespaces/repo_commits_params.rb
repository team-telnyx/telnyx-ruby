# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#commits
        class RepoCommitsParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute namespace
          #
          #   @return [String]
          required :namespace, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute author
          #   the identity the commit names as its author and committer
          #
          #   @return [Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Author]
          required :author, -> { Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Author }

          # @!attribute branch
          #   the branch to commit on; created when it does not exist
          #
          #   @return [String]
          required :branch, String

          # @!attribute changes
          #
          #   @return [Array<Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Change>]
          required :changes,
                   -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AgentRepos::Namespaces::RepoCommitsParams::Change] }

          # @!attribute message
          #   the commit message; required
          #
          #   @return [String]
          required :message, String

          # @!attribute expected_head
          #   when set, the commit is written only when the branch is at this hash; a stale
          #   value is 409
          #
          #   @return [String, nil]
          optional :expected_head, String

          # @!method initialize(namespace:, name:, author:, branch:, changes:, message:, expected_head: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param author [Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Author] the identity the commit names as its author and committer
          #
          #   @param branch [String] the branch to commit on; created when it does not exist
          #
          #   @param changes [Array<Telnyx::Models::AgentRepos::Namespaces::RepoCommitsParams::Change>]
          #
          #   @param message [String] the commit message; required
          #
          #   @param expected_head [String] when set, the commit is written only when the branch is at this hash; a stale va
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          class Author < Telnyx::Internal::Type::BaseModel
            # @!attribute email
            #
            #   @return [String]
            required :email, String

            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!method initialize(email:, name:)
            #   the identity the commit names as its author and committer
            #
            #   @param email [String]
            #   @param name [String]
          end

          class Change < Telnyx::Internal::Type::BaseModel
            # @!attribute path
            #   file path inside the repository
            #
            #   @return [String]
            required :path, String

            # @!attribute content_base64
            #   new file content, standard base64 with padding; ignored when delete is true
            #
            #   @return [String, nil]
            optional :content_base64, String

            # @!attribute delete
            #   true to delete the file
            #
            #   @return [Boolean, nil]
            optional :delete, Telnyx::Internal::Type::Boolean

            # @!attribute executable
            #   true to set the executable bit on the file
            #
            #   @return [Boolean, nil]
            optional :executable, Telnyx::Internal::Type::Boolean

            # @!method initialize(path:, content_base64: nil, delete: nil, executable: nil)
            #   @param path [String] file path inside the repository
            #
            #   @param content_base64 [String] new file content, standard base64 with padding; ignored when delete is true
            #
            #   @param delete [Boolean] true to delete the file
            #
            #   @param executable [Boolean] true to set the executable bit on the file
          end
        end
      end
    end
  end
end
