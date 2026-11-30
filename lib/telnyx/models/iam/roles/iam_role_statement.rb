# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        # @see Telnyx::Resources::Iam::Roles::Statements#list
        class IamRoleStatement < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   The statement's ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute actions
          #   Action IDs, wildcards such as `number_order.*`, or `*`.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute created_at
          #   When the statement was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute effect
          #   Whether the statement allows or denies its actions.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Roles::IamRoleStatement::Effect]
          required :effect, enum: -> { Telnyx::Iam::Roles::IamRoleStatement::Effect }

          # @!attribute record_type
          #   Identifies the type of the resource.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Roles::IamRoleStatement::RecordType]
          required :record_type, enum: -> { Telnyx::Iam::Roles::IamRoleStatement::RecordType }

          # @!attribute role_id
          #   The role the statement belongs to.
          #
          #   @return [String]
          required :role_id, String

          # @!attribute updated_at
          #   When the statement was last changed.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, actions:, created_at:, effect:, record_type:, role_id:, updated_at:)
          #   @param id [String] The statement's ID.
          #
          #   @param actions [Array<String>] Action IDs, wildcards such as `number_order.*`, or `*`.
          #
          #   @param created_at [Time] When the statement was created.
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::Roles::IamRoleStatement::Effect] Whether the statement allows or denies its actions.
          #
          #   @param record_type [Symbol, Telnyx::Models::Iam::Roles::IamRoleStatement::RecordType] Identifies the type of the resource.
          #
          #   @param role_id [String] The role the statement belongs to.
          #
          #   @param updated_at [Time] When the statement was last changed.

          # Whether the statement allows or denies its actions.
          #
          # @see Telnyx::Models::Iam::Roles::IamRoleStatement#effect
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Identifies the type of the resource.
          #
          # @see Telnyx::Models::Iam::Roles::IamRoleStatement#record_type
          module RecordType
            extend Telnyx::Internal::Type::Enum

            IAM_ROLE_STATEMENT = :iam_role_statement

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
