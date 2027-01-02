# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        module Repos
          # @see Telnyx::Resources::AgentRepos::Namespaces::Repos::Branches#delete
          class BranchDeleteParams < Telnyx::Internal::Type::BaseModel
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
            #
            #   @return [String]
            required :branch, String

            # @!method initialize(namespace:, name:, branch:, request_options: {})
            #   @param namespace [String]
            #   @param name [String]
            #   @param branch [String]
            #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
