# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials#create
        class FederatedCredentialCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute params
          #   The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          #   @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams]
          required :params, -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams }

          # @!attribute type
          #   The platform that signs the workloads' tokens.
          #
          #   @return [Symbol, Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type]
          required :type, enum: -> { Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type }

          # @!method initialize(id:, params:, type:, request_options: {})
          #   @param id [String]
          #
          #   @param params [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams] The GitHub Actions workflow runs a federated credential of type `github` names.
          #
          #   @param type [Symbol, Telnyx::Models::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type] The platform that signs the workloads' tokens.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # The platform that signs the workloads' tokens.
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
