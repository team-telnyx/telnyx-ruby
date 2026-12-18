# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      # @see Telnyx::Resources::AgentRepos::Namespaces#create
      class NamespaceCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute namespace
        #   the name of the namespace to create
        #
        #   @return [String]
        required :namespace, String

        # @!attribute region
        #   empty, "us" or "eu"
        #
        #   @return [String, nil]
        optional :region, String

        # @!attribute storage
        #   Where the namespace's repositories are stored. Always `customer`: repositories
        #   live in a bucket in the organization's own Telnyx Cloud Storage account.
        #
        #   @return [Symbol, Telnyx::Models::AgentRepos::NamespaceCreateParams::Storage, nil]
        optional :storage, enum: -> { Telnyx::AgentRepos::NamespaceCreateParams::Storage }

        # @!method initialize(namespace:, region: nil, storage: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AgentRepos::NamespaceCreateParams} for more details.
        #
        #   @param namespace [String] the name of the namespace to create
        #
        #   @param region [String] empty, "us" or "eu"
        #
        #   @param storage [Symbol, Telnyx::Models::AgentRepos::NamespaceCreateParams::Storage] Where the namespace's repositories are stored. Always `customer`: repositories l
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        # Where the namespace's repositories are stored. Always `customer`: repositories
        # live in a bucket in the organization's own Telnyx Cloud Storage account.
        module Storage
          extend Telnyx::Internal::Type::Enum

          CUSTOMER = :customer

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
