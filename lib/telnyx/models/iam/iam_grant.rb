# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Grants#list
      class IamGrant < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The grant's ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   When the grant was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute organization_id
        #   The organization the grant belongs to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute principal_id
        #   The ID of the user, service account, or Mission Control organization group (UUID
        #   from `GET /v2/organizations/groups`), in lower case as the API returns it.
        #
        #   @return [String]
        required :principal_id, String

        # @!attribute principal_type
        #   Whether the principal is a user, a service account, or a group.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamGrant::PrincipalType]
        required :principal_type, enum: -> { Telnyx::Iam::IamGrant::PrincipalType }

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamGrant::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamGrant::RecordType }

        # @!attribute role_id
        #   The granted role.
        #
        #   @return [String]
        required :role_id, String

        # @!attribute updated_at
        #   When the grant was last changed.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!method initialize(id:, created_at:, organization_id:, principal_id:, principal_type:, record_type:, role_id:, updated_at:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamGrant} for more details.
        #
        #   @param id [String] The grant's ID.
        #
        #   @param created_at [Time] When the grant was created.
        #
        #   @param organization_id [String] The organization the grant belongs to.
        #
        #   @param principal_id [String] The ID of the user, service account, or Mission Control organization group (UUID
        #
        #   @param principal_type [Symbol, Telnyx::Models::Iam::IamGrant::PrincipalType] Whether the principal is a user, a service account, or a group.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamGrant::RecordType] Identifies the type of the resource.
        #
        #   @param role_id [String] The granted role.
        #
        #   @param updated_at [Time] When the grant was last changed.

        # Whether the principal is a user, a service account, or a group.
        #
        # @see Telnyx::Models::Iam::IamGrant#principal_type
        module PrincipalType
          extend Telnyx::Internal::Type::Enum

          USER = :user
          SERVICE_ACCOUNT = :service_account
          GROUP = :group

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamGrant#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          IAM_GRANT = :iam_grant

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamGrant = Iam::IamGrant
  end
end
