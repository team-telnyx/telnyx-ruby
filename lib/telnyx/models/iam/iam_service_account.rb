# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      # @see Telnyx::Resources::Iam::ServiceAccounts#list
      class IamServiceAccount < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The service account's ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute action_ids
        #   Actions the service account holds directly, from before IAM. They no longer
        #   apply once the organization has enabled IAM.
        #
        #   @return [Array<String>]
        required :action_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute created_at
        #   When the service account was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute description
        #   What the service account is for.
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute name
        #   The service account's name, unique among the organization's service accounts.
        #
        #   @return [String]
        required :name, String

        # @!attribute organization_id
        #   The organization the service account belongs to.
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamServiceAccount::RecordType]
        required :record_type, enum: -> { Telnyx::Iam::IamServiceAccount::RecordType }

        # @!attribute role_ids
        #   Telnyx roles the service account holds directly, from before IAM. These are not
        #   IAM roles, and they no longer apply once the organization has enabled IAM.
        #
        #   @return [Array<String>]
        required :role_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute status
        #   `inactive` once the service account is disabled. Its tokens authenticate only
        #   while it is `active`.
        #
        #   @return [Symbol, Telnyx::Models::Iam::IamServiceAccount::Status]
        required :status, enum: -> { Telnyx::Iam::IamServiceAccount::Status }

        # @!attribute updated_at
        #   When the service account was last changed.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!method initialize(id:, action_ids:, created_at:, description:, name:, organization_id:, record_type:, role_ids:, status:, updated_at:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Iam::IamServiceAccount} for more details.
        #
        #   @param id [String] The service account's ID.
        #
        #   @param action_ids [Array<String>] Actions the service account holds directly, from before IAM. They no longer appl
        #
        #   @param created_at [Time] When the service account was created.
        #
        #   @param description [String, nil] What the service account is for.
        #
        #   @param name [String] The service account's name, unique among the organization's service accounts.
        #
        #   @param organization_id [String] The organization the service account belongs to.
        #
        #   @param record_type [Symbol, Telnyx::Models::Iam::IamServiceAccount::RecordType] Identifies the type of the resource.
        #
        #   @param role_ids [Array<String>] Telnyx roles the service account holds directly, from before IAM. These are not
        #
        #   @param status [Symbol, Telnyx::Models::Iam::IamServiceAccount::Status] `inactive` once the service account is disabled. Its tokens authenticate only wh
        #
        #   @param updated_at [Time] When the service account was last changed.

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::Iam::IamServiceAccount#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          SERVICE_ACCOUNT = :service_account

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # `inactive` once the service account is disabled. Its tokens authenticate only
        # while it is `active`.
        #
        # @see Telnyx::Models::Iam::IamServiceAccount#status
        module Status
          extend Telnyx::Internal::Type::Enum

          ACTIVE = :active
          INACTIVE = :inactive

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    IamServiceAccount = Iam::IamServiceAccount
  end
end
