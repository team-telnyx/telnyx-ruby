# frozen_string_literal: true

module Telnyx
  module Models
    class PortingOrderRequirement < Telnyx::Internal::Type::BaseModel
      # @!attribute field_type
      #   Type of value expected on field_value field
      #
      #   @return [Symbol, Telnyx::Models::PortingOrderRequirement::FieldType, nil]
      optional :field_type, enum: -> { Telnyx::PortingOrderRequirement::FieldType }

      # @!attribute field_value
      #   Satisfying value for this requirement: the associated document's ID for document
      #   requirements, the caller-provided text (for example an account number) for
      #   textual requirements, or null for action requirements. Null, empty, or
      #   whitespace-only while the requirement is missing.
      #
      #   @return [String, nil]
      optional :field_value, String, nil?: true

      # @!attribute missing
      #   True when a required requirement is still in requirement-info-pending status
      #   with no usable field value (null, empty, or whitespace-only). Bypassed
      #   requirements (required: false) are never missing.
      #
      #   @return [Boolean, nil]
      optional :missing, Telnyx::Internal::Type::Boolean

      # @!attribute record_type
      #   Identifies the type of the resource.
      #
      #   @return [String, nil]
      optional :record_type, String

      # @!attribute required
      #   Whether the requirement must be satisfied before the porting order can be
      #   submitted.
      #
      #   @return [Boolean, nil]
      optional :required, Telnyx::Internal::Type::Boolean

      # @!attribute requirement_status
      #   Status of the requirement
      #
      #   @return [Symbol, Telnyx::Models::PortingOrderRequirement::RequirementStatus, nil]
      optional :requirement_status, enum: -> { Telnyx::PortingOrderRequirement::RequirementStatus }

      # @!attribute requirement_type_id
      #   Identifies the requirement type that meets this requirement
      #
      #   @return [String, nil]
      optional :requirement_type_id, String

      # @!method initialize(field_type: nil, field_value: nil, missing: nil, record_type: nil, required: nil, requirement_status: nil, requirement_type_id: nil)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::PortingOrderRequirement} for more details.
      #
      #   @param field_type [Symbol, Telnyx::Models::PortingOrderRequirement::FieldType] Type of value expected on field_value field
      #
      #   @param field_value [String, nil] Satisfying value for this requirement: the associated document's ID for document
      #
      #   @param missing [Boolean] True when a required requirement is still in requirement-info-pending status wit
      #
      #   @param record_type [String] Identifies the type of the resource.
      #
      #   @param required [Boolean] Whether the requirement must be satisfied before the porting order can be submit
      #
      #   @param requirement_status [Symbol, Telnyx::Models::PortingOrderRequirement::RequirementStatus] Status of the requirement
      #
      #   @param requirement_type_id [String] Identifies the requirement type that meets this requirement

      # Type of value expected on field_value field
      #
      # @see Telnyx::Models::PortingOrderRequirement#field_type
      module FieldType
        extend Telnyx::Internal::Type::Enum

        DOCUMENT = :document
        TEXTUAL = :textual
        ACTION = :action

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Status of the requirement
      #
      # @see Telnyx::Models::PortingOrderRequirement#requirement_status
      module RequirementStatus
        extend Telnyx::Internal::Type::Enum

        REQUIREMENT_INFO_PENDING = :"requirement-info-pending"
        REQUIREMENT_INFO_UNDER_REVIEW = :"requirement-info-under-review"
        REQUIREMENT_INFO_EXCEPTION = :"requirement-info-exception"
        APPROVED = :approved

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
