# frozen_string_literal: true

module Telnyx
  module Models
    class IamDecision < Telnyx::Internal::Type::BaseModel
      # @!attribute action
      #   The action decided.
      #
      #   @return [String]
      required :action, String

      # @!attribute allowed_role_ids
      #   The roles with an allow statement for the action.
      #
      #   @return [Array<String>]
      required :allowed_role_ids, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute decision
      #   `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request:
      #   the organization has not enabled IAM, or the principal is the organization
      #   owner.
      #
      #   @return [Symbol, Telnyx::Models::IamDecision::Decision]
      required :decision, enum: -> { Telnyx::IamDecision::Decision }

      # @!attribute denied_role_ids
      #   The roles with a deny statement for the action. A deny wins, so both lists are
      #   filled when roles conflict.
      #
      #   @return [Array<String>]
      required :denied_role_ids, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute detail
      #   The reason, in words.
      #
      #   @return [String]
      required :detail, String

      # @!attribute reason
      #   Why, as a code. `action_allowed` when the action is allowed, `action_denied`
      #   when a role denies it, and `action_not_granted` when no role allows it.
      #   `guardrail_denied` when a statement of the organization's guardrail denies it,
      #   and `guardrail_not_allowed` when the guardrail has statements and none allows
      #   it. The guardrail applies to the organization owner too. `iam_disabled` when the
      #   organization has not enabled IAM, and `organization_owner` when the principal is
      #   the organization owner, who holds no roles.
      #
      #   @return [String]
      required :reason, String

      # @!attribute record_type
      #   Identifies the type of the resource.
      #
      #   @return [Symbol, Telnyx::Models::IamDecision::RecordType]
      required :record_type, enum: -> { Telnyx::IamDecision::RecordType }

      # @!method initialize(action:, allowed_role_ids:, decision:, denied_role_ids:, detail:, reason:, record_type:)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::IamDecision} for more details.
      #
      #   @param action [String] The action decided.
      #
      #   @param allowed_role_ids [Array<String>] The roles with an allow statement for the action.
      #
      #   @param decision [Symbol, Telnyx::Models::IamDecision::Decision] `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request: th
      #
      #   @param denied_role_ids [Array<String>] The roles with a deny statement for the action. A deny wins, so both lists are f
      #
      #   @param detail [String] The reason, in words.
      #
      #   @param reason [String] Why, as a code. `action_allowed` when the action is allowed, `action_denied` whe
      #
      #   @param record_type [Symbol, Telnyx::Models::IamDecision::RecordType] Identifies the type of the resource.

      # `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request:
      # the organization has not enabled IAM, or the principal is the organization
      # owner.
      #
      # @see Telnyx::Models::IamDecision#decision
      module Decision
        extend Telnyx::Internal::Type::Enum

        ALLOW = :allow
        DENY = :deny
        NOT_IAM_MANAGED = :not_iam_managed

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Identifies the type of the resource.
      #
      # @see Telnyx::Models::IamDecision#record_type
      module RecordType
        extend Telnyx::Internal::Type::Enum

        IAM_DECISION = :iam_decision

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
