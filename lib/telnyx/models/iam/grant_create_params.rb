# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Grants#create
      class GrantCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute principal_id
        #   The ID of a user of the organization other than the owner, as the Organization
        #   Users API returns it, or the ID of a service account of the organization. Send
        #   it in lower case, as the API returns it.
        #
        #   @return [String]
        required :principal_id, String

        # @!attribute principal_type
        #   Whether the principal is a user or a service account.
        #
        #   @return [Symbol, Telnyx::Models::Iam::GrantCreateParams::PrincipalType]
        required :principal_type, enum: -> { Telnyx::Iam::GrantCreateParams::PrincipalType }

        # @!attribute role_id
        #   The role to grant, one of the organization's roles.
        #
        #   @return [String]
        required :role_id, String

        # @!method initialize(principal_id:, principal_type:, role_id:, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::GrantCreateParams} for more details.
        #
        #   @param principal_id [String] The ID of a user of the organization other than the owner, as the Organization U
        #
        #   @param principal_type [Symbol, Telnyx::Models::Iam::GrantCreateParams::PrincipalType] Whether the principal is a user or a service account.
        #
        #   @param role_id [String] The role to grant, one of the organization's roles.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        # Whether the principal is a user or a service account.
        module PrincipalType
          extend Telnyx::Internal::Type::Enum

          USER = :user
          SERVICE_ACCOUNT = :service_account

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
