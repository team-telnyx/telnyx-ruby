# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#fork_
        class RepoForkParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute namespace
          #
          #   @return [String]
          required :namespace, String

          # @!attribute path_name
          #
          #   @return [String]
          required :path_name, String

          # @!attribute body_name
          #   name of the fork: 2 to 63 characters of letters, digits, '.', '\_' and '-',
          #   starting with a letter or digit
          #
          #   @return [String]
          required :body_name, String, api_name: :name

          # @!attribute default_branch_only
          #   with true the fork carries only HEAD and the default branch's ref, not every ref
          #   of the parent
          #
          #   @return [Boolean, nil]
          optional :default_branch_only, Telnyx::Internal::Type::Boolean

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute read_only
          #
          #   @return [Boolean, nil]
          optional :read_only, Telnyx::Internal::Type::Boolean

          # @!method initialize(namespace:, path_name:, body_name:, default_branch_only: nil, description: nil, read_only: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoForkParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param path_name [String]
          #
          #   @param body_name [String] name of the fork: 2 to 63 characters of letters, digits, '.', '\_' and '-',
          #   start
          #
          #   @param default_branch_only [Boolean] with true the fork carries only HEAD and the default branch's ref, not every ref
          #
          #   @param description [String]
          #
          #   @param read_only [Boolean]
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
