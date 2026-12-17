# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#import
        class RepoImportParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute branch
          #   the branch to import; the default when absent
          #
          #   @return [String, nil]
          optional :branch, String

          # @!attribute depth
          #   accepted for compatibility; the full history is imported whatever the value.
          #   Truncated (shallow) imports are not supported yet.
          #
          #   @return [Integer, nil]
          optional :depth, Integer

          # @!attribute github
          #   a GitHub repository as owner/name, imported from
          #   https://github.com/owner/name.git. A body names exactly one of url and github.
          #
          #   @return [String, nil]
          optional :github, String

          # @!attribute read_only
          #
          #   @return [Boolean, nil]
          optional :read_only, Telnyx::Internal::Type::Boolean

          # @!attribute url
          #   the git source to import; the service refuses URLs it does not allow. A body
          #   names exactly one of url and github.
          #
          #   @return [String, nil]
          optional :url, String

          # @!method initialize(namespace:, name:, branch: nil, depth: nil, github: nil, read_only: nil, url: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoImportParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param branch [String] the branch to import; the default when absent
          #
          #   @param depth [Integer] accepted for compatibility; the full history is imported whatever the value. Tru
          #
          #   @param github [String] a GitHub repository as owner/name, imported from https://github.com/owner/name.g
          #
          #   @param read_only [Boolean]
          #
          #   @param url [String] the git source to import; the service refuses URLs it does not allow. A body nam
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
