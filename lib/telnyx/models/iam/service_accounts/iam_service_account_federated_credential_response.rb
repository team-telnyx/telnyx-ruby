# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        # @see Telnyx::Resources::Iam::ServiceAccounts::FederatedCredentials#create
        class IamServiceAccountFederatedCredentialResponse < Telnyx::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential]
          required :data, -> { Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential }

          # @!method initialize(data:)
          #   @param data [Telnyx::Models::Iam::ServiceAccounts::IamServiceAccountFederatedCredential]
        end
      end
    end
  end
end
