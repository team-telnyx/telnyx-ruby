# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class IamServiceAccountFederatedCredential < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential,
                Telnyx::Internal::AnyHash
              )
            end

          # The federated credential's ID.
          sig { returns(String) }
          attr_accessor :id

          # When the federated credential was added.
          sig { returns(Time) }
          attr_accessor :created_at

          # The GitHub Actions workflow runs a federated credential of type `github` names.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams
            )
          end
          attr_reader :params

          sig do
            params(
              params:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams::OrHash
            ).void
          end
          attr_writer :params

          # Identifies the type of the resource.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType::TaggedSymbol
            )
          end
          attr_accessor :record_type

          # The ID of the service account the workloads act as.
          sig { returns(String) }
          attr_accessor :service_account_id

          # The platform that signs the workloads' tokens.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # When the federated credential last changed.
          sig { returns(Time) }
          attr_accessor :updated_at

          sig do
            params(
              id: String,
              created_at: Time,
              params:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams::OrHash,
              record_type:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType::OrSymbol,
              service_account_id: String,
              type:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type::OrSymbol,
              updated_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The federated credential's ID.
            id:,
            # When the federated credential was added.
            created_at:,
            # The GitHub Actions workflow runs a federated credential of type `github` names.
            params:,
            # Identifies the type of the resource.
            record_type:,
            # The ID of the service account the workloads act as.
            service_account_id:,
            # The platform that signs the workloads' tokens.
            type:,
            # When the federated credential last changed.
            updated_at:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                params:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams,
                record_type:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType::TaggedSymbol,
                service_account_id: String,
                type:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type::TaggedSymbol,
                updated_at: Time
              }
            )
          end
          def to_hash
          end

          # Identifies the type of the resource.
          module RecordType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SERVICE_ACCOUNT_FEDERATED_CREDENTIAL =
              T.let(
                :service_account_federated_credential,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::RecordType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The platform that signs the workloads' tokens.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GITHUB =
              T.let(
                :github,
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredential::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
