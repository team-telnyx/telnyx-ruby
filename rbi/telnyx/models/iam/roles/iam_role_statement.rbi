# typed: strong

module Telnyx
  module Models
    module Iam
      module Roles
        class IamRoleStatement < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::Roles::IamRoleStatement,
                Telnyx::Internal::AnyHash
              )
            end

          # The statement's ID.
          sig { returns(String) }
          attr_accessor :id

          # Action IDs, wildcards such as `number_order.*`, or `*`.
          sig { returns(T::Array[String]) }
          attr_accessor :actions

          # The statement's conditions. `ip` is `null` when the statement has no IP
          # condition.
          sig { returns(Telnyx::Iam::Roles::IamRoleStatementConditions) }
          attr_reader :conditions

          sig do
            params(
              conditions: Telnyx::Iam::Roles::IamRoleStatementConditions::OrHash
            ).void
          end
          attr_writer :conditions

          # When the statement was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # Whether the statement allows or denies its actions.
          sig do
            returns(Telnyx::Iam::Roles::IamRoleStatement::Effect::TaggedSymbol)
          end
          attr_accessor :effect

          # Identifies the type of the resource.
          sig do
            returns(
              Telnyx::Iam::Roles::IamRoleStatement::RecordType::TaggedSymbol
            )
          end
          attr_accessor :record_type

          # The role the statement belongs to.
          sig { returns(String) }
          attr_accessor :role_id

          # When the statement was last changed.
          sig { returns(Time) }
          attr_accessor :updated_at

          sig do
            params(
              id: String,
              actions: T::Array[String],
              conditions:
                Telnyx::Iam::Roles::IamRoleStatementConditions::OrHash,
              created_at: Time,
              effect: Telnyx::Iam::Roles::IamRoleStatement::Effect::OrSymbol,
              record_type:
                Telnyx::Iam::Roles::IamRoleStatement::RecordType::OrSymbol,
              role_id: String,
              updated_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The statement's ID.
            id:,
            # Action IDs, wildcards such as `number_order.*`, or `*`.
            actions:,
            # The statement's conditions. `ip` is `null` when the statement has no IP
            # condition.
            conditions:,
            # When the statement was created.
            created_at:,
            # Whether the statement allows or denies its actions.
            effect:,
            # Identifies the type of the resource.
            record_type:,
            # The role the statement belongs to.
            role_id:,
            # When the statement was last changed.
            updated_at:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actions: T::Array[String],
                conditions: Telnyx::Iam::Roles::IamRoleStatementConditions,
                created_at: Time,
                effect:
                  Telnyx::Iam::Roles::IamRoleStatement::Effect::TaggedSymbol,
                record_type:
                  Telnyx::Iam::Roles::IamRoleStatement::RecordType::TaggedSymbol,
                role_id: String,
                updated_at: Time
              }
            )
          end
          def to_hash
          end

          # Whether the statement allows or denies its actions.
          module Effect
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::Iam::Roles::IamRoleStatement::Effect)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Telnyx::Iam::Roles::IamRoleStatement::Effect::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Telnyx::Iam::Roles::IamRoleStatement::Effect::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Roles::IamRoleStatement::Effect::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Identifies the type of the resource.
          module RecordType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::Iam::Roles::IamRoleStatement::RecordType)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IAM_ROLE_STATEMENT =
              T.let(
                :iam_role_statement,
                Telnyx::Iam::Roles::IamRoleStatement::RecordType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::Roles::IamRoleStatement::RecordType::TaggedSymbol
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
