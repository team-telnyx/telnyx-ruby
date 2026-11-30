# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::Roles#list
      class IamRole < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The role's ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   When the role was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute description
        #   What the role is for.
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute name
        #   The role's name, unique in the organization without regard to case.
        #
        #   @return [String]
        required :name, String

        # @!attribute organization_id
        #   The organization the role belongs to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamRole::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamRole::RecordType }

        # @!attribute updated_at
        #   When the role was last changed.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!method initialize(id:, created_at:, description:, name:, organization_id:, record_type:, updated_at:)
        #   @param id [String] The role's ID.
        #
        #   @param created_at [Time] When the role was created.
        #
        #   @param description [String, nil] What the role is for.
        #
        #   @param name [String] The role's name, unique in the organization without regard to case.
        #
        #   @param organization_id [String] The organization the role belongs to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamRole::RecordType] Identifies the type of the resource.
        #
        #   @param updated_at [Time] When the role was last changed.

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamRole#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          IAM_ROLE = :iam_role

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamRole = Iam::IamRole
  end
end
