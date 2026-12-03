# typed: strong

module Telnyx
  module Models
    module PhoneNumbers
      class EmergencySettings < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::PhoneNumbers::EmergencySettings,
              Telnyx::Internal::AnyHash
            )
          end

        # Identifies the address to be used with emergency services.
        sig { returns(T.nilable(String)) }
        attr_reader :emergency_address_id

        sig { params(emergency_address_id: String).void }
        attr_writer :emergency_address_id

        # Allows you to enable or disable emergency services on the phone number. In order
        # to enable emergency services, you must also set an emergency_address_id.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :emergency_enabled

        sig { params(emergency_enabled: T::Boolean).void }
        attr_writer :emergency_enabled

        # Represents the state of the number regarding emergency activation.
        sig do
          returns(
            T.nilable(
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )
          )
        end
        attr_reader :emergency_status

        sig do
          params(
            emergency_status:
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::OrSymbol
          ).void
        end
        attr_writer :emergency_status

        # The emergency services settings for a phone number.
        sig do
          params(
            emergency_address_id: String,
            emergency_enabled: T::Boolean,
            emergency_status:
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Identifies the address to be used with emergency services.
          emergency_address_id: nil,
          # Allows you to enable or disable emergency services on the phone number. In order
          # to enable emergency services, you must also set an emergency_address_id.
          emergency_enabled: nil,
          # Represents the state of the number regarding emergency activation.
          emergency_status: nil
        )
        end

        sig do
          override.returns(
            {
              emergency_address_id: String,
              emergency_enabled: T::Boolean,
              emergency_status:
                Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # Represents the state of the number regarding emergency activation.
        module EmergencyStatus
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DISABLED =
            T.let(
              :disabled,
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )
          ACTIVE =
            T.let(
              :active,
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )
          PROVISIONING =
            T.let(
              :provisioning,
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )
          DEPROVISIONING =
            T.let(
              :deprovisioning,
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )
          PROVISIONING_FAILED =
            T.let(
              :"provisioning-failed",
              Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::PhoneNumbers::EmergencySettings::EmergencyStatus::TaggedSymbol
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
