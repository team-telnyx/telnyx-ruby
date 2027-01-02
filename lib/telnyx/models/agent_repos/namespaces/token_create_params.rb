# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Tokens#create
        class TokenCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute namespace
          #
          #   @return [String]
          required :namespace, String

          # @!attribute repo
          #   The name of the repository the token may act on.
          #
          #   @return [String]
          required :repo, String

          # @!attribute scope
          #   What the token lets a git client do; read or write. The default is write.
          #
          #   @return [Symbol, Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams::Scope, nil]
          optional :scope, enum: -> { Telnyx::AgentRepos::Namespaces::TokenCreateParams::Scope }

          # @!attribute ttl
          #   The lifetime of the token, in seconds; between 60 and one year. The default is
          #   86400, one day.
          #
          #   @return [Integer, nil]
          optional :ttl, Integer

          # @!method initialize(namespace:, repo:, scope: nil, ttl: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param repo [String] The name of the repository the token may act on.
          #
          #   @param scope [Symbol, Telnyx::Models::AgentRepos::Namespaces::TokenCreateParams::Scope] What the token lets a git client do; read or write. The default is write.
          #
          #   @param ttl [Integer] The lifetime of the token, in seconds; between 60 and one year. The default is 8
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # What the token lets a git client do; read or write. The default is write.
          module Scope
            extend Telnyx::Internal::Type::Enum

            READ = :read
            WRITE = :write

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
