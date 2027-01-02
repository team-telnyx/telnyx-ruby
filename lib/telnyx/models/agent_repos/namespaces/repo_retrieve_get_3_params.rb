# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_get_3
        class RepoRetrieveGet3Params < Telnyx::Internal::Type::BaseModel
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

          # @!attribute hash_
          #
          #   @return [String]
          required :hash_, String

          # @!method initialize(namespace:, name:, hash_:, request_options: {})
          #   @param namespace [String]
          #   @param name [String]
          #   @param hash_ [String]
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
