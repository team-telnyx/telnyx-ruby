# typed: strong

module Telnyx
  module Models
    class IamDecision < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Telnyx::IamDecision, Telnyx::Internal::AnyHash) }

      # The action decided.
      sig { returns(String) }
      attr_accessor :action

      # The roles with an allow statement for the action.
      sig { returns(T::Array[String]) }
      attr_accessor :allowed_role_ids

      # `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request:
      # the organization has not enabled IAM, or the principal is the organization
      # owner.
      sig { returns(Telnyx::IamDecision::Decision::TaggedSymbol) }
      attr_accessor :decision

      # The roles with a deny statement for the action. A deny wins, so both lists are
      # filled when roles conflict.
      sig { returns(T::Array[String]) }
      attr_accessor :denied_role_ids

      # The reason, in words.
      sig { returns(String) }
      attr_accessor :detail

      # Why, as a code. `action_allowed` when the action is allowed, `action_denied`
      # when a role denies it, and `action_not_granted` when no role allows it.
      # `guardrail_denied` when a statement of the organization's guardrail denies it,
      # and `guardrail_not_allowed` when the guardrail has statements and none allows
      # it. The guardrail applies to the organization owner too. `iam_disabled` when the
      # organization has not enabled IAM, and `organization_owner` when the principal is
      # the organization owner, who holds no roles.
      sig { returns(String) }
      attr_accessor :reason

      # Identifies the type of the resource.
      sig { returns(Telnyx::IamDecision::RecordType::TaggedSymbol) }
      attr_accessor :record_type

      sig do
        params(
          action: String,
          allowed_role_ids: T::Array[String],
          decision: Telnyx::IamDecision::Decision::OrSymbol,
          denied_role_ids: T::Array[String],
          detail: String,
          reason: String,
          record_type: Telnyx::IamDecision::RecordType::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The action decided.
        action:,
        # The roles with an allow statement for the action.
        allowed_role_ids:,
        # `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request:
        # the organization has not enabled IAM, or the principal is the organization
        # owner.
        decision:,
        # The roles with a deny statement for the action. A deny wins, so both lists are
        # filled when roles conflict.
        denied_role_ids:,
        # The reason, in words.
        detail:,
        # Why, as a code. `action_allowed` when the action is allowed, `action_denied`
        # when a role denies it, and `action_not_granted` when no role allows it.
        # `guardrail_denied` when a statement of the organization's guardrail denies it,
        # and `guardrail_not_allowed` when the guardrail has statements and none allows
        # it. The guardrail applies to the organization owner too. `iam_disabled` when the
        # organization has not enabled IAM, and `organization_owner` when the principal is
        # the organization owner, who holds no roles.
        reason:,
        # Identifies the type of the resource.
        record_type:
      )
      end

      sig do
        override.returns(
          {
            action: String,
            allowed_role_ids: T::Array[String],
            decision: Telnyx::IamDecision::Decision::TaggedSymbol,
            denied_role_ids: T::Array[String],
            detail: String,
            reason: String,
            record_type: Telnyx::IamDecision::RecordType::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # `allow` or `deny`, or `not_iam_managed` when IAM does not decide the request:
      # the organization has not enabled IAM, or the principal is the organization
      # owner.
      module Decision
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::IamDecision::Decision) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ALLOW = T.let(:allow, Telnyx::IamDecision::Decision::TaggedSymbol)
        DENY = T.let(:deny, Telnyx::IamDecision::Decision::TaggedSymbol)
        NOT_IAM_MANAGED =
          T.let(:not_iam_managed, Telnyx::IamDecision::Decision::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::IamDecision::Decision::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Identifies the type of the resource.
      module RecordType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::IamDecision::RecordType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        IAM_DECISION =
          T.let(:iam_decision, Telnyx::IamDecision::RecordType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::IamDecision::RecordType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
