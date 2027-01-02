# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Grants#list
      class GrantListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute filter_principal_id
        #   Keeps the grants to this user or service account.
        #
        #   @return [String, nil]
        optional :filter_principal_id, String

        # @!attribute filter_principal_type
        #   Keep grants for this principal type: `user`, `service_account`, or `group`.
        #
        #   @return [Symbol, Telnyx::Models::Iam::GrantListParams::FilterPrincipalType, nil]
        optional :filter_principal_type, enum: -> { Telnyx::Iam::GrantListParams::FilterPrincipalType }

        # @!attribute filter_role_id
        #   Keeps the grants of this role.
        #
        #   @return [String, nil]
        optional :filter_role_id, String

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

        # @!method initialize(filter_principal_id: nil, filter_principal_type: nil, filter_role_id: nil, page_number: nil, page_size: nil, request_options: {})
        #   @param filter_principal_id [String] Keeps the grants to this user or service account.
        #
        #   @param filter_principal_type [Symbol, Telnyx::Models::Iam::GrantListParams::FilterPrincipalType] Keep grants for this principal type: `user`, `service_account`, or `group`.
        #
        #   @param filter_role_id [String] Keeps the grants of this role.
        #
        #   @param page_number [Integer] The page to return, counting from 1.
        #
        #   @param page_size [Integer] The number of results per page.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        # Keep grants for this principal type: `user`, `service_account`, or `group`.
        module FilterPrincipalType
          extend Telnyx::Internal::Type::Enum

          USER = :user
          SERVICE_ACCOUNT = :service_account
          GROUP = :group

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
