# typed: strong

module Telnyx
  module Models
    class PortingOrderRequirement < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::PortingOrderRequirement, Telnyx::Internal::AnyHash)
        end

      # Type of value expected on field_value field
      sig do
        returns(
          T.nilable(Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol)
        )
      end
      attr_reader :field_type

      sig do
        params(
          field_type: Telnyx::PortingOrderRequirement::FieldType::OrSymbol
        ).void
      end
      attr_writer :field_type

      # Satisfying value for this requirement: the associated document's ID for document
      # requirements, the caller-provided text (for example an account number) for
      # textual requirements, or null for action requirements. Null, empty, or
      # whitespace-only while the requirement is missing.
      sig { returns(T.nilable(String)) }
      attr_accessor :field_value

      # True when a required requirement is still in requirement-info-pending status
      # with no usable field value (null, empty, or whitespace-only). Bypassed
      # requirements (required: false) are never missing.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :missing

      sig { params(missing: T::Boolean).void }
      attr_writer :missing

      # Identifies the type of the resource.
      sig { returns(T.nilable(String)) }
      attr_reader :record_type

      sig { params(record_type: String).void }
      attr_writer :record_type

      # Whether the requirement must be satisfied before the porting order can be
      # submitted.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :required

      sig { params(required: T::Boolean).void }
      attr_writer :required

      # Status of the requirement
      sig do
        returns(
          T.nilable(
            Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
          )
        )
      end
      attr_reader :requirement_status

      sig do
        params(
          requirement_status:
            Telnyx::PortingOrderRequirement::RequirementStatus::OrSymbol
        ).void
      end
      attr_writer :requirement_status

      # Identifies the requirement type that meets this requirement
      sig { returns(T.nilable(String)) }
      attr_reader :requirement_type_id

      sig { params(requirement_type_id: String).void }
      attr_writer :requirement_type_id

      sig do
        params(
          field_type: Telnyx::PortingOrderRequirement::FieldType::OrSymbol,
          field_value: T.nilable(String),
          missing: T::Boolean,
          record_type: String,
          required: T::Boolean,
          requirement_status:
            Telnyx::PortingOrderRequirement::RequirementStatus::OrSymbol,
          requirement_type_id: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Type of value expected on field_value field
        field_type: nil,
        # Satisfying value for this requirement: the associated document's ID for document
        # requirements, the caller-provided text (for example an account number) for
        # textual requirements, or null for action requirements. Null, empty, or
        # whitespace-only while the requirement is missing.
        field_value: nil,
        # True when a required requirement is still in requirement-info-pending status
        # with no usable field value (null, empty, or whitespace-only). Bypassed
        # requirements (required: false) are never missing.
        missing: nil,
        # Identifies the type of the resource.
        record_type: nil,
        # Whether the requirement must be satisfied before the porting order can be
        # submitted.
        required: nil,
        # Status of the requirement
        requirement_status: nil,
        # Identifies the requirement type that meets this requirement
        requirement_type_id: nil
      )
      end

      sig do
        override.returns(
          {
            field_type:
              Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol,
            field_value: T.nilable(String),
            missing: T::Boolean,
            record_type: String,
            required: T::Boolean,
            requirement_status:
              Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol,
            requirement_type_id: String
          }
        )
      end
      def to_hash
      end

      # Type of value expected on field_value field
      module FieldType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::PortingOrderRequirement::FieldType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DOCUMENT =
          T.let(
            :document,
            Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol
          )
        TEXTUAL =
          T.let(
            :textual,
            Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol
          )
        ACTION =
          T.let(
            :action,
            Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::PortingOrderRequirement::FieldType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Status of the requirement
      module RequirementStatus
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::PortingOrderRequirement::RequirementStatus)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        REQUIREMENT_INFO_PENDING =
          T.let(
            :"requirement-info-pending",
            Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
          )
        REQUIREMENT_INFO_UNDER_REVIEW =
          T.let(
            :"requirement-info-under-review",
            Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
          )
        REQUIREMENT_INFO_EXCEPTION =
          T.let(
            :"requirement-info-exception",
            Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
          )
        APPROVED =
          T.let(
            :approved,
            Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::PortingOrderRequirement::RequirementStatus::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
