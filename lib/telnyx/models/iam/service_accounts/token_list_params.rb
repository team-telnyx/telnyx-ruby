# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::Tokens#list
        class TokenListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute filter_name_contains
          #   Keeps the tokens whose name contains this text, without regard to case.
          #
          #   @return [String, nil]
          optional :filter_name_contains, String

          # @!attribute filter_status
          #   Keeps the tokens with these statuses. One value, or several separated by commas.
          #
          #   @return [Array<Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenListParams::FilterStatus>, nil]
          optional :filter_status,
                   -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus] }

          # @!attribute filter_tags_overlaps
          #   Keeps the tokens with at least one of these tags. Repeat the parameter for each
          #   tag.
          #
          #   @return [Array<String>, nil]
          optional :filter_tags_overlaps, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute filter_used
          #   `true` keeps the tokens that have authenticated a request, and `false` the
          #   tokens never used.
          #
          #   @return [Boolean, nil]
          optional :filter_used, Telnyx::Internal::Type::Boolean

          # @!attribute page_number
          #   The page to return, counting from 1.
          #
          #   @return [Integer, nil]
          optional :page_number, Integer

          # @!attribute page_size
          #   The number of results per page.
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!method initialize(id:, filter_name_contains: nil, filter_status: nil, filter_tags_overlaps: nil, filter_used: nil, page_number: nil, page_size: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::ServiceAccounts::TokenListParams} for more details.
          #
          #   @param id [String]
          #
          #   @param filter_name_contains [String] Keeps the tokens whose name contains this text, without regard to case.
          #
          #   @param filter_status [Array<Symbol, Telnyx::Models::Iam::ServiceAccounts::TokenListParams::FilterStatus>] Keeps the tokens with these statuses. One value, or several separated by commas.
          #
          #   @param filter_tags_overlaps [Array<String>] Keeps the tokens with at least one of these tags. Repeat the parameter for each
          #
          #   @param filter_used [Boolean] `true` keeps the tokens that have authenticated a request, and `false` the token
          #
          #   @param page_number [Integer] The page to return, counting from 1.
          #
          #   @param page_size [Integer] The number of results per page.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          module FilterStatus
            extend Telnyx::Internal::Type::Enum

            ACTIVE = :active
            INACTIVE = :inactive
            EXPIRED = :expired

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
