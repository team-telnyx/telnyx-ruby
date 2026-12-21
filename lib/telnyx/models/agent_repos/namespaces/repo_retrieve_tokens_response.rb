# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#retrieve_tokens
        class RepoRetrieveTokensResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Array<Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data>]
          required :data,
                   -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data] }

          # @!attribute meta
          #
          #   @return [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta]
          required :meta, -> { Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta }

          # @!method initialize(data:, meta:)
          #   @param data [Array<Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Data>]
          #   @param meta [Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse::Meta]

          class Data < Telnyx::Internal::Type::BaseModel
            # @!attribute id
            #   The identifier of the token, used to revoke it.
            #
            #   @return [String]
            required :id, String

            # @!attribute created_at
            #   The moment the token was minted.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute expires_at
            #   The moment the token expires.
            #
            #   @return [Time]
            required :expires_at, Time

            # @!attribute scope
            #   The scope of the token, read or write.
            #
            #   @return [String]
            required :scope, String

            # @!attribute state
            #   The state of the token at the time of the request: active, expired or revoked.
            #
            #   @return [String]
            required :state, String

            # @!method initialize(id:, created_at:, expires_at:, scope:, state:)
            #   @param id [String] The identifier of the token, used to revoke it.
            #
            #   @param created_at [Time] The moment the token was minted.
            #
            #   @param expires_at [Time] The moment the token expires.
            #
            #   @param scope [String] The scope of the token, read or write.
            #
            #   @param state [String] The state of the token at the time of the request: active, expired or revoked.
          end

          # @see Telnyx::Models::AgentRepos::Namespaces::RepoRetrieveTokensResponse#meta
          class Meta < Telnyx::Internal::Type::BaseModel
            # @!attribute page_number
            #   The 1-based number of this page.
            #
            #   @return [Integer]
            required :page_number, Integer

            # @!attribute page_size
            #   The page size this page was asked for.
            #
            #   @return [Integer]
            required :page_size, Integer

            # @!attribute total_pages
            #   The number of pages the whole matching list fills.
            #
            #   @return [Integer]
            required :total_pages, Integer

            # @!attribute total_results
            #   The number of tokens in the whole matching list.
            #
            #   @return [Integer]
            required :total_results, Integer

            # @!method initialize(page_number:, page_size:, total_pages:, total_results:)
            #   @param page_number [Integer] The 1-based number of this page.
            #
            #   @param page_size [Integer] The page size this page was asked for.
            #
            #   @param total_pages [Integer] The number of pages the whole matching list fills.
            #
            #   @param total_results [Integer] The number of tokens in the whole matching list.
          end
        end
      end
    end
  end
end
