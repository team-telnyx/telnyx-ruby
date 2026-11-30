# typed: strong

module Telnyx
  module Models
    IamServiceAccount = Iam::IamServiceAccount

    module Iam
      class IamServiceAccount < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamServiceAccount, Telnyx::Internal::AnyHash)
          end

        # The service account's ID.
        sig { returns(String) }
        attr_accessor :id

        # Actions the service account holds directly, from before IAM. They no longer
        # apply once the organization has enabled IAM.
        sig { returns(T::Array[String]) }
        attr_accessor :action_ids

        # When the service account was created.
        sig { returns(Time) }
        attr_accessor :created_at

        # What the service account is for.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # The service account's name, unique among the organization's service accounts.
        sig { returns(String) }
        attr_accessor :name

        # The organization the service account belongs to.
        sig { returns(String) }
        attr_accessor :organization_id

        # Identifies the type of the resource.
        sig do
          returns(Telnyx::Iam::IamServiceAccount::RecordType::TaggedSymbol)
        end
        attr_accessor :record_type

        # Telnyx roles the service account holds directly, from before IAM. These are not
        # IAM roles, and they no longer apply once the organization has enabled IAM.
        sig { returns(T::Array[String]) }
        attr_accessor :role_ids

        # `inactive` once the service account is disabled. Its tokens authenticate only
        # while it is `active`.
        sig { returns(Telnyx::Iam::IamServiceAccount::Status::TaggedSymbol) }
        attr_accessor :status

        # When the service account was last changed.
        sig { returns(Time) }
        attr_accessor :updated_at

        sig do
          params(
            id: String,
            action_ids: T::Array[String],
            created_at: Time,
            description: T.nilable(String),
            name: String,
            organization_id: String,
            record_type: Telnyx::Iam::IamServiceAccount::RecordType::OrSymbol,
            role_ids: T::Array[String],
            status: Telnyx::Iam::IamServiceAccount::Status::OrSymbol,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The service account's ID.
          id:,
          # Actions the service account holds directly, from before IAM. They no longer
          # apply once the organization has enabled IAM.
          action_ids:,
          # When the service account was created.
          created_at:,
          # What the service account is for.
          description:,
          # The service account's name, unique among the organization's service accounts.
          name:,
          # The organization the service account belongs to.
          organization_id:,
          # Identifies the type of the resource.
          record_type:,
          # Telnyx roles the service account holds directly, from before IAM. These are not
          # IAM roles, and they no longer apply once the organization has enabled IAM.
          role_ids:,
          # `inactive` once the service account is disabled. Its tokens authenticate only
          # while it is `active`.
          status:,
          # When the service account was last changed.
          updated_at:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              action_ids: T::Array[String],
              created_at: Time,
              description: T.nilable(String),
              name: String,
              organization_id: String,
              record_type:
                Telnyx::Iam::IamServiceAccount::RecordType::TaggedSymbol,
              role_ids: T::Array[String],
              status: Telnyx::Iam::IamServiceAccount::Status::TaggedSymbol,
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
              T.all(Symbol, Telnyx::Iam::IamServiceAccount::RecordType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SERVICE_ACCOUNT =
            T.let(
              :service_account,
              Telnyx::Iam::IamServiceAccount::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamServiceAccount::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # `inactive` once the service account is disabled. Its tokens authenticate only
        # while it is `active`.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Iam::IamServiceAccount::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(:active, Telnyx::Iam::IamServiceAccount::Status::TaggedSymbol)
          INACTIVE =
            T.let(
              :inactive,
              Telnyx::Iam::IamServiceAccount::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamServiceAccount::Status::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
