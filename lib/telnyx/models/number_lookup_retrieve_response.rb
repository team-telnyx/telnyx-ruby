# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::NumberLookup#retrieve
    class NumberLookupRetrieveResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data, nil]
      optional :data, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data }

      # @!method initialize(data: nil)
      #   @param data [Telnyx::Models::NumberLookupRetrieveResponse::Data]

      # @see Telnyx::Models::NumberLookupRetrieveResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute caller_identity
        #   Identity information for the phone number's owner — name and postal address plus
        #   additional identity, line, and demographic detail. Populated when
        #   `type=caller-identity` is requested. Person-only fields (name parts,
        #   demographics) are null for a business.
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity, nil]
        optional :caller_identity, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity }

        # @!attribute caller_name
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName, nil]
        optional :caller_name, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName }

        # @!attribute carrier
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier, nil]
        optional :carrier, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier }

        # @!attribute country_code
        #   Region code that matches the specific country calling code
        #
        #   @return [String, nil]
        optional :country_code, String

        # @!attribute enhanced_caller_name
        #   Enhanced caller name for the phone number's owner. Populated when
        #   `type=enhanced-caller-name` is requested.
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName, nil]
        optional :enhanced_caller_name,
                 -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName }

        # @!attribute fraud
        #   Unused
        #
        #   @return [String, nil]
        optional :fraud, String, nil?: true

        # @!attribute national_format
        #   Hyphen-separated national number, preceded by the national destination code
        #   (NDC), with a 0 prefix, if an NDC is found
        #
        #   @return [String, nil]
        optional :national_format, String

        # @!attribute nnid_override
        #   Network number ID (NNID) override for the phone number, when one applies
        #   (available only to accounts enabled for NNID); otherwise null.
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride, nil]
        optional :nnid_override,
                 -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride },
                 nil?: true

        # @!attribute phone_number
        #   E164-formatted phone number
        #
        #   @return [String, nil]
        optional :phone_number, String

        # @!attribute portability
        #   Number portability data for North American (NANP) numbers. Full portability data
        #   (the complete LRN, ported status and date, and SPID and alternate SPID details)
        #   comes from NPAC and is licensed. It is returned only to accounts approved as
        #   Permitted NPAC Users, such as verified PTRS providers. For other accounts, `lrn`
        #   is masked after the first six digits (for example, `224570XXXX`),
        #   `ported_status`, `ported_date`, `spid`, `spid_carrier_type`, and the `altspid`
        #   fields are empty strings, and `line_type` and `spid_carrier_name` are derived
        #   from LERG data for the number block rather than from NPAC. Contact support to
        #   request Permitted NPAC User access.
        #
        #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability, nil]
        optional :portability, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability }

        # @!attribute record_type
        #   Identifies the type of record
        #
        #   @return [String, nil]
        optional :record_type, String

        # @!attribute valid_number
        #   Indicates whether the phone number is valid.
        #
        #   @return [Boolean, nil]
        optional :valid_number, Telnyx::Internal::Type::Boolean

        # @!method initialize(caller_identity: nil, caller_name: nil, carrier: nil, country_code: nil, enhanced_caller_name: nil, fraud: nil, national_format: nil, nnid_override: nil, phone_number: nil, portability: nil, record_type: nil, valid_number: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::NumberLookupRetrieveResponse::Data} for more details.
        #
        #   @param caller_identity [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity] Identity information for the phone number's owner — name and postal address plus
        #
        #   @param caller_name [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName]
        #
        #   @param carrier [Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier]
        #
        #   @param country_code [String] Region code that matches the specific country calling code
        #
        #   @param enhanced_caller_name [Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName] Enhanced caller name for the phone number's owner. Populated when `type=enhanced
        #
        #   @param fraud [String, nil] Unused
        #
        #   @param national_format [String] Hyphen-separated national number, preceded by the national destination code (NDC
        #
        #   @param nnid_override [Telnyx::Models::NumberLookupRetrieveResponse::Data::NnidOverride, nil] Network number ID (NNID) override for the phone number, when one applies (availa
        #
        #   @param phone_number [String] E164-formatted phone number
        #
        #   @param portability [Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability] Number portability data for North American (NANP) numbers. Full portability data
        #
        #   @param record_type [String] Identifies the type of record
        #
        #   @param valid_number [Boolean] Indicates whether the phone number is valid.

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#caller_identity
        class CallerIdentity < Telnyx::Internal::Type::BaseModel
          # @!attribute address
          #   Postal address associated with the phone number's owner.
          #
          #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address, nil]
          optional :address, -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address }

          # @!attribute alternate_names
          #   Other names associated with the owner, de-duplicated. Null when not available.
          #
          #   @return [Array<String>, nil]
          optional :alternate_names, Telnyx::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute carrier
          #   The identity data source's view of the carrier. May differ from the LRN-derived
          #   carrier data. Null when not available.
          #
          #   @return [String, nil]
          optional :carrier, String, nil?: true

          # @!attribute confidence_score
          #   How strongly the phone number is linked to the returned name, on a scale of 50
          #   to 90 (higher means more supporting signals). Reflects signal strength, not
          #   probability: 70 indicates stronger, more consistent evidence than 60, not a 70%
          #   chance of being correct. As a guide, 70+ is high confidence, 60 moderate, and 50
          #   limited. Below 50 no name is returned, so scores under 50 are never present.
          #
          #   @return [Float, nil]
          optional :confidence_score, Float, nil?: true

          # @!attribute country_calling_code
          #   The number's country calling (dial) code. Null when not available.
          #
          #   @return [String, nil]
          optional :country_calling_code, String, nil?: true

          # @!attribute demographics
          #   Demographic detail for a person owner. Present on a successful lookup; its
          #   fields are null for a business.
          #
          #   @return [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics, nil]
          optional :demographics,
                   -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics },
                   nil?: true

          # @!attribute entity_linked_since
          #   Approximate date the owner was first associated with this phone number, if
          #   available. Null when not available.
          #
          #   @return [String, nil]
          optional :entity_linked_since, String, nil?: true

          # @!attribute entity_type
          #   Whether the number's owner is a `person` or a `business`. Null when not
          #   available.
          #
          #   @return [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType, nil]
          optional :entity_type,
                   enum: -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType },
                   nil?: true

          # @!attribute error_code
          #   A lookup-specific error code if the identity could not be resolved; otherwise
          #   null.
          #
          #   @return [String, nil]
          optional :error_code, String, nil?: true

          # @!attribute first_name
          #   Owner's first name. Returned for a person; null for a business.
          #
          #   @return [String, nil]
          optional :first_name, String, nil?: true

          # @!attribute industry
          #   Industries associated with a business owner. Empty array when none; null on a
          #   failed lookup.
          #
          #   @return [Array<String>, nil]
          optional :industry, Telnyx::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute is_commercial
          #   Whether the line is commercial (a business indicator). Null when not available.
          #
          #   @return [Boolean, nil]
          optional :is_commercial, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute is_prepaid
          #   Whether the line is prepaid. Null when not available.
          #
          #   @return [Boolean, nil]
          optional :is_prepaid, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute is_valid
          #   The identity data source's view of whether the number is valid. May differ from
          #   the top-level `valid_number`, which comes from LRN data. Null when not
          #   available.
          #
          #   @return [Boolean, nil]
          optional :is_valid, Telnyx::Internal::Type::Boolean, nil?: true

          # @!attribute last_name
          #   Owner's last name. Returned for a person; null for a business.
          #
          #   @return [String, nil]
          optional :last_name, String, nil?: true

          # @!attribute line_type
          #   The identity data source's view of the line type, at finer granularity than
          #   `portability.line_type`. May disagree with `portability.*`, which comes from LRN
          #   data. Null when not available.
          #
          #   @return [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType, nil]
          optional :line_type,
                   enum: -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType },
                   nil?: true

          # @!attribute middle_name
          #   Owner's middle name. Returned for a person; null for a business.
          #
          #   @return [String, nil]
          optional :middle_name, String, nil?: true

          # @!attribute name
          #   The name associated with the phone number.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!attribute phone_number
          #   The looked-up phone number, echoed back for request/response verification.
          #
          #   @return [String, nil]
          optional :phone_number, String, nil?: true

          # @!attribute warnings
          #   Warnings about the request, as Telnyx-owned codes. Null or empty when there are
          #   none.
          #
          #   @return [Array<Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning>, nil]
          optional :warnings,
                   -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning] },
                   nil?: true

          # @!method initialize(address: nil, alternate_names: nil, carrier: nil, confidence_score: nil, country_calling_code: nil, demographics: nil, entity_linked_since: nil, entity_type: nil, error_code: nil, first_name: nil, industry: nil, is_commercial: nil, is_prepaid: nil, is_valid: nil, last_name: nil, line_type: nil, middle_name: nil, name: nil, phone_number: nil, warnings: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity} for more
          #   details.
          #
          #   Identity information for the phone number's owner — name and postal address plus
          #   additional identity, line, and demographic detail. Populated when
          #   `type=caller-identity` is requested. Person-only fields (name parts,
          #   demographics) are null for a business.
          #
          #   @param address [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address] Postal address associated with the phone number's owner.
          #
          #   @param alternate_names [Array<String>, nil] Other names associated with the owner, de-duplicated. Null when not available.
          #
          #   @param carrier [String, nil] The identity data source's view of the carrier. May differ from the LRN-derived
          #
          #   @param confidence_score [Float, nil] How strongly the phone number is linked to the returned name, on a scale of 50 t
          #
          #   @param country_calling_code [String, nil] The number's country calling (dial) code. Null when not available.
          #
          #   @param demographics [Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics, nil] Demographic detail for a person owner. Present on a successful lookup; its field
          #
          #   @param entity_linked_since [String, nil] Approximate date the owner was first associated with this phone number, if avail
          #
          #   @param entity_type [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::EntityType, nil] Whether the number's owner is a `person` or a `business`. Null when not availabl
          #
          #   @param error_code [String, nil] A lookup-specific error code if the identity could not be resolved; otherwise nu
          #
          #   @param first_name [String, nil] Owner's first name. Returned for a person; null for a business.
          #
          #   @param industry [Array<String>, nil] Industries associated with a business owner. Empty array when none; null on a fa
          #
          #   @param is_commercial [Boolean, nil] Whether the line is commercial (a business indicator). Null when not available.
          #
          #   @param is_prepaid [Boolean, nil] Whether the line is prepaid. Null when not available.
          #
          #   @param is_valid [Boolean, nil] The identity data source's view of whether the number is valid. May differ from
          #
          #   @param last_name [String, nil] Owner's last name. Returned for a person; null for a business.
          #
          #   @param line_type [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::LineType, nil] The identity data source's view of the line type, at finer granularity than `por
          #
          #   @param middle_name [String, nil] Owner's middle name. Returned for a person; null for a business.
          #
          #   @param name [String, nil] The name associated with the phone number.
          #
          #   @param phone_number [String, nil] The looked-up phone number, echoed back for request/response verification.
          #
          #   @param warnings [Array<Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Warning>, nil] Warnings about the request, as Telnyx-owned codes. Null or empty when there are

          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity#address
          class Address < Telnyx::Internal::Type::BaseModel
            # @!attribute city
            #   City.
            #
            #   @return [String, nil]
            optional :city, String, nil?: true

            # @!attribute country_code
            #   Two-letter ISO 3166-1 country code.
            #
            #   @return [String, nil]
            optional :country_code, String, nil?: true

            # @!attribute delivery_point
            #   Delivery-point classification of the address, for example `SingleUnit`,
            #   `MultiUnit`, `POBox`, or `PartialAddress`. Null when not available.
            #
            #   @return [String, nil]
            optional :delivery_point, String, nil?: true

            # @!attribute entity_linked_since
            #   Approximate date the owner was first associated with this address, if available.
            #   Null when not available.
            #
            #   @return [String, nil]
            optional :entity_linked_since, String, nil?: true

            # @!attribute is_active
            #   Whether the address is currently active for the owner. Null when not available.
            #
            #   @return [Boolean, nil]
            optional :is_active, Telnyx::Internal::Type::Boolean, nil?: true

            # @!attribute location_type
            #   Classification of the address, for example `Address` or `ZipPlus4`. Null when
            #   not available.
            #
            #   @return [String, nil]
            optional :location_type, String, nil?: true

            # @!attribute postal_code
            #   Postal or ZIP code.
            #
            #   @return [String, nil]
            optional :postal_code, String, nil?: true

            # @!attribute state_code
            #   Two-letter state or province code.
            #
            #   @return [String, nil]
            optional :state_code, String, nil?: true

            # @!attribute street_line_1
            #   First line of the street address.
            #
            #   @return [String, nil]
            optional :street_line_1, String, nil?: true

            # @!attribute street_line_2
            #   Second line of the street address, if any.
            #
            #   @return [String, nil]
            optional :street_line_2, String, nil?: true

            # @!attribute zip4
            #   ZIP+4 extension, if available.
            #
            #   @return [String, nil]
            optional :zip4, String, nil?: true

            # @!method initialize(city: nil, country_code: nil, delivery_point: nil, entity_linked_since: nil, is_active: nil, location_type: nil, postal_code: nil, state_code: nil, street_line_1: nil, street_line_2: nil, zip4: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Address}
            #   for more details.
            #
            #   Postal address associated with the phone number's owner.
            #
            #   @param city [String, nil] City.
            #
            #   @param country_code [String, nil] Two-letter ISO 3166-1 country code.
            #
            #   @param delivery_point [String, nil] Delivery-point classification of the address, for example `SingleUnit`, `MultiUn
            #
            #   @param entity_linked_since [String, nil] Approximate date the owner was first associated with this address, if available.
            #
            #   @param is_active [Boolean, nil] Whether the address is currently active for the owner. Null when not available.
            #
            #   @param location_type [String, nil] Classification of the address, for example `Address` or `ZipPlus4`. Null when no
            #
            #   @param postal_code [String, nil] Postal or ZIP code.
            #
            #   @param state_code [String, nil] Two-letter state or province code.
            #
            #   @param street_line_1 [String, nil] First line of the street address.
            #
            #   @param street_line_2 [String, nil] Second line of the street address, if any.
            #
            #   @param zip4 [String, nil] ZIP+4 extension, if available.
          end

          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity#demographics
          class Demographics < Telnyx::Internal::Type::BaseModel
            # @!attribute age_range
            #   Owner's approximate age range. Null for a business or when not available.
            #
            #   @return [String, nil]
            optional :age_range, String, nil?: true

            # @!attribute gender
            #   Owner's gender as provided by the identity data source. Null for a business or
            #   when not available.
            #
            #   @return [String, nil]
            optional :gender, String, nil?: true

            # @!method initialize(age_range: nil, gender: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity::Demographics}
            #   for more details.
            #
            #   Demographic detail for a person owner. Present on a successful lookup; its
            #   fields are null for a business.
            #
            #   @param age_range [String, nil] Owner's approximate age range. Null for a business or when not available.
            #
            #   @param gender [String, nil] Owner's gender as provided by the identity data source. Null for a business or w
          end

          # Whether the number's owner is a `person` or a `business`. Null when not
          # available.
          #
          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity#entity_type
          module EntityType
            extend Telnyx::Internal::Type::Enum

            PERSON = :person
            BUSINESS = :business

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The identity data source's view of the line type, at finer granularity than
          # `portability.line_type`. May disagree with `portability.*`, which comes from LRN
          # data. Null when not available.
          #
          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerIdentity#line_type
          module LineType
            extend Telnyx::Internal::Type::Enum

            LANDLINE = :landline
            MOBILE = :mobile
            FIXED_VOIP = :fixed_voip
            NON_FIXED_VOIP = :non_fixed_voip
            PREMIUM = :premium
            TOLL_FREE = :toll_free
            VOICEMAIL = :voicemail
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Warning
            extend Telnyx::Internal::Type::Enum

            INVALID_INPUT = :invalid_input
            MISSING_INPUT = :missing_input
            INTERNATIONAL_NOT_AUTHORIZED = :international_not_authorized
            NOT_AVAILABLE = :not_available

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#caller_name
        class CallerName < Telnyx::Internal::Type::BaseModel
          # @!attribute caller_name
          #   The name of the requested phone number's owner as per the CNAM database
          #
          #   @return [String, nil]
          optional :caller_name, String

          # @!attribute error_code
          #   A caller-name lookup specific error code, expressed as a stringified 5-digit
          #   integer
          #
          #   @return [String, nil]
          optional :error_code, String

          # @!method initialize(caller_name: nil, error_code: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::CallerName} for more
          #   details.
          #
          #   @param caller_name [String] The name of the requested phone number's owner as per the CNAM database
          #
          #   @param error_code [String] A caller-name lookup specific error code, expressed as a stringified 5-digit int
        end

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#carrier
        class Carrier < Telnyx::Internal::Type::BaseModel
          # @!attribute error_code
          #   Unused
          #
          #   @return [String, nil]
          optional :error_code, String, nil?: true

          # @!attribute mobile_country_code
          #   Region code that matches the specific country calling code if the requested
          #   phone number type is mobile
          #
          #   @return [String, nil]
          optional :mobile_country_code, String

          # @!attribute mobile_network_code
          #   National destination code (NDC), with a 0 prefix, if an NDC is found and the
          #   requested phone number type is mobile
          #
          #   @return [String, nil]
          optional :mobile_network_code, String

          # @!attribute name
          #   SPID (Service Provider ID) name, if the requested phone number has been ported;
          #   otherwise, the name of carrier who owns the phone number block
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute normalized_carrier
          #   If known to Telnyx and applicable, the primary network carrier.
          #
          #   @return [String, nil]
          optional :normalized_carrier, String

          # @!attribute type
          #   A phone number type that identifies the type of service associated with the
          #   requested phone number
          #
          #   @return [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type, nil]
          optional :type, enum: -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type }

          # @!method initialize(error_code: nil, mobile_country_code: nil, mobile_network_code: nil, name: nil, normalized_carrier: nil, type: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier} for more details.
          #
          #   @param error_code [String, nil] Unused
          #
          #   @param mobile_country_code [String] Region code that matches the specific country calling code if the requested phon
          #
          #   @param mobile_network_code [String] National destination code (NDC), with a 0 prefix, if an NDC is found and the req
          #
          #   @param name [String] SPID (Service Provider ID) name, if the requested phone number has been ported;
          #
          #   @param normalized_carrier [String] If known to Telnyx and applicable, the primary network carrier.
          #
          #   @param type [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier::Type] A phone number type that identifies the type of service associated with the requ

          # A phone number type that identifies the type of service associated with the
          # requested phone number
          #
          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::Carrier#type
          module Type
            extend Telnyx::Internal::Type::Enum

            FIXED_LINE = :"fixed line"
            MOBILE = :mobile
            VOIP = :voip
            FIXED_LINE_OR_MOBILE = :"fixed line or mobile"
            TOLL_FREE = :"toll free"
            PREMIUM_RATE = :"premium rate"
            SHARED_COST = :"shared cost"
            PERSONAL_NUMBER = :"personal number"
            PAGER = :pager
            UAN = :uan
            VOICEMAIL = :voicemail
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#enhanced_caller_name
        class EnhancedCallerName < Telnyx::Internal::Type::BaseModel
          # @!attribute caller_name
          #   The name associated with the phone number.
          #
          #   @return [String, nil]
          optional :caller_name, String, nil?: true

          # @!attribute entity_type
          #   The entity type of the phone number's owner, from the enhanced caller name data
          #   source — `Person` or `Business`. Null when not available.
          #
          #   @return [String, nil]
          optional :entity_type, String, nil?: true

          # @!attribute error_code
          #   A lookup-specific error code if the enhanced caller name could not be resolved;
          #   otherwise null.
          #
          #   @return [String, nil]
          optional :error_code, String, nil?: true

          # @!method initialize(caller_name: nil, entity_type: nil, error_code: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::EnhancedCallerName} for
          #   more details.
          #
          #   Enhanced caller name for the phone number's owner. Populated when
          #   `type=enhanced-caller-name` is requested.
          #
          #   @param caller_name [String, nil] The name associated with the phone number.
          #
          #   @param entity_type [String, nil] The entity type of the phone number's owner, from the enhanced caller name data
          #
          #   @param error_code [String, nil] A lookup-specific error code if the enhanced caller name could not be resolved;
        end

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#nnid_override
        class NnidOverride < Telnyx::Internal::Type::BaseModel
          # @!attribute name
          #   Name associated with the NNID.
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute nnid
          #   The network number ID.
          #
          #   @return [String, nil]
          optional :nnid, String

          # @!attribute type
          #   The NNID type.
          #
          #   @return [String, nil]
          optional :type, String

          # @!method initialize(name: nil, nnid: nil, type: nil)
          #   Network number ID (NNID) override for the phone number, when one applies
          #   (available only to accounts enabled for NNID); otherwise null.
          #
          #   @param name [String] Name associated with the NNID.
          #
          #   @param nnid [String] The network number ID.
          #
          #   @param type [String] The NNID type.
        end

        # @see Telnyx::Models::NumberLookupRetrieveResponse::Data#portability
        class Portability < Telnyx::Internal::Type::BaseModel
          # @!attribute altspid
          #   Alternative SPID (Service Provider ID). Often used when a carrier is using a
          #   number from another carrier. Empty string unless the account is a Permitted NPAC
          #   User.
          #
          #   @return [String, nil]
          optional :altspid, String

          # @!attribute altspid_carrier_name
          #   Alternative service provider name. Empty string unless the account is a
          #   Permitted NPAC User.
          #
          #   @return [String, nil]
          optional :altspid_carrier_name, String

          # @!attribute altspid_carrier_type
          #   Alternative service provider type. Empty string unless the account is a
          #   Permitted NPAC User.
          #
          #   @return [String, nil]
          optional :altspid_carrier_type, String

          # @!attribute city
          #   City name extracted from the locality in the Local Exchange Routing Guide (LERG)
          #   database
          #
          #   @return [String, nil]
          optional :city, String

          # @!attribute line_type
          #   The line type of the phone number. Uses the same value set as carrier.type; see
          #   the API reference for the full list. For Permitted NPAC Users this reflects the
          #   number's current service type in NPAC, including ports between wireless and
          #   wireline; for other accounts it is derived from the LERG type of the number
          #   block and does not reflect ports.
          #
          #   @return [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType, nil]
          optional :line_type,
                   enum: -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType }

          # @!attribute lrn
          #   Local Routing Number, if assigned to the requested phone number. The full
          #   10-digit LRN is returned only to Permitted NPAC Users; for other accounts it is
          #   masked after the first six digits (for example, `224570XXXX`).
          #
          #   @return [String, nil]
          optional :lrn, String

          # @!attribute ocn
          #   Operating Company Name (OCN) as per the Local Exchange Routing Guide (LERG)
          #   database
          #
          #   @return [String, nil]
          optional :ocn, String

          # @!attribute ported_date
          #   ISO-formatted date when the requested phone number has been ported. Empty string
          #   unless the account is a Permitted NPAC User.
          #
          #   @return [String, nil]
          optional :ported_date, String

          # @!attribute ported_status
          #   Indicates whether or not the requested phone number has been ported. Empty
          #   string unless the account is a Permitted NPAC User.
          #
          #   @return [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus, nil]
          optional :ported_status,
                   enum: -> { Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus }

          # @!attribute spid
          #   SPID (Service Provider ID). Empty string unless the account is a Permitted NPAC
          #   User.
          #
          #   @return [String, nil]
          optional :spid, String

          # @!attribute spid_carrier_name
          #   Service provider name. For Permitted NPAC Users this is the current service
          #   provider from NPAC; for other accounts it is derived from LERG data.
          #
          #   @return [String, nil]
          optional :spid_carrier_name, String

          # @!attribute spid_carrier_type
          #   Service provider type. Empty string unless the account is a Permitted NPAC User.
          #
          #   @return [String, nil]
          optional :spid_carrier_type, String

          # @!attribute state
          #
          #   @return [String, nil]
          optional :state, String

          # @!method initialize(altspid: nil, altspid_carrier_name: nil, altspid_carrier_type: nil, city: nil, line_type: nil, lrn: nil, ocn: nil, ported_date: nil, ported_status: nil, spid: nil, spid_carrier_name: nil, spid_carrier_type: nil, state: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability} for more
          #   details.
          #
          #   Number portability data for North American (NANP) numbers. Full portability data
          #   (the complete LRN, ported status and date, and SPID and alternate SPID details)
          #   comes from NPAC and is licensed. It is returned only to accounts approved as
          #   Permitted NPAC Users, such as verified PTRS providers. For other accounts, `lrn`
          #   is masked after the first six digits (for example, `224570XXXX`),
          #   `ported_status`, `ported_date`, `spid`, `spid_carrier_type`, and the `altspid`
          #   fields are empty strings, and `line_type` and `spid_carrier_name` are derived
          #   from LERG data for the number block rather than from NPAC. Contact support to
          #   request Permitted NPAC User access.
          #
          #   @param altspid [String] Alternative SPID (Service Provider ID). Often used when a carrier is using a num
          #
          #   @param altspid_carrier_name [String] Alternative service provider name. Empty string unless the account is a Permitte
          #
          #   @param altspid_carrier_type [String] Alternative service provider type. Empty string unless the account is a Permitte
          #
          #   @param city [String] City name extracted from the locality in the Local Exchange Routing Guide (LERG)
          #
          #   @param line_type [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::LineType] The line type of the phone number. Uses the same value set as carrier.type; see
          #
          #   @param lrn [String] Local Routing Number, if assigned to the requested phone number. The full 10-dig
          #
          #   @param ocn [String] Operating Company Name (OCN) as per the Local Exchange Routing Guide (LERG) data
          #
          #   @param ported_date [String] ISO-formatted date when the requested phone number has been ported. Empty string
          #
          #   @param ported_status [Symbol, Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability::PortedStatus] Indicates whether or not the requested phone number has been ported. Empty strin
          #
          #   @param spid [String] SPID (Service Provider ID). Empty string unless the account is a Permitted NPAC
          #
          #   @param spid_carrier_name [String] Service provider name. For Permitted NPAC Users this is the current service prov
          #
          #   @param spid_carrier_type [String] Service provider type. Empty string unless the account is a Permitted NPAC User.
          #
          #   @param state [String]

          # The line type of the phone number. Uses the same value set as carrier.type; see
          # the API reference for the full list. For Permitted NPAC Users this reflects the
          # number's current service type in NPAC, including ports between wireless and
          # wireline; for other accounts it is derived from the LERG type of the number
          # block and does not reflect ports.
          #
          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability#line_type
          module LineType
            extend Telnyx::Internal::Type::Enum

            FIXED_LINE = :"fixed line"
            MOBILE = :mobile
            VOIP = :voip
            FIXED_LINE_OR_MOBILE = :"fixed line or mobile"
            TOLL_FREE = :"toll free"
            PREMIUM_RATE = :"premium rate"
            SHARED_COST = :"shared cost"
            PERSONAL_NUMBER = :"personal number"
            PAGER = :pager
            UAN = :uan
            VOICEMAIL = :voicemail
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Indicates whether or not the requested phone number has been ported. Empty
          # string unless the account is a Permitted NPAC User.
          #
          # @see Telnyx::Models::NumberLookupRetrieveResponse::Data::Portability#ported_status
          module PortedStatus
            extend Telnyx::Internal::Type::Enum

            Y = :Y
            N = :N
            EMPTY = :""

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
