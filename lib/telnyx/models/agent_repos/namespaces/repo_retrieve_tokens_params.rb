# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_tokens
        class RepoRetrieveTokensParams < Telnyx::Internal::Type::BaseModel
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

          # @!attribute page_number
          #   The 1-based page number to answer; the default is 1. page is also accepted as
          #   the plain spelling page.
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   The page size, an integer from 1 to 100; the default is 30. per_page is also
          #   accepted as the plain spelling.
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!attribute state
          #   Which tokens to list: active (the default), expired, revoked or all, judged at
          #   the time of the request.
          #
          #   @return [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams::State, nil]
          optional :state, enum: -> { Telnyx::AgentRepos::Namespaces::RepoRetrieveTokensParams::State }

          # @!method initialize(namespace:, name:, page_number: nil, page_size: nil, state: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams} for more
          #   details.
          #
          #   @param namespace [String]
          #
          #   @param name [String]
          #
          #   @param page_number [Integer] The 1-based page number to answer; the default is 1. page is also accepted as th
          #
          #   @param page_size [Integer] The page size, an integer from 1 to 100; the default is 30. per_page is also acc
          #
          #   @param state [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensParams::State] Which tokens to list: active (the default), expired, revoked or all, judged at t
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # Which tokens to list: active (the default), expired, revoked or all, judged at
          # the time of the request.
          module State
            extend Telnyx::Internal::Type::Enum

            ACTIVE = :active
            EXPIRED = :expired
            REVOKED = :revoked
            ALL = :all

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
