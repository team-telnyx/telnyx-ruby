# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_file
        class RepoRetrieveFileParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute path
          #   the path of the file in the commit's tree
          #
          #   @return [String]
          required :path, String

          # @!attribute ref
          #   the ref to read at: empty or HEAD is the default branch head, a branch name, a
          #   tag name, or a 40 hex hash
          #
          #   @return [String, nil]
          optional :ref, String

          # @!method initialize(namespace:, name:, path:, ref: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveFileParams} for more
          #   details.
          #
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param path [String] the path of the file in the commit's tree
          #
          #   @param ref [String] the ref to read at: empty or HEAD is the default branch head, a branch name, a t
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
