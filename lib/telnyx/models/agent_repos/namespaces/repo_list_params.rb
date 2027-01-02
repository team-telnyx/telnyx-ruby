# frozen_string_literal: true

module Telnyx
  module Models
    module AgentRepos
      module Namespaces
        # @see Telnyx::Resources::AgentRepos::Namespaces::Repos#list
        class RepoListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute namespace
          #
          #   @return [String]
          required :namespace, String

          # @!attribute cursor
          #   Opaque continuation token from a previous page's meta.next_cursor; the page
          #   starts with the first repository named after the cursor's repository.
          #
          #   @return [String, nil]
          optional :cursor, String

          # @!attribute direction
          #   The order of the sort field: asc or desc.
          #
          #   @return [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Direction, nil]
          optional :direction, enum: -> { Telnyx::AgentRepos::Namespaces::RepoListParams::Direction }

          # @!attribute limit
          #   Page size; must be an integer between 1 and 200.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute search
          #   Keep only the repositories whose name or description contains this text.
          #
          #   @return [String, nil]
          optional :search, String

          # @!attribute sort
          #   The field the page is ordered by. The order within one sort value is by name.
          #
          #   @return [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Sort, nil]
          optional :sort, enum: -> { Telnyx::AgentRepos::Namespaces::RepoListParams::Sort }

          # @!method initialize(namespace:, cursor: nil, direction: nil, limit: nil, search: nil, sort: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AgentRepos::Namespaces::RepoListParams} for more details.
          #
          #   @param namespace [String]
          #
          #   @param cursor [String] Opaque continuation token from a previous page's meta.next_cursor; the page star
          #
          #   @param direction [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Direction] The order of the sort field: asc or desc.
          #
          #   @param limit [Integer] Page size; must be an integer between 1 and 200.
          #
          #   @param search [String] Keep only the repositories whose name or description contains this text.
          #
          #   @param sort [Symbol, Telnyx::Models::AgentRepos::Namespaces::RepoListParams::Sort] The field the page is ordered by. The order within one sort value is by name.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # The order of the sort field: asc or desc.
          module Direction
            extend Telnyx::Internal::Type::Enum

            ASC = :asc
            DESC = :desc

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The field the page is ordered by. The order within one sort value is by name.
          module Sort
            extend Telnyx::Internal::Type::Enum

            CREATED_AT = :created_at
            UPDATED_AT = :updated_at
            LAST_PUSH_AT = :last_push_at
            NAME = :name

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
