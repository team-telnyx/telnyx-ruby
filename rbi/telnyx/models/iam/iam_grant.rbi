# typed: strong

module Telnyx
  module Models
    IamGrant = Iam::IamGrant

    module Iam
      class IamGrant < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamGrant, Telnyx::Internal::AnyHash)
          end

        # The grant's ID.
        sig { returns(String) }
        attr_accessor :id

        # When the grant was created.
        sig { returns(Time) }
        attr_accessor :created_at

        # The organization the grant belongs to.
        sig { returns(String) }
        attr_accessor :organization_id

        # The ID of the user, service account, or Mission Control organization group (UUID
        # from `GET /v2/organizations/groups`), in lower case as the API returns it.
        sig { returns(String) }
        attr_accessor :principal_id

        # Whether the principal is a user, a service account, or a group.
        sig { returns(Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol) }
        attr_accessor :principal_type

        # Identifies the type of the resource.
        sig { returns(Telnyx::Iam::IamGrant::RecordType::TaggedSymbol) }
        attr_accessor :record_type

        # The granted role.
        sig { returns(String) }
        attr_accessor :role_id

        # When the grant was last changed.
        sig { returns(Time) }
        attr_accessor :updated_at

        sig do
          params(
            id: String,
            created_at: Time,
            organization_id: String,
            principal_id: String,
            principal_type: Telnyx::Iam::IamGrant::PrincipalType::OrSymbol,
            record_type: Telnyx::Iam::IamGrant::RecordType::OrSymbol,
            role_id: String,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The grant's ID.
          id:,
          # When the grant was created.
          created_at:,
          # The organization the grant belongs to.
          organization_id:,
          # The ID of the user, service account, or Mission Control organization group (UUID
          # from `GET /v2/organizations/groups`), in lower case as the API returns it.
          principal_id:,
          # Whether the principal is a user, a service account, or a group.
          principal_type:,
          # Identifies the type of the resource.
          record_type:,
          # The granted role.
          role_id:,
          # When the grant was last changed.
          updated_at:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              organization_id: String,
              principal_id: String,
              principal_type:
                Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol,
              record_type: Telnyx::Iam::IamGrant::RecordType::TaggedSymbol,
              role_id: String,
              updated_at: Time
            }
          )
        end
        def to_hash
        end

        # Whether the principal is a user, a service account, or a group.
        module PrincipalType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamGrant::PrincipalType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER =
            T.let(:user, Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol)
          SERVICE_ACCOUNT =
            T.let(
              :service_account,
              Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol
            )
          GROUP =
            T.let(:group, Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamGrant::PrincipalType::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamGrant::RecordType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IAM_GRANT =
            T.let(:iam_grant, Telnyx::Iam::IamGrant::RecordType::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamGrant::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
