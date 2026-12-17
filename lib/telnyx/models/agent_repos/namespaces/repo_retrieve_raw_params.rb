# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_raw
        class RepoRetrieveRawParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute ref
          #
          #   @return [String]
          required :ref, String

          # @!attribute path
          #
          #   @return [String]
          required :path, String

          # @!method initialize(namespace:, name:, ref:, path:, request_options: {})
          #   @param namespace [String]
          #   @param name [String]
          #   @param ref [String]
          #   @param path [String]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
