# typed: strong

module Telnyx
  module Models
    class RequirementGroupCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::RequirementGroupCreateParams, Telnyx::Internal::AnyHash)
        end

      sig { returns(Telnyx::RequirementGroupCreateParams::Action::OrSymbol) }
      attr_accessor :action

      # ISO alpha 2 country code
      sig { returns(String) }
      attr_accessor :country_code

      sig do
        returns(Telnyx::RequirementGroupCreateParams::PhoneNumberType::OrSymbol)
      end
      attr_accessor :phone_number_type

      sig { returns(T.nilable(String)) }
      attr_reader :customer_reference

      sig { params(customer_reference: String).void }
      attr_writer :customer_reference

      # Who will hold the phone numbers ordered with this requirement group: a business
      # (`company`) or a person (`individual`). Accepted for any country. Required where
      # the regulatory requirements that apply differ for a company and for an
      # individual, which is currently India (`IN`); omitting it there returns `422`.
      # Optional elsewhere. This value is accepted on create, cannot be changed
      # afterwards, and is not returned in the requirement group response.
      sig do
        returns(
          T.nilable(Telnyx::RequirementGroupCreateParams::EndUserType::OrSymbol)
        )
      end
      attr_reader :end_user_type

      sig do
        params(
          end_user_type:
            Telnyx::RequirementGroupCreateParams::EndUserType::OrSymbol
        ).void
      end
      attr_writer :end_user_type

      sig do
        returns(
          T.nilable(
            T::Array[
              Telnyx::RequirementGroupCreateParams::RegulatoryRequirement
            ]
          )
        )
      end
      attr_reader :regulatory_requirements

      sig do
        params(
          regulatory_requirements:
            T::Array[
              Telnyx::RequirementGroupCreateParams::RegulatoryRequirement::OrHash
            ]
        ).void
      end
      attr_writer :regulatory_requirements

      sig do
        params(
          action: Telnyx::RequirementGroupCreateParams::Action::OrSymbol,
          country_code: String,
          phone_number_type:
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::OrSymbol,
          customer_reference: String,
          end_user_type:
            Telnyx::RequirementGroupCreateParams::EndUserType::OrSymbol,
          regulatory_requirements:
            T::Array[
              Telnyx::RequirementGroupCreateParams::RegulatoryRequirement::OrHash
            ],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        action:,
        # ISO alpha 2 country code
        country_code:,
        phone_number_type:,
        customer_reference: nil,
        # Who will hold the phone numbers ordered with this requirement group: a business
        # (`company`) or a person (`individual`). Accepted for any country. Required where
        # the regulatory requirements that apply differ for a company and for an
        # individual, which is currently India (`IN`); omitting it there returns `422`.
        # Optional elsewhere. This value is accepted on create, cannot be changed
        # afterwards, and is not returned in the requirement group response.
        end_user_type: nil,
        regulatory_requirements: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            action: Telnyx::RequirementGroupCreateParams::Action::OrSymbol,
            country_code: String,
            phone_number_type:
              Telnyx::RequirementGroupCreateParams::PhoneNumberType::OrSymbol,
            customer_reference: String,
            end_user_type:
              Telnyx::RequirementGroupCreateParams::EndUserType::OrSymbol,
            regulatory_requirements:
              T::Array[
                Telnyx::RequirementGroupCreateParams::RegulatoryRequirement
              ],
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      module Action
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::RequirementGroupCreateParams::Action)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORDERING =
          T.let(
            :ordering,
            Telnyx::RequirementGroupCreateParams::Action::TaggedSymbol
          )
        PORTING =
          T.let(
            :porting,
            Telnyx::RequirementGroupCreateParams::Action::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::RequirementGroupCreateParams::Action::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      module PhoneNumberType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::RequirementGroupCreateParams::PhoneNumberType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOCAL =
          T.let(
            :local,
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
          )
        TOLL_FREE =
          T.let(
            :toll_free,
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
          )
        MOBILE =
          T.let(
            :mobile,
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
          )
        NATIONAL =
          T.let(
            :national,
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
          )
        SHARED_COST =
          T.let(
            :shared_cost,
            Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::RequirementGroupCreateParams::PhoneNumberType::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Who will hold the phone numbers ordered with this requirement group: a business
      # (`company`) or a person (`individual`). Accepted for any country. Required where
      # the regulatory requirements that apply differ for a company and for an
      # individual, which is currently India (`IN`); omitting it there returns `422`.
      # Optional elsewhere. This value is accepted on create, cannot be changed
      # afterwards, and is not returned in the requirement group response.
      module EndUserType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::RequirementGroupCreateParams::EndUserType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        COMPANY =
          T.let(
            :company,
            Telnyx::RequirementGroupCreateParams::EndUserType::TaggedSymbol
          )
        INDIVIDUAL =
          T.let(
            :individual,
            Telnyx::RequirementGroupCreateParams::EndUserType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::RequirementGroupCreateParams::EndUserType::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class RegulatoryRequirement < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::RequirementGroupCreateParams::RegulatoryRequirement,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(String)) }
        attr_reader :field_value

        sig { params(field_value: String).void }
        attr_writer :field_value

        sig { returns(T.nilable(String)) }
        attr_reader :requirement_id

        sig { params(requirement_id: String).void }
        attr_writer :requirement_id

        sig do
          params(field_value: String, requirement_id: String).returns(
            T.attached_class
          )
        end
        def self.new(field_value: nil, requirement_id: nil)
        end

        sig do
          override.returns({ field_value: String, requirement_id: String })
        end
        def to_hash
        end
      end
    end
  end
end
