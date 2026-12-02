# frozen_string_literal: true

module Telnyx
  module Models
    module Iam
      module Roles
        # @see Telnyx::Resources::Iam::Roles::Statements#update
        class StatementUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute role_id
          #
          #   @return [String]
          required :role_id, String

          # @!attribute statement_id
          #
          #   @return [String]
          required :statement_id, String

          # @!attribute actions
          #   Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #   which covers every action ID that starts with `number_order.`, or `*`, which
          #   covers every action. Every entry must match the catalog. Duplicates are removed.
          #
          #   @return [Array<String>]
          required :actions, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute effect
          #   Whether the statement allows or denies its actions.
          #
          #   @return [Symbol, Telnyx::Models::Iam::Roles::StatementUpdateParams::Effect]
          required :effect, enum: -> { Telnyx::Iam::Roles::StatementUpdateParams::Effect }

          # @!attribute conditions
          #   Optional conditions. Leaving them out clears the statement's conditions.
          #
          #   @return [Telnyx::Models::Iam::Roles::IamRoleStatementConditions, nil]
          optional :conditions, -> { Telnyx::Iam::Roles::IamRoleStatementConditions }

          # @!method initialize(role_id:, statement_id:, actions:, effect:, conditions: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Iam::Roles::StatementUpdateParams} for more details.
          #
          #   @param role_id [String]
          #
          #   @param statement_id [String]
          #
          #   @param actions [Array<String>] Exact action IDs from `GET /v2/iam/actions`, wildcards such as `number_order.*`,
          #
          #   @param effect [Symbol, Telnyx::Models::Iam::Roles::StatementUpdateParams::Effect] Whether the statement allows or denies its actions.
          #
          #   @param conditions [Telnyx::Models::Iam::Roles::IamRoleStatementConditions] Optional conditions. Leaving them out clears the statement's conditions.
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # Whether the statement allows or denies its actions.
          module Effect
            extend Telnyx::Internal::Type::Enum

            ALLOW = :allow
            DENY = :deny

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
