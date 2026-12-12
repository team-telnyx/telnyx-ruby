# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials#list
        class IamServiceAccountFederatedCredential < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   The federated credential's ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #   When the federated credential was added.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute params
          #   The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          #   @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams]
          required :params, -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams }

          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [Symbol, Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType]
          required :record_type,
                   enum: -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType }

          # @!attribute service_account_id
          #   The ID of the service account the workloads act as.
          #
          #   @return [String]
          required :service_account_id, String

          # @!attribute type
          #   The platform that signs the workloads' tokens.
          #
          #   @return [Symbol, Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type]
          required :type, enum: -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type }

          # @!attribute updated_at
          #   When the federated credential last changed.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, created_at:, params:, record_type:, service_account_id:, type:, updated_at:)
          #   @param id [String] The federated credential's ID.
          #
          #   @param created_at [Time] When the federated credential was added.
          #
          #   @param params [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams] The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          #   @param record_type [Symbol, Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType] Identifies the type of the resource.
          #
          #   @param service_account_id [String] The ID of the service account the workloads act as.
          #
          #   @param type [Symbol, Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type] The platform that signs the workloads' tokens.
          #
          #   @param updated_at [Time] When the federated credential last changed.

          # Identifies the type of the resource.
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential#record_type
          module RecordType
            extend Telnyx::Internal::Type::Enum

            SERVICE_ACCOUNT_FEDERATED_CREDENTIAL = :service_account_federated_credential

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The platform that signs the workloads' tokens.
          #
          # @see Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential#type
          module Type
            extend Telnyx::Internal::Type::Enum

            GITHUB = :github

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
