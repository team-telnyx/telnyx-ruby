# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#update
        class RepoUpdateParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute default_branch
          #   a valid branch name, without its refs/heads/ prefix; does not move HEAD
          #
          #   @return [String, nil]
          optional :default_branch, String

          # @!attribute description
          #   at most 500 characters; an empty string clears it
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute read_only
          #   a present false lifts the flag
          #
          #   @return [Boolean, nil]
          optional :read_only, Telnyx::Internal::Type::Boolean

          # @!method initialize(namespace:, name:, default_branch: nil, description: nil, read_only: nil, request_options: {})
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param default_branch [String] a valid branch name, without its refs/heads/ prefix; does not move HEAD
          #
          #   @param description [String] at most 500 characters; an empty string clears it
          #
          #   @param read_only [Boolean] a present false lifts the flag
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
