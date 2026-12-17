# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#create
        class RepoCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute namespace
          #
          #   @return [String]
          required :namespace, String

          # @!attribute name
          #   2 to 63 characters of letters, digits, '.', '\_' and '-', starting with a letter
          #   or digit
          #
          #   @return [String]
          required :name, String

          # @!attribute default_branch
          #   named without its refs/heads/ prefix
          #
          #   @return [String, nil]
          optional :default_branch, String

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute read_only
          #
          #   @return [Boolean, nil]
          optional :read_only, Telnyx::Internal::Type::Boolean

          # @!method initialize(namespace:, name:, default_branch: nil, description: nil, read_only: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoCreateParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param name [String] 2 to 63 characters of letters, digits, '.', '\_' and '-', starting with a letter
          #
          #   @param default_branch [String] named without its refs/heads/ prefix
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
