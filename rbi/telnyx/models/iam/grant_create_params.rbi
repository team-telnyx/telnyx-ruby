# typed: strong

module Telnyx
  module Models
    module Iam
      class GrantCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::GrantCreateParams, Telnyx::Internal::AnyHash)
          end

        # The ID of a user of the organization other than the owner, as the Organization
        # Users API returns it, or the ID of a service account of the organization. Send
        # it in lower case, as the API returns it.
        sig { returns(String) }
        attr_accessor :principal_id

        # Whether the principal is a user or a service account.
        sig { returns(Telnyx::Iam::GrantCreateParams::PrincipalType::OrSymbol) }
        attr_accessor :principal_type

        # The role to grant, one of the organization's roles.
        sig { returns(String) }
        attr_accessor :role_id

        sig do
          params(
            principal_id: String,
            principal_type:
              Telnyx::Iam::GrantCreateParams::PrincipalType::OrSymbol,
            role_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of a user of the organization other than the owner, as the Organization
          # Users API returns it, or the ID of a service account of the organization. Send
          # it in lower case, as the API returns it.
          principal_id:,
          # Whether the principal is a user or a service account.
          principal_type:,
          # The role to grant, one of the organization's roles.
          role_id:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              principal_id: String,
              principal_type:
                Telnyx::Iam::GrantCreateParams::PrincipalType::OrSymbol,
              role_id: String,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        # Whether the principal is a user or a service account.
        module PrincipalType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Iam::GrantCreateParams::PrincipalType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER =
            T.let(
              :user,
              Telnyx::Iam::GrantCreateParams::PrincipalType::TaggedSymbol
            )
          SERVICE_ACCOUNT =
            T.let(
              :service_account,
              Telnyx::Iam::GrantCreateParams::PrincipalType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Iam::GrantCreateParams::PrincipalType::TaggedSymbol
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
