# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::APIKeys#list
      class APIKeyListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute filter_status
        #   Keeps the keys with these statuses. One value, or several separated by commas.
        #
        #   @return [Array<Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatus>, nil]
        optional :filter_status,
                 -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Iam::APIKeyListParams::FilterStatus] }

        # @!attribute filter_status_ne
        #   Leaves out the keys with this status.
        #
        #   @return [Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatusNe, nil]
        optional :filter_status_ne, enum: -> { Telnyx::Iam::APIKeyListParams::FilterStatusNe }

        # @!attribute filter_user_id
        #   Keeps the keys of this user.
        #
        #   @return [String, nil]
        optional :filter_user_id, String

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

        # @!method initialize(filter_status: nil, filter_status_ne: nil, filter_user_id: nil, page_number: nil, page_size: nil, request_options: {})
        #   @param filter_status [Array<Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatus>] Keeps the keys with these statuses. One value, or several separated by commas.
        #
        #   @param filter_status_ne [Symbol, Telnyx::Models::Iam::APIKeyListParams::FilterStatusNe] Leaves out the keys with this status.
        #
        #   @param filter_user_id [String] Keeps the keys of this user.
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

        # Leaves out the keys with this status.
        module FilterStatusNe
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
