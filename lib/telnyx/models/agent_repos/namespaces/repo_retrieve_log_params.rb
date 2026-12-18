# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_log
        class RepoRetrieveLogParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute limit
          #   how many commits to return, from 1 to 1000
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute offset
          #   how many commits of the chain to skip before the first entry
          #
          #   @return [Integer, nil]
          optional :offset, Integer

          # @!attribute ref
          #   the ref to walk: empty or HEAD is the default branch head, a branch name, a tag
          #   name, or a 40 hex hash
          #
          #   @return [String, nil]
          optional :ref, String

          # @!method initialize(namespace:, name:, limit: nil, offset: nil, ref: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveLogParams} for more
          #   details.
          #
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param limit [Integer] how many commits to return, from 1 to 1000
          #
          #   @param offset [Integer] how many commits of the chain to skip before the first entry
          #
          #   @param ref [String] the ref to walk: empty or HEAD is the default branch head, a branch name, a tag
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
