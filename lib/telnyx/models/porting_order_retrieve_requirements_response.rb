# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::PortingOrders#retrieve_requirements
    class PortingOrderRetrieveRequirementsResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data>, nil]
      optional :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data] }

      # @!attribute meta
      #
      #   @return [Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Meta, nil]
      optional :meta, -> { Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Meta }

      # @!method initialize(data: nil, meta: nil)
      #   @param data [Array<Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data>]
      #   @param meta [Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Meta]

      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute field_type
        #   Type of value expected on field_value field
        #
        #   @return [Symbol, Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::FieldType, nil]
        optional :field_type,
                 enum: -> { Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::FieldType }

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
        #   @return [Symbol, Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementStatus, nil]
        optional :requirement_status,
                 enum: -> { Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementStatus }

        # @!attribute requirement_type
        #   Identifies the requirement type that meets this requirement
        #
        #   @return [Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementType, nil]
        optional :requirement_type,
                 -> { Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementType }

        # @!method initialize(field_type: nil, field_value: nil, missing: nil, record_type: nil, required: nil, requirement_status: nil, requirement_type: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data} for more
        #   details.
        #
        #   @param field_type [Symbol, Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::FieldType] Type of value expected on field_value field
        #
        #   @param field_value [String, nil] Satisfying value for this requirement: the associated document's ID for document
        #
        #   @param missing [Boolean] True when a required requirement is still in requirement-info-pending status wit
        #
        #   @param record_type [String] Identifies the type of the resource.
        #
        #   @param required [Boolean] Whether the requirement must be satisfied before the porting order can be submit
        #
        #   @param requirement_status [Symbol, Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementStatus] Status of the requirement
        #
        #   @param requirement_type [Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data::RequirementType] Identifies the requirement type that meets this requirement

        # Type of value expected on field_value field
        #
        # @see Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data#field_type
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
        # @see Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data#requirement_status
        module RequirementStatus
          extend Telnyx::Internal::Type::Enum

          REQUIREMENT_INFO_PENDING = :"requirement-info-pending"
          REQUIREMENT_INFO_UNDER_REVIEW = :"requirement-info-under-review"
          REQUIREMENT_INFO_EXCEPTION = :"requirement-info-exception"
          APPROVED = :approved

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Data#requirement_type
        class RequirementType < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   Identifies the requirement type
          #
          #   @return [String, nil]
          optional :id, String

          # @!attribute acceptance_criteria
          #   The acceptance criteria for the requirement type
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :acceptance_criteria, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

          # @!attribute description
          #   A description of the requirement type
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute example
          #   An example of the requirement type
          #
          #   @return [String, nil]
          optional :example, String

          # @!attribute name
          #   The name of the requirement type
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute type
          #   The type of the requirement type
          #
          #   @return [String, nil]
          optional :type, String

          # @!method initialize(id: nil, acceptance_criteria: nil, description: nil, example: nil, name: nil, type: nil)
          #   Identifies the requirement type that meets this requirement
          #
          #   @param id [String] Identifies the requirement type
          #
          #   @param acceptance_criteria [Hash{Symbol=>Object}] The acceptance criteria for the requirement type
          #
          #   @param description [String] A description of the requirement type
          #
          #   @param example [String] An example of the requirement type
          #
          #   @param name [String] The name of the requirement type
          #
          #   @param type [String] The type of the requirement type
        end
      end

      # @see Telnyx::Models::PortingOrderRetrieveRequirementsResponse#meta
      class Meta < Telnyx::Models::PaginationMeta
        # @!attribute missing_requirement_type_ids
        #   Requirement type IDs from the full (unpaginated) requirement list for this
        #   porting order that are currently missing a value: required requirements still in
        #   requirement-info-pending status with no usable field value (null, empty, or
        #   whitespace-only). Bypassed requirements (required: false) are never included.
        #
        #   @return [Array<String>, nil]
        optional :missing_requirement_type_ids, Telnyx::Internal::Type::ArrayOf[String]

        # @!method initialize(missing_requirement_type_ids: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PortingOrderRetrieveRequirementsResponse::Meta} for more
        #   details.
        #
        #   @param missing_requirement_type_ids [Array<String>] Requirement type IDs from the full (unpaginated) requirement list for this porti
      end
    end
  end
end
