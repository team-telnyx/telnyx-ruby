# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AvailablePhoneNumbers#list
    class AvailablePhoneNumberListParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute filter
      #   Consolidated filter parameter (deepObject style). Originally:
      #   filter[phone_number], filter[locality], filter[administrative_area],
      #   filter[country_code], filter[national_destination_code], filter[rate_center],
      #   filter[phone_number_type], filter[features], filter[limit], filter[best_effort],
      #   filter[quickship], filter[reservable], filter[exclude_held_numbers]
      #
      #   @return [Telnyx::Models::AvailablePhoneNumberListParams::Filter, nil]
      optional :filter, -> { Telnyx::AvailablePhoneNumberListParams::Filter }

      # @!method initialize(filter: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::AvailablePhoneNumberListParams} for more details.
      #
      #   @param filter [Telnyx::Models::AvailablePhoneNumberListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[phone_numbe
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      class Filter < Telnyx::Internal::Type::BaseModel
        # @!attribute administrative_area
        #   Find numbers in a particular US state or CA province.
        #
        #   @return [String, nil]
        optional :administrative_area, String

        # @!attribute aged_numbers
        #   When true, filters available warehouse inventory to numbers whose modified_on
        #   timestamp is at least 120 days old. Reserved or held numbers are not subject to
        #   this age condition; behavior for other inventory providers may differ.
        #
        #   @return [Boolean, nil]
        optional :aged_numbers, Telnyx::Internal::Type::Boolean

        # @!attribute best_effort
        #   Filter to determine if best effort results should be included. Only available in
        #   USA/CANADA.
        #
        #   @return [Boolean, nil]
        optional :best_effort, Telnyx::Internal::Type::Boolean

        # @!attribute consecutive
        #   Return consecutive blocks of available numbers. Determines the block size for
        #   consecutive number search.
        #
        #   @return [Integer, nil]
        optional :consecutive, Integer

        # @!attribute country_code
        #   Filter phone numbers by country.
        #
        #   @return [String, nil]
        optional :country_code, String

        # @!attribute exclude_held_numbers
        #   Filter to exclude phone numbers that are currently on hold/reserved for your
        #   account.
        #
        #   @return [Boolean, nil]
        optional :exclude_held_numbers, Telnyx::Internal::Type::Boolean

        # @!attribute exclude_prev_owned_numbers
        #   When true, excludes numbers previously owned by the account.
        #
        #   @return [Boolean, nil]
        optional :exclude_prev_owned_numbers, Telnyx::Internal::Type::Boolean

        # @!attribute features
        #   Filter phone numbers with specific features.
        #
        #   @return [Array<Symbol, Telnyx::Models::AvailablePhoneNumberListParams::Filter::Feature>, nil]
        optional :features,
                 -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::AvailablePhoneNumberListParams::Filter::Feature] }

        # @!attribute international_sms_capable
        #   Filter to numbers that support international SMS.
        #
        #   @return [Boolean, nil]
        optional :international_sms_capable, Telnyx::Internal::Type::Boolean

        # @!attribute limit
        #   Limits the number of results. Defaults to 50. Values above the normal limit of
        #   500 are clamped; account-specific limits may differ.
        #
        #   @return [Integer, nil]
        optional :limit, Integer

        # @!attribute locality
        #   Filter phone numbers by city.
        #
        #   @return [String, nil]
        optional :locality, String

        # @!attribute national_destination_code
        #   Filter by the national destination code (area code) of the number. Accepts a
        #   single value, a comma-separated list, or repeated parameters.
        #
        #   @return [Array<String>, nil]
        optional :national_destination_code, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute only_reserved_numbers
        #   When true, returns only numbers currently reserved for the account.
        #
        #   @return [Boolean, nil]
        optional :only_reserved_numbers, Telnyx::Internal::Type::Boolean

        # @!attribute phone_number
        #   Filter phone numbers by pattern matching.
        #
        #   @return [Telnyx::Models::AvailablePhoneNumberListParams::Filter::PhoneNumber, nil]
        optional :phone_number, -> { Telnyx::AvailablePhoneNumberListParams::Filter::PhoneNumber }

        # @!attribute phone_number_type
        #   Filter phone numbers by number type.
        #
        #   @return [Symbol, Telnyx::Models::AvailablePhoneNumberListParams::Filter::PhoneNumberType, nil]
        optional :phone_number_type, enum: -> { Telnyx::AvailablePhoneNumberListParams::Filter::PhoneNumberType }

        # @!attribute quickship
        #   Filter to exclude phone numbers that need additional time after to purchase to
        #   activate. Only applicable for +1 toll_free numbers.
        #
        #   @return [Boolean, nil]
        optional :quickship, Telnyx::Internal::Type::Boolean

        # @!attribute rate_center
        #   Filter phone numbers by rate center. This filter is only applicable to USA and
        #   Canada numbers.
        #
        #   @return [String, nil]
        optional :rate_center, String

        # @!attribute reservable
        #   Filter to ensure only numbers that can be reserved are included in the results.
        #
        #   @return [Boolean, nil]
        optional :reservable, Telnyx::Internal::Type::Boolean

        # @!attribute telnyx_bundle
        #   When true, filters for numbers eligible for a Telnyx bundle, not numbers already
        #   assigned to a bundle.
        #
        #   @return [Boolean, nil]
        optional :telnyx_bundle, Telnyx::Internal::Type::Boolean

        # @!method initialize(administrative_area: nil, aged_numbers: nil, best_effort: nil, consecutive: nil, country_code: nil, exclude_held_numbers: nil, exclude_prev_owned_numbers: nil, features: nil, international_sms_capable: nil, limit: nil, locality: nil, national_destination_code: nil, only_reserved_numbers: nil, phone_number: nil, phone_number_type: nil, quickship: nil, rate_center: nil, reservable: nil, telnyx_bundle: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AvailablePhoneNumberListParams::Filter} for more details.
        #
        #   Consolidated filter parameter (deepObject style). Originally:
        #   filter[phone_number], filter[locality], filter[administrative_area],
        #   filter[country_code], filter[national_destination_code], filter[rate_center],
        #   filter[phone_number_type], filter[features], filter[limit], filter[best_effort],
        #   filter[quickship], filter[reservable], filter[exclude_held_numbers]
        #
        #   @param administrative_area [String] Find numbers in a particular US state or CA province.
        #
        #   @param aged_numbers [Boolean] When true, filters available warehouse inventory to numbers whose modified_on ti
        #
        #   @param best_effort [Boolean] Filter to determine if best effort results should be included. Only available in
        #
        #   @param consecutive [Integer] Return consecutive blocks of available numbers. Determines the block size for co
        #
        #   @param country_code [String] Filter phone numbers by country.
        #
        #   @param exclude_held_numbers [Boolean] Filter to exclude phone numbers that are currently on hold/reserved for your acc
        #
        #   @param exclude_prev_owned_numbers [Boolean] When true, excludes numbers previously owned by the account.
        #
        #   @param features [Array<Symbol, Telnyx::Models::AvailablePhoneNumberListParams::Filter::Feature>] Filter phone numbers with specific features.
        #
        #   @param international_sms_capable [Boolean] Filter to numbers that support international SMS.
        #
        #   @param limit [Integer] Limits the number of results. Defaults to 50. Values above the normal limit of 5
        #
        #   @param locality [String] Filter phone numbers by city.
        #
        #   @param national_destination_code [Array<String>] Filter by the national destination code (area code) of the number. Accepts a sin
        #
        #   @param only_reserved_numbers [Boolean] When true, returns only numbers currently reserved for the account.
        #
        #   @param phone_number [Telnyx::Models::AvailablePhoneNumberListParams::Filter::PhoneNumber] Filter phone numbers by pattern matching.
        #
        #   @param phone_number_type [Symbol, Telnyx::Models::AvailablePhoneNumberListParams::Filter::PhoneNumberType] Filter phone numbers by number type.
        #
        #   @param quickship [Boolean] Filter to exclude phone numbers that need additional time after to purchase to a
        #
        #   @param rate_center [String] Filter phone numbers by rate center. This filter is only applicable to USA and C
        #
        #   @param reservable [Boolean] Filter to ensure only numbers that can be reserved are included in the results.
        #
        #   @param telnyx_bundle [Boolean] When true, filters for numbers eligible for a Telnyx bundle, not numbers already

        module Feature
          extend Telnyx::Internal::Type::Enum

          SMS = :sms
          MMS = :mms
          VOICE = :voice
          FAX = :fax
          EMERGENCY = :emergency
          HD_VOICE = :hd_voice
          INTERNATIONAL_SMS = :international_sms
          LOCAL_CALLING = :local_calling
          SMS_IN = :sms_in
          SMS_OUT = :sms_out

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::AvailablePhoneNumberListParams::Filter#phone_number
        class PhoneNumber < Telnyx::Internal::Type::BaseModel
          # @!attribute contains
          #   Filter numbers containing a pattern (excludes NDC if used with
          #   `national_destination_code` filter).
          #
          #   @return [String, nil]
          optional :contains, String

          # @!attribute ends_with
          #   Filter numbers ending with a pattern (excludes NDC if used with
          #   `national_destination_code` filter).
          #
          #   @return [String, nil]
          optional :ends_with, String

          # @!attribute starts_with
          #   Filter numbers starting with a pattern (excludes NDC if used with
          #   `national_destination_code` filter).
          #
          #   @return [String, nil]
          optional :starts_with, String

          # @!method initialize(contains: nil, ends_with: nil, starts_with: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AvailablePhoneNumberListParams::Filter::PhoneNumber} for more
          #   details.
          #
          #   Filter phone numbers by pattern matching.
          #
          #   @param contains [String] Filter numbers containing a pattern (excludes NDC if used with `national_destina
          #
          #   @param ends_with [String] Filter numbers ending with a pattern (excludes NDC if used with `national_destin
          #
          #   @param starts_with [String] Filter numbers starting with a pattern (excludes NDC if used with `national_dest
        end

        # Filter phone numbers by number type.
        #
        # @see Telnyx::Models::AvailablePhoneNumberListParams::Filter#phone_number_type
        module PhoneNumberType
          extend Telnyx::Internal::Type::Enum

          LOCAL = :local
          TOLL_FREE = :toll_free
          MOBILE = :mobile
          NATIONAL = :national
          SHARED_COST = :shared_cost

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
