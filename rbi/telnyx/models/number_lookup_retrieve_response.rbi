# typed: strong

module Telnyx
  module Models
    class NumberLookupRetrieveResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::NumberLookupRetrieveResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(T.nilable(Telnyx::Models::NumberLookupRetrieveResponse::Data))
      end
      attr_reader :data

      sig do
        params(
          data: Telnyx::Models::NumberLookupRetrieveResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data: Telnyx::Models::NumberLookupRetrieveResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(data: nil)
      end

      sig do
        override.returns(
          { data: Telnyx::Models::NumberLookupRetrieveResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::NumberLookupRetrieveResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Identity information for the phone number's owner — name and postal address plus
        # additional identity, line, and demographic detail. Populated when
        # `type=caller-identity` is requested. Person-only fields (name parts,
        # demographics) are null for a business.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity
            )
          )
        end
        attr_reader :caller_identity

        sig do
          params(
            caller_identity:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::OrHash
          ).void
        end
        attr_writer :caller_identity

        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName
            )
          )
        end
        attr_reader :caller_name

        sig do
          params(
            caller_name:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName::OrHash
          ).void
        end
        attr_writer :caller_name

        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier
            )
          )
        end
        attr_reader :carrier

        sig do
          params(
            carrier:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::OrHash
          ).void
        end
        attr_writer :carrier

        # Region code that matches the specific country calling code
        sig { returns(T.nilable(String)) }
        attr_reader :country_code

        sig { params(country_code: String).void }
        attr_writer :country_code

        # Enhanced caller name for the phone number's owner. Populated when
        # `type=enhanced-caller-name` is requested.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName
            )
          )
        end
        attr_reader :enhanced_caller_name

        sig do
          params(
            enhanced_caller_name:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName::OrHash
          ).void
        end
        attr_writer :enhanced_caller_name

        # Unused
        sig { returns(T.nilable(String)) }
        attr_accessor :fraud

        # Hyphen-separated national number, preceded by the national destination code
        # (NDC), with a 0 prefix, if an NDC is found
        sig { returns(T.nilable(String)) }
        attr_reader :national_format

        sig { params(national_format: String).void }
        attr_writer :national_format

        # Network number ID (NNID) override for the phone number, when one applies
        # (available only to accounts enabled for NNID); otherwise null.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride
            )
          )
        end
        attr_reader :nnid_override

        sig do
          params(
            nnid_override:
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride::OrHash
              )
          ).void
        end
        attr_writer :nnid_override

        # E164-formatted phone number
        sig { returns(T.nilable(String)) }
        attr_reader :phone_number

        sig { params(phone_number: String).void }
        attr_writer :phone_number

        # Number portability data for North American (NANP) numbers. Full portability data
        # (the complete LRN, ported status and date, and SPID and alternate SPID details)
        # comes from NPAC and is licensed. It is returned only to accounts approved as
        # Permitted NPAC Users, such as verified PTRS providers. For other accounts, `lrn`
        # is masked after the first six digits (for example, `224570XXXX`),
        # `ported_status`, `ported_date`, `spid`, `spid_carrier_type`, and the `altspid`
        # fields are empty strings, and `line_type` and `spid_carrier_name` are derived
        # from LERG data for the number block rather than from NPAC. Contact support to
        # request Permitted NPAC User access.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability
            )
          )
        end
        attr_reader :portability

        sig do
          params(
            portability:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::OrHash
          ).void
        end
        attr_writer :portability

        # Identifies the type of record
        sig { returns(T.nilable(String)) }
        attr_reader :record_type

        sig { params(record_type: String).void }
        attr_writer :record_type

        # Indicates whether the phone number is valid.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :valid_number

        sig { params(valid_number: T::Boolean).void }
        attr_writer :valid_number

        sig do
          params(
            caller_identity:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::OrHash,
            caller_name:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName::OrHash,
            carrier:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::OrHash,
            country_code: String,
            enhanced_caller_name:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName::OrHash,
            fraud: T.nilable(String),
            national_format: String,
            nnid_override:
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride::OrHash
              ),
            phone_number: String,
            portability:
              Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::OrHash,
            record_type: String,
            valid_number: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Identity information for the phone number's owner — name and postal address plus
          # additional identity, line, and demographic detail. Populated when
          # `type=caller-identity` is requested. Person-only fields (name parts,
          # demographics) are null for a business.
          caller_identity: nil,
          caller_name: nil,
          carrier: nil,
          # Region code that matches the specific country calling code
          country_code: nil,
          # Enhanced caller name for the phone number's owner. Populated when
          # `type=enhanced-caller-name` is requested.
          enhanced_caller_name: nil,
          # Unused
          fraud: nil,
          # Hyphen-separated national number, preceded by the national destination code
          # (NDC), with a 0 prefix, if an NDC is found
          national_format: nil,
          # Network number ID (NNID) override for the phone number, when one applies
          # (available only to accounts enabled for NNID); otherwise null.
          nnid_override: nil,
          # E164-formatted phone number
          phone_number: nil,
          # Number portability data for North American (NANP) numbers. Full portability data
          # (the complete LRN, ported status and date, and SPID and alternate SPID details)
          # comes from NPAC and is licensed. It is returned only to accounts approved as
          # Permitted NPAC Users, such as verified PTRS providers. For other accounts, `lrn`
          # is masked after the first six digits (for example, `224570XXXX`),
          # `ported_status`, `ported_date`, `spid`, `spid_carrier_type`, and the `altspid`
          # fields are empty strings, and `line_type` and `spid_carrier_name` are derived
          # from LERG data for the number block rather than from NPAC. Contact support to
          # request Permitted NPAC User access.
          portability: nil,
          # Identifies the type of record
          record_type: nil,
          # Indicates whether the phone number is valid.
          valid_number: nil
        )
        end

        sig do
          override.returns(
            {
              caller_identity:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity,
              caller_name:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName,
              carrier:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier,
              country_code: String,
              enhanced_caller_name:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName,
              fraud: T.nilable(String),
              national_format: String,
              nnid_override:
                T.nilable(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride
                ),
              phone_number: String,
              portability:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability,
              record_type: String,
              valid_number: T::Boolean
            }
          )
        end
        def to_hash
        end

        class CallerIdentity < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity,
                Telnyx::Internal::AnyHash
              )
            end

          # Postal address associated with the phone number's owner.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address
              )
            )
          end
          attr_reader :address

          sig do
            params(
              address:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address::OrHash
            ).void
          end
          attr_writer :address

          # Other names associated with the owner, de-duplicated. Null when not available.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :alternate_names

          # The identity data source's view of the carrier. May differ from the LRN-derived
          # carrier data. Null when not available.
          sig { returns(T.nilable(String)) }
          attr_accessor :carrier

          # How strongly the phone number is linked to the returned name, on a scale of 50
          # to 90 (higher means more supporting signals). Reflects signal strength, not
          # probability: 70 indicates stronger, more consistent evidence than 60, not a 70%
          # chance of being correct. As a guide, 70+ is high confidence, 60 moderate, and 50
          # limited. Below 50 no name is returned, so scores under 50 are never present.
          sig { returns(T.nilable(Float)) }
          attr_accessor :confidence_score

          # The number's country calling (dial) code. Null when not available.
          sig { returns(T.nilable(String)) }
          attr_accessor :country_calling_code

          # Demographic detail for a person owner. Present on a successful lookup; its
          # fields are null for a business.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics
              )
            )
          end
          attr_reader :demographics

          sig do
            params(
              demographics:
                T.nilable(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics::OrHash
                )
            ).void
          end
          attr_writer :demographics

          # Approximate date the owner was first associated with this phone number, if
          # available. Null when not available.
          sig { returns(T.nilable(String)) }
          attr_accessor :entity_linked_since

          # Whether the number's owner is a `person` or a `business`. Null when not
          # available.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::TaggedSymbol
              )
            )
          end
          attr_accessor :entity_type

          # A lookup-specific error code if the identity could not be resolved; otherwise
          # null.
          sig { returns(T.nilable(String)) }
          attr_accessor :error_code

          # Owner's first name. Returned for a person; null for a business.
          sig { returns(T.nilable(String)) }
          attr_accessor :first_name

          # Industries associated with a business owner. Empty array when none; null on a
          # failed lookup.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :industry

          # Whether the line is commercial (a business indicator). Null when not available.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :is_commercial

          # Whether the line is prepaid. Null when not available.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :is_prepaid

          # The identity data source's view of whether the number is valid. May differ from
          # the top-level `valid_number`, which comes from LRN data. Null when not
          # available.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :is_valid

          # Owner's last name. Returned for a person; null for a business.
          sig { returns(T.nilable(String)) }
          attr_accessor :last_name

          # The identity data source's view of the line type, at finer granularity than
          # `portability.line_type`. May disagree with `portability.*`, which comes from LRN
          # data. Null when not available.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            )
          end
          attr_accessor :line_type

          # Owner's middle name. Returned for a person; null for a business.
          sig { returns(T.nilable(String)) }
          attr_accessor :middle_name

          # The name associated with the phone number.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The looked-up phone number, echoed back for request/response verification.
          sig { returns(T.nilable(String)) }
          attr_accessor :phone_number

          # Warnings about the request, as Telnyx-owned codes. Null or empty when there are
          # none.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
                ]
              )
            )
          end
          attr_accessor :warnings

          # Identity information for the phone number's owner — name and postal address plus
          # additional identity, line, and demographic detail. Populated when
          # `type=caller-identity` is requested. Person-only fields (name parts,
          # demographics) are null for a business.
          sig do
            params(
              address:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address::OrHash,
              alternate_names: T.nilable(T::Array[String]),
              carrier: T.nilable(String),
              confidence_score: T.nilable(Float),
              country_calling_code: T.nilable(String),
              demographics:
                T.nilable(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics::OrHash
                ),
              entity_linked_since: T.nilable(String),
              entity_type:
                T.nilable(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::OrSymbol
                ),
              error_code: T.nilable(String),
              first_name: T.nilable(String),
              industry: T.nilable(T::Array[String]),
              is_commercial: T.nilable(T::Boolean),
              is_prepaid: T.nilable(T::Boolean),
              is_valid: T.nilable(T::Boolean),
              last_name: T.nilable(String),
              line_type:
                T.nilable(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::OrSymbol
                ),
              middle_name: T.nilable(String),
              name: T.nilable(String),
              phone_number: T.nilable(String),
              warnings:
                T.nilable(
                  T::Array[
                    Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::OrSymbol
                  ]
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Postal address associated with the phone number's owner.
            address: nil,
            # Other names associated with the owner, de-duplicated. Null when not available.
            alternate_names: nil,
            # The identity data source's view of the carrier. May differ from the LRN-derived
            # carrier data. Null when not available.
            carrier: nil,
            # How strongly the phone number is linked to the returned name, on a scale of 50
            # to 90 (higher means more supporting signals). Reflects signal strength, not
            # probability: 70 indicates stronger, more consistent evidence than 60, not a 70%
            # chance of being correct. As a guide, 70+ is high confidence, 60 moderate, and 50
            # limited. Below 50 no name is returned, so scores under 50 are never present.
            confidence_score: nil,
            # The number's country calling (dial) code. Null when not available.
            country_calling_code: nil,
            # Demographic detail for a person owner. Present on a successful lookup; its
            # fields are null for a business.
            demographics: nil,
            # Approximate date the owner was first associated with this phone number, if
            # available. Null when not available.
            entity_linked_since: nil,
            # Whether the number's owner is a `person` or a `business`. Null when not
            # available.
            entity_type: nil,
            # A lookup-specific error code if the identity could not be resolved; otherwise
            # null.
            error_code: nil,
            # Owner's first name. Returned for a person; null for a business.
            first_name: nil,
            # Industries associated with a business owner. Empty array when none; null on a
            # failed lookup.
            industry: nil,
            # Whether the line is commercial (a business indicator). Null when not available.
            is_commercial: nil,
            # Whether the line is prepaid. Null when not available.
            is_prepaid: nil,
            # The identity data source's view of whether the number is valid. May differ from
            # the top-level `valid_number`, which comes from LRN data. Null when not
            # available.
            is_valid: nil,
            # Owner's last name. Returned for a person; null for a business.
            last_name: nil,
            # The identity data source's view of the line type, at finer granularity than
            # `portability.line_type`. May disagree with `portability.*`, which comes from LRN
            # data. Null when not available.
            line_type: nil,
            # Owner's middle name. Returned for a person; null for a business.
            middle_name: nil,
            # The name associated with the phone number.
            name: nil,
            # The looked-up phone number, echoed back for request/response verification.
            phone_number: nil,
            # Warnings about the request, as Telnyx-owned codes. Null or empty when there are
            # none.
            warnings: nil
          )
          end

          sig do
            override.returns(
              {
                address:
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address,
                alternate_names: T.nilable(T::Array[String]),
                carrier: T.nilable(String),
                confidence_score: T.nilable(Float),
                country_calling_code: T.nilable(String),
                demographics:
                  T.nilable(
                    Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics
                  ),
                entity_linked_since: T.nilable(String),
                entity_type:
                  T.nilable(
                    Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::TaggedSymbol
                  ),
                error_code: T.nilable(String),
                first_name: T.nilable(String),
                industry: T.nilable(T::Array[String]),
                is_commercial: T.nilable(T::Boolean),
                is_prepaid: T.nilable(T::Boolean),
                is_valid: T.nilable(T::Boolean),
                last_name: T.nilable(String),
                line_type:
                  T.nilable(
                    Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
                  ),
                middle_name: T.nilable(String),
                name: T.nilable(String),
                phone_number: T.nilable(String),
                warnings:
                  T.nilable(
                    T::Array[
                      Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
                    ]
                  )
              }
            )
          end
          def to_hash
          end

          class Address < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address,
                  Telnyx::Internal::AnyHash
                )
              end

            # City.
            sig { returns(T.nilable(String)) }
            attr_accessor :city

            # Two-letter ISO 3166-1 country code.
            sig { returns(T.nilable(String)) }
            attr_accessor :country_code

            # Delivery-point classification of the address, for example `SingleUnit`,
            # `MultiUnit`, `POBox`, or `PartialAddress`. Null when not available.
            sig { returns(T.nilable(String)) }
            attr_accessor :delivery_point

            # Approximate date the owner was first associated with this address, if available.
            # Null when not available.
            sig { returns(T.nilable(String)) }
            attr_accessor :entity_linked_since

            # Whether the address is currently active for the owner. Null when not available.
            sig { returns(T.nilable(T::Boolean)) }
            attr_accessor :is_active

            # Classification of the address, for example `Address` or `ZipPlus4`. Null when
            # not available.
            sig { returns(T.nilable(String)) }
            attr_accessor :location_type

            # Postal or ZIP code.
            sig { returns(T.nilable(String)) }
            attr_accessor :postal_code

            # Two-letter state or province code.
            sig { returns(T.nilable(String)) }
            attr_accessor :state_code

            # First line of the street address.
            sig { returns(T.nilable(String)) }
            attr_accessor :street_line_1

            # Second line of the street address, if any.
            sig { returns(T.nilable(String)) }
            attr_accessor :street_line_2

            # ZIP+4 extension, if available.
            sig { returns(T.nilable(String)) }
            attr_accessor :zip4

            # Postal address associated with the phone number's owner.
            sig do
              params(
                city: T.nilable(String),
                country_code: T.nilable(String),
                delivery_point: T.nilable(String),
                entity_linked_since: T.nilable(String),
                is_active: T.nilable(T::Boolean),
                location_type: T.nilable(String),
                postal_code: T.nilable(String),
                state_code: T.nilable(String),
                street_line_1: T.nilable(String),
                street_line_2: T.nilable(String),
                zip4: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # City.
              city: nil,
              # Two-letter ISO 3166-1 country code.
              country_code: nil,
              # Delivery-point classification of the address, for example `SingleUnit`,
              # `MultiUnit`, `POBox`, or `PartialAddress`. Null when not available.
              delivery_point: nil,
              # Approximate date the owner was first associated with this address, if available.
              # Null when not available.
              entity_linked_since: nil,
              # Whether the address is currently active for the owner. Null when not available.
              is_active: nil,
              # Classification of the address, for example `Address` or `ZipPlus4`. Null when
              # not available.
              location_type: nil,
              # Postal or ZIP code.
              postal_code: nil,
              # Two-letter state or province code.
              state_code: nil,
              # First line of the street address.
              street_line_1: nil,
              # Second line of the street address, if any.
              street_line_2: nil,
              # ZIP+4 extension, if available.
              zip4: nil
            )
            end

            sig do
              override.returns(
                {
                  city: T.nilable(String),
                  country_code: T.nilable(String),
                  delivery_point: T.nilable(String),
                  entity_linked_since: T.nilable(String),
                  is_active: T.nilable(T::Boolean),
                  location_type: T.nilable(String),
                  postal_code: T.nilable(String),
                  state_code: T.nilable(String),
                  street_line_1: T.nilable(String),
                  street_line_2: T.nilable(String),
                  zip4: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          class Demographics < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics,
                  Telnyx::Internal::AnyHash
                )
              end

            # Owner's approximate age range. Null for a business or when not available.
            sig { returns(T.nilable(String)) }
            attr_accessor :age_range

            # Owner's gender as provided by the identity data source. Null for a business or
            # when not available.
            sig { returns(T.nilable(String)) }
            attr_accessor :gender

            # Demographic detail for a person owner. Present on a successful lookup; its
            # fields are null for a business.
            sig do
              params(
                age_range: T.nilable(String),
                gender: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # Owner's approximate age range. Null for a business or when not available.
              age_range: nil,
              # Owner's gender as provided by the identity data source. Null for a business or
              # when not available.
              gender: nil
            )
            end

            sig do
              override.returns(
                { age_range: T.nilable(String), gender: T.nilable(String) }
              )
            end
            def to_hash
            end
          end

          # Whether the number's owner is a `person` or a `business`. Null when not
          # available.
          module EntityType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PERSON =
              T.let(
                :person,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::TaggedSymbol
              )
            BUSINESS =
              T.let(
                :business,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The identity data source's view of the line type, at finer granularity than
          # `portability.line_type`. May disagree with `portability.*`, which comes from LRN
          # data. Null when not available.
          module LineType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LANDLINE =
              T.let(
                :landline,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            MOBILE =
              T.let(
                :mobile,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            FIXED_VOIP =
              T.let(
                :fixed_voip,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            NON_FIXED_VOIP =
              T.let(
                :non_fixed_voip,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            PREMIUM =
              T.let(
                :premium,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            TOLL_FREE =
              T.let(
                :toll_free,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            VOICEMAIL =
              T.let(
                :voicemail,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Warning
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            INVALID_INPUT =
              T.let(
                :invalid_input,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
              )
            MISSING_INPUT =
              T.let(
                :missing_input,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
              )
            INTERNATIONAL_NOT_AUTHORIZED =
              T.let(
                :international_not_authorized,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
              )
            NOT_AVAILABLE =
              T.let(
                :not_available,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CallerName < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName,
                Telnyx::Internal::AnyHash
              )
            end

          # The name of the requested phone number's owner as per the CNAM database
          sig { returns(T.nilable(String)) }
          attr_reader :caller_name

          sig { params(caller_name: String).void }
          attr_writer :caller_name

          # A caller-name lookup specific error code, expressed as a stringified 5-digit
          # integer
          sig { returns(T.nilable(String)) }
          attr_reader :error_code

          sig { params(error_code: String).void }
          attr_writer :error_code

          sig do
            params(caller_name: String, error_code: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The name of the requested phone number's owner as per the CNAM database
            caller_name: nil,
            # A caller-name lookup specific error code, expressed as a stringified 5-digit
            # integer
            error_code: nil
          )
          end

          sig { override.returns({ caller_name: String, error_code: String }) }
          def to_hash
          end
        end

        class Carrier < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier,
                Telnyx::Internal::AnyHash
              )
            end

          # Unused
          sig { returns(T.nilable(String)) }
          attr_accessor :error_code

          # Region code that matches the specific country calling code if the requested
          # phone number type is mobile
          sig { returns(T.nilable(String)) }
          attr_reader :mobile_country_code

          sig { params(mobile_country_code: String).void }
          attr_writer :mobile_country_code

          # National destination code (NDC), with a 0 prefix, if an NDC is found and the
          # requested phone number type is mobile
          sig { returns(T.nilable(String)) }
          attr_reader :mobile_network_code

          sig { params(mobile_network_code: String).void }
          attr_writer :mobile_network_code

          # SPID (Service Provider ID) name, if the requested phone number has been ported;
          # otherwise, the name of carrier who owns the phone number block
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # If known to Telnyx and applicable, the primary network carrier.
          sig { returns(T.nilable(String)) }
          attr_reader :normalized_carrier

          sig { params(normalized_carrier: String).void }
          attr_writer :normalized_carrier

          # A phone number type that identifies the type of service associated with the
          # requested phone number
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            )
          end
          attr_reader :type

          sig do
            params(
              type:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::OrSymbol
            ).void
          end
          attr_writer :type

          sig do
            params(
              error_code: T.nilable(String),
              mobile_country_code: String,
              mobile_network_code: String,
              name: String,
              normalized_carrier: String,
              type:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unused
            error_code: nil,
            # Region code that matches the specific country calling code if the requested
            # phone number type is mobile
            mobile_country_code: nil,
            # National destination code (NDC), with a 0 prefix, if an NDC is found and the
            # requested phone number type is mobile
            mobile_network_code: nil,
            # SPID (Service Provider ID) name, if the requested phone number has been ported;
            # otherwise, the name of carrier who owns the phone number block
            name: nil,
            # If known to Telnyx and applicable, the primary network carrier.
            normalized_carrier: nil,
            # A phone number type that identifies the type of service associated with the
            # requested phone number
            type: nil
          )
          end

          sig do
            override.returns(
              {
                error_code: T.nilable(String),
                mobile_country_code: String,
                mobile_network_code: String,
                name: String,
                normalized_carrier: String,
                type:
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # A phone number type that identifies the type of service associated with the
          # requested phone number
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FIXED_LINE =
              T.let(
                :"fixed line",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            MOBILE =
              T.let(
                :mobile,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            VOIP =
              T.let(
                :voip,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            FIXED_LINE_OR_MOBILE =
              T.let(
                :"fixed line or mobile",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            TOLL_FREE =
              T.let(
                :"toll free",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            PREMIUM_RATE =
              T.let(
                :"premium rate",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            SHARED_COST =
              T.let(
                :"shared cost",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            PERSONAL_NUMBER =
              T.let(
                :"personal number",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            PAGER =
              T.let(
                :pager,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            UAN =
              T.let(
                :uan,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            VOICEMAIL =
              T.let(
                :voicemail,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )
            UNKNOWN =
              T.let(
                :unknown,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class EnhancedCallerName < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName,
                Telnyx::Internal::AnyHash
              )
            end

          # The name associated with the phone number.
          sig { returns(T.nilable(String)) }
          attr_accessor :caller_name

          # The entity type of the phone number's owner, from the enhanced caller name data
          # source — `Person` or `Business`. Null when not available.
          sig { returns(T.nilable(String)) }
          attr_accessor :entity_type

          # A lookup-specific error code if the enhanced caller name could not be resolved;
          # otherwise null.
          sig { returns(T.nilable(String)) }
          attr_accessor :error_code

          # Enhanced caller name for the phone number's owner. Populated when
          # `type=enhanced-caller-name` is requested.
          sig do
            params(
              caller_name: T.nilable(String),
              entity_type: T.nilable(String),
              error_code: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The name associated with the phone number.
            caller_name: nil,
            # The entity type of the phone number's owner, from the enhanced caller name data
            # source — `Person` or `Business`. Null when not available.
            entity_type: nil,
            # A lookup-specific error code if the enhanced caller name could not be resolved;
            # otherwise null.
            error_code: nil
          )
          end

          sig do
            override.returns(
              {
                caller_name: T.nilable(String),
                entity_type: T.nilable(String),
                error_code: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class NnidOverride < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride,
                Telnyx::Internal::AnyHash
              )
            end

          # Name associated with the NNID.
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # The network number ID.
          sig { returns(T.nilable(String)) }
          attr_reader :nnid

          sig { params(nnid: String).void }
          attr_writer :nnid

          # The NNID type.
          sig { returns(T.nilable(String)) }
          attr_reader :type

          sig { params(type: String).void }
          attr_writer :type

          # Network number ID (NNID) override for the phone number, when one applies
          # (available only to accounts enabled for NNID); otherwise null.
          sig do
            params(name: String, nnid: String, type: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # Name associated with the NNID.
            name: nil,
            # The network number ID.
            nnid: nil,
            # The NNID type.
            type: nil
          )
          end

          sig { override.returns({ name: String, nnid: String, type: String }) }
          def to_hash
          end
        end

        class Portability < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability,
                Telnyx::Internal::AnyHash
              )
            end

          # Alternative SPID (Service Provider ID). Often used when a carrier is using a
          # number from another carrier. Empty string unless the account is a Permitted NPAC
          # User.
          sig { returns(T.nilable(String)) }
          attr_reader :altspid

          sig { params(altspid: String).void }
          attr_writer :altspid

          # Alternative service provider name. Empty string unless the account is a
          # Permitted NPAC User.
          sig { returns(T.nilable(String)) }
          attr_reader :altspid_carrier_name

          sig { params(altspid_carrier_name: String).void }
          attr_writer :altspid_carrier_name

          # Alternative service provider type. Empty string unless the account is a
          # Permitted NPAC User.
          sig { returns(T.nilable(String)) }
          attr_reader :altspid_carrier_type

          sig { params(altspid_carrier_type: String).void }
          attr_writer :altspid_carrier_type

          # City name extracted from the locality in the Local Exchange Routing Guide (LERG)
          # database
          sig { returns(T.nilable(String)) }
          attr_reader :city

          sig { params(city: String).void }
          attr_writer :city

          # The line type of the phone number. Uses the same value set as carrier.type; see
          # the API reference for the full list. For Permitted NPAC Users this reflects the
          # number's current service type in NPAC, including ports between wireless and
          # wireline; for other accounts it is derived from the LERG type of the number
          # block and does not reflect ports.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            )
          end
          attr_reader :line_type

          sig do
            params(
              line_type:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::OrSymbol
            ).void
          end
          attr_writer :line_type

          # Local Routing Number, if assigned to the requested phone number. The full
          # 10-digit LRN is returned only to Permitted NPAC Users; for other accounts it is
          # masked after the first six digits (for example, `224570XXXX`).
          sig { returns(T.nilable(String)) }
          attr_reader :lrn

          sig { params(lrn: String).void }
          attr_writer :lrn

          # Operating Company Name (OCN) as per the Local Exchange Routing Guide (LERG)
          # database
          sig { returns(T.nilable(String)) }
          attr_reader :ocn

          sig { params(ocn: String).void }
          attr_writer :ocn

          # ISO-formatted date when the requested phone number has been ported. Empty string
          # unless the account is a Permitted NPAC User.
          sig { returns(T.nilable(String)) }
          attr_reader :ported_date

          sig { params(ported_date: String).void }
          attr_writer :ported_date

          # Indicates whether or not the requested phone number has been ported. Empty
          # string unless the account is a Permitted NPAC User.
          sig do
            returns(
              T.nilable(
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol
              )
            )
          end
          attr_reader :ported_status

          sig do
            params(
              ported_status:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::OrSymbol
            ).void
          end
          attr_writer :ported_status

          # SPID (Service Provider ID). Empty string unless the account is a Permitted NPAC
          # User.
          sig { returns(T.nilable(String)) }
          attr_reader :spid

          sig { params(spid: String).void }
          attr_writer :spid

          # Service provider name. For Permitted NPAC Users this is the current service
          # provider from NPAC; for other accounts it is derived from LERG data.
          sig { returns(T.nilable(String)) }
          attr_reader :spid_carrier_name

          sig { params(spid_carrier_name: String).void }
          attr_writer :spid_carrier_name

          # Service provider type. Empty string unless the account is a Permitted NPAC User.
          sig { returns(T.nilable(String)) }
          attr_reader :spid_carrier_type

          sig { params(spid_carrier_type: String).void }
          attr_writer :spid_carrier_type

          sig { returns(T.nilable(String)) }
          attr_reader :state

          sig { params(state: String).void }
          attr_writer :state

          # Number portability data for North American (NANP) numbers. Full portability data
          # (the complete LRN, ported status and date, and SPID and alternate SPID details)
          # comes from NPAC and is licensed. It is returned only to accounts approved as
          # Permitted NPAC Users, such as verified PTRS providers. For other accounts, `lrn`
          # is masked after the first six digits (for example, `224570XXXX`),
          # `ported_status`, `ported_date`, `spid`, `spid_carrier_type`, and the `altspid`
          # fields are empty strings, and `line_type` and `spid_carrier_name` are derived
          # from LERG data for the number block rather than from NPAC. Contact support to
          # request Permitted NPAC User access.
          sig do
            params(
              altspid: String,
              altspid_carrier_name: String,
              altspid_carrier_type: String,
              city: String,
              line_type:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::OrSymbol,
              lrn: String,
              ocn: String,
              ported_date: String,
              ported_status:
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::OrSymbol,
              spid: String,
              spid_carrier_name: String,
              spid_carrier_type: String,
              state: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Alternative SPID (Service Provider ID). Often used when a carrier is using a
            # number from another carrier. Empty string unless the account is a Permitted NPAC
            # User.
            altspid: nil,
            # Alternative service provider name. Empty string unless the account is a
            # Permitted NPAC User.
            altspid_carrier_name: nil,
            # Alternative service provider type. Empty string unless the account is a
            # Permitted NPAC User.
            altspid_carrier_type: nil,
            # City name extracted from the locality in the Local Exchange Routing Guide (LERG)
            # database
            city: nil,
            # The line type of the phone number. Uses the same value set as carrier.type; see
            # the API reference for the full list. For Permitted NPAC Users this reflects the
            # number's current service type in NPAC, including ports between wireless and
            # wireline; for other accounts it is derived from the LERG type of the number
            # block and does not reflect ports.
            line_type: nil,
            # Local Routing Number, if assigned to the requested phone number. The full
            # 10-digit LRN is returned only to Permitted NPAC Users; for other accounts it is
            # masked after the first six digits (for example, `224570XXXX`).
            lrn: nil,
            # Operating Company Name (OCN) as per the Local Exchange Routing Guide (LERG)
            # database
            ocn: nil,
            # ISO-formatted date when the requested phone number has been ported. Empty string
            # unless the account is a Permitted NPAC User.
            ported_date: nil,
            # Indicates whether or not the requested phone number has been ported. Empty
            # string unless the account is a Permitted NPAC User.
            ported_status: nil,
            # SPID (Service Provider ID). Empty string unless the account is a Permitted NPAC
            # User.
            spid: nil,
            # Service provider name. For Permitted NPAC Users this is the current service
            # provider from NPAC; for other accounts it is derived from LERG data.
            spid_carrier_name: nil,
            # Service provider type. Empty string unless the account is a Permitted NPAC User.
            spid_carrier_type: nil,
            state: nil
          )
          end

          sig do
            override.returns(
              {
                altspid: String,
                altspid_carrier_name: String,
                altspid_carrier_type: String,
                city: String,
                line_type:
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol,
                lrn: String,
                ocn: String,
                ported_date: String,
                ported_status:
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol,
                spid: String,
                spid_carrier_name: String,
                spid_carrier_type: String,
                state: String
              }
            )
          end
          def to_hash
          end

          # The line type of the phone number. Uses the same value set as carrier.type; see
          # the API reference for the full list. For Permitted NPAC Users this reflects the
          # number's current service type in NPAC, including ports between wireless and
          # wireline; for other accounts it is derived from the LERG type of the number
          # block and does not reflect ports.
          module LineType
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FIXED_LINE =
              T.let(
                :"fixed line",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            MOBILE =
              T.let(
                :mobile,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            VOIP =
              T.let(
                :voip,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            FIXED_LINE_OR_MOBILE =
              T.let(
                :"fixed line or mobile",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            TOLL_FREE =
              T.let(
                :"toll free",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            PREMIUM_RATE =
              T.let(
                :"premium rate",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            SHARED_COST =
              T.let(
                :"shared cost",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            PERSONAL_NUMBER =
              T.let(
                :"personal number",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            PAGER =
              T.let(
                :pager,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            UAN =
              T.let(
                :uan,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            VOICEMAIL =
              T.let(
                :voicemail,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )
            UNKNOWN =
              T.let(
                :unknown,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Indicates whether or not the requested phone number has been ported. Empty
          # string unless the account is a Permitted NPAC User.
          module PortedStatus
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            Y =
              T.let(
                :Y,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol
              )
            N =
              T.let(
                :N,
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol
              )
            EMPTY =
              T.let(
                :"",
                Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus::TaggedSymbol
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
end
