# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class FederatedCredentialCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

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

          # The platform that signs the workloads' tokens.
          sig do
            returns(
              Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::OrSymbol
            )
          end
          attr_accessor :type

          sig do
            params(
              id: String,
              params:
                Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams::OrHash,
              type:
                Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # The GitHub Actions workflow runs a federated credential of type `github` names.
            params:,
            # The platform that signs the workloads' tokens.
            type:,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                id: String,
                params:
                  Telnyx::Iam::ServiceAccounts::IamServiceAccountFederatedCredentialGitHubParams,
                type:
                  Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::OrSymbol,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # The platform that signs the workloads' tokens.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GITHUB =
              T.let(
                :github,
                Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::FederatedCredentialCreateParams::Type::TaggedSymbol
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
