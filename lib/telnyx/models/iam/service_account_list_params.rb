# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::ServiceAccounts#list
      class ServiceAccountListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute filter_name_contains
        #   Keeps the service accounts whose name contains this text, without regard to
        #   case.
        #
        #   @return [String, nil]
        optional :filter_name_contains, String

        # @!attribute filter_status
        #   Keeps the service accounts with these statuses. One value, or several separated
        #   by commas.
        #
        #   @return [Array<Symbol, Telnyx::Models::Iam::ServiceAccountListParams::FilterStatus>, nil]
        optional :filter_status,
                 -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Iam::ServiceAccountListParams::FilterStatus] }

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

        # @!method initialize(filter_name_contains: nil, filter_status: nil, page_number: nil, page_size: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::ServiceAccountListParams} for more details.
        #
        #   @param filter_name_contains [String] Keeps the service accounts whose name contains this text, without regard to case
        #
        #   @param filter_status [Array<Symbol, Telnyx::Models::Iam::ServiceAccountListParams::FilterStatus>] Keeps the service accounts with these statuses. One value, or several separated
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

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
