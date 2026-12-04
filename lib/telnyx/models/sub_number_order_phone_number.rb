# frozen_string_literal: true

module Telnyx
  module Models
    class SubNumberOrderPhoneNumber < Telnyx::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute bundle_id
      #
      #   @return [String, nil]
      optional :bundle_id, String, nil?: true

      # @!attribute country_code
      #
      #   @return [String, nil]
      optional :country_code, String

      # @!attribute phone_number
      #
      #   @return [String, nil]
      optional :phone_number, String

      # @!attribute phone_number_type
      #
      #   @return [String, nil]
      optional :phone_number_type, String

      # @!attribute record_type
      #
      #   @return [String, nil]
      optional :record_type, String

      # @!attribute regulatory_requirements
      #
      #   @return [Array<Telnyx::Models::SubNumberOrderRegulatoryRequirementWithValue>, nil]
      optional :regulatory_requirements,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::SubNumberOrderRegulatoryRequirementWithValue] }

      # @!attribute requirements_met
      #
      #   @return [Boolean, nil]
      optional :requirements_met, Telnyx::Internal::Type::Boolean

      # @!attribute requirements_status
      #
      #   @return [String, nil]
      optional :requirements_status, String

      # @!attribute status
      #
      #   @return [String, nil]
      optional :status, String

      # @!method initialize(id: nil, bundle_id: nil, country_code: nil, phone_number: nil, phone_number_type: nil, record_type: nil, regulatory_requirements: nil, requirements_met: nil, requirements_status: nil, status: nil)
      #   @param id [String]
      #   @param bundle_id [String, nil]
      #   @param country_code [String]
      #   @param phone_number [String]
      #   @param phone_number_type [String]
      #   @param record_type [String]
      #   @param regulatory_requirements [Array<Telnyx::Models::SubNumberOrderRegulatoryRequirementWithValue>]
      #   @param requirements_met [Boolean]
      #   @param requirements_status [String]
      #   @param status [String]
    end
  end
end
