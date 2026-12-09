# typed: strong

module Telnyx
  module Models
    class SubNumberOrderPhoneNumber < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::SubNumberOrderPhoneNumber, Telnyx::Internal::AnyHash)
        end

      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      sig { returns(T.nilable(String)) }
      attr_accessor :bundle_id

      sig { returns(T.nilable(String)) }
      attr_reader :country_code

      sig { params(country_code: String).void }
      attr_writer :country_code

      sig { returns(T.nilable(String)) }
      attr_reader :phone_number

      sig { params(phone_number: String).void }
      attr_writer :phone_number

      sig { returns(T.nilable(String)) }
      attr_reader :phone_number_type

      sig { params(phone_number_type: String).void }
      attr_writer :phone_number_type

      sig { returns(T.nilable(String)) }
      attr_reader :record_type

      sig { params(record_type: String).void }
      attr_writer :record_type

      sig do
        returns(
          T.nilable(
            T::Array[Telnyx::SubNumberOrderRegulatoryRequirementWithValue]
          )
        )
      end
      attr_reader :regulatory_requirements

      sig do
        params(
          regulatory_requirements:
            T::Array[
              Telnyx::SubNumberOrderRegulatoryRequirementWithValue::OrHash
            ]
        ).void
      end
      attr_writer :regulatory_requirements

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :requirements_met

      sig { params(requirements_met: T::Boolean).void }
      attr_writer :requirements_met

      sig { returns(T.nilable(String)) }
      attr_reader :requirements_status

      sig { params(requirements_status: String).void }
      attr_writer :requirements_status

      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      sig do
        params(
          id: String,
          bundle_id: T.nilable(String),
          country_code: String,
          phone_number: String,
          phone_number_type: String,
          record_type: String,
          regulatory_requirements:
            T::Array[
              Telnyx::SubNumberOrderRegulatoryRequirementWithValue::OrHash
            ],
          requirements_met: T::Boolean,
          requirements_status: String,
          status: String
        ).returns(T.attached_class)
      end
      def self.new(
        id: nil,
        bundle_id: nil,
        country_code: nil,
        phone_number: nil,
        phone_number_type: nil,
        record_type: nil,
        regulatory_requirements: nil,
        requirements_met: nil,
        requirements_status: nil,
        status: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            bundle_id: T.nilable(String),
            country_code: String,
            phone_number: String,
            phone_number_type: String,
            record_type: String,
            regulatory_requirements:
              T::Array[Telnyx::SubNumberOrderRegulatoryRequirementWithValue],
            requirements_met: T::Boolean,
            requirements_status: String,
            status: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
