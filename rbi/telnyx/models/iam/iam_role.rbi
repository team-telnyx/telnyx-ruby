# typed: strong

module Telnyx
  module Models
    IamRole = Iam::IamRole

    module Iam
      class IamRole < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::IamRole, Telnyx::Internal::AnyHash)
          end

        # The role's ID.
        sig { returns(String) }
        attr_accessor :id

        # When the role was created.
        sig { returns(Time) }
        attr_accessor :created_at

        # What the role is for.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # The role's name, unique in the organization without regard to case.
        sig { returns(String) }
        attr_accessor :name

        # The organization the role belongs to.
        sig { returns(String) }
        attr_accessor :organization_id

        # Identifies the type of the resource.
        sig { returns(Telnyx::Iam::IamRole::RecordType::TaggedSymbol) }
        attr_accessor :record_type

        # When the role was last changed.
        sig { returns(Time) }
        attr_accessor :updated_at

        sig do
          params(
            id: String,
            created_at: Time,
            description: T.nilable(String),
            name: String,
            organization_id: String,
            record_type: Telnyx::Iam::IamRole::RecordType::OrSymbol,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The role's ID.
          id:,
          # When the role was created.
          created_at:,
          # What the role is for.
          description:,
          # The role's name, unique in the organization without regard to case.
          name:,
          # The organization the role belongs to.
          organization_id:,
          # Identifies the type of the resource.
          record_type:,
          # When the role was last changed.
          updated_at:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              description: T.nilable(String),
              name: String,
              organization_id: String,
              record_type: Telnyx::Iam::IamRole::RecordType::TaggedSymbol,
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
            T.type_alias { T.all(Symbol, Telnyx::Iam::IamRole::RecordType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IAM_ROLE =
            T.let(:iam_role, Telnyx::Iam::IamRole::RecordType::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::Iam::IamRole::RecordType::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
