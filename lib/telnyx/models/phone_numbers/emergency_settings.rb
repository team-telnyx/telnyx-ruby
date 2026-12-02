# frozen_string_literal: true

module Telnyx
  module Models
    module PhoneNumbers
      class EmergencySettings < Telnyx::Internal::Type::BaseModel
        # @!attribute emergency_address_id
        #   Identifies the address to be used with emergency services.
        #
        #   @return [String, nil]
        optional :emergency_address_id, String

        # @!attribute emergency_enabled
        #   Allows you to enable or disable emergency services on the phone number. In order
        #   to enable emergency services, you must also set an emergency_address_id.
        #
        #   @return [Boolean, nil]
        optional :emergency_enabled, Telnyx::Internal::Type::Boolean

        # @!attribute emergency_status
        #   Represents the state of the number regarding emergency activation.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumbers::EmergencySettings::EmergencyStatus, nil]
        optional :emergency_status, enum: -> { Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus }

        # @!method initialize(emergency_address_id: nil, emergency_enabled: nil, emergency_status: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PhoneNumbers::EmergencySettings} for more details.
        #
        #   The emergency services settings for a phone number.
        #
        #   @param emergency_address_id [String] Identifies the address to be used with emergency services.
        #
        #   @param emergency_enabled [Boolean] Allows you to enable or disable emergency services on the phone number. In order
        #
        #   @param emergency_status [Symbol, Telnyx::Models::PhoneNumbers::EmergencySettings::EmergencyStatus] Represents the state of the number regarding emergency activation.

        # Represents the state of the number regarding emergency activation.
        #
        # @see Telnyx::Models::PhoneNumbers::EmergencySettings#emergency_status
        module EmergencyStatus
          extend Telnyx::Internal::Type::Enum

          DISABLED = :disabled
          ACTIVE = :active
          PROVISIONING = :provisioning
          DEPROVISIONING = :deprovisioning
          PROVISIONING_FAILED = :"provisioning-failed"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
