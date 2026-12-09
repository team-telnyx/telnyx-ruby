# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::PhoneNumbers#list
    class PhoneNumberListParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute filter
      #   Consolidated filter parameter (deepObject style). Originally: filter[tag],
      #   filter[phone_number], filter[status], filter[country_iso_alpha2],
      #   filter[connection_id], filter[voice.connection_name],
      #   filter[voice.usage_payment_method], filter[billing_group_id],
      #   filter[emergency_address_id], filter[customer_reference], filter[number_type],
      #   filter[source]
      #
      #   @return [Telnyx::Models::PhoneNumberListParams::Filter, nil]
      optional :filter, -> { Telnyx::PhoneNumberListParams::Filter }

      # @!attribute handle_messaging_profile_error
      #   Although it is an infrequent occurrence, due to the highly distributed nature of
      #   the Telnyx platform, it is possible that there will be an issue when loading in
      #   Messaging Profile information. As such, when this parameter is set to `true` and
      #   an error in fetching this information occurs, messaging profile related fields
      #   will be omitted in the response and an error message will be included instead of
      #   returning a 503 error.
      #
      #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::HandleMessagingProfileError, nil]
      optional :handle_messaging_profile_error,
               enum: -> { Telnyx::PhoneNumberListParams::HandleMessagingProfileError }

      # @!attribute page_number
      #
      #   @return [Integer, nil]
      optional :page_number, Integer

      # @!attribute page_size
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute sort
      #   Specifies the sort order for results. If not given, results are sorted by
      #   created_at in descending order.
      #
      #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Sort, nil]
      optional :sort, enum: -> { Telnyx::PhoneNumberListParams::Sort }

      # @!method initialize(filter: nil, handle_messaging_profile_error: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::PhoneNumberListParams} for more details.
      #
      #   @param filter [Telnyx::Models::PhoneNumberListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[tag], filte
      #
      #   @param handle_messaging_profile_error [Symbol, Telnyx::Models::PhoneNumberListParams::HandleMessagingProfileError] Although it is an infrequent occurrence, due to the highly distributed nature of
      #
      #   @param page_number [Integer]
      #
      #   @param page_size [Integer]
      #
      #   @param sort [Symbol, Telnyx::Models::PhoneNumberListParams::Sort] Specifies the sort order for results. If not given, results are sorted by create
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      class Filter < Telnyx::Internal::Type::BaseModel
        # @!attribute all_numbers
        #   This parameter has no effect. It does not include deleted or ported-out numbers.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::AllNumbers, nil]
        optional :all_numbers, enum: -> { Telnyx::PhoneNumberListParams::Filter::AllNumbers }

        # @!attribute billing_group_id
        #   Filter by the billing_group_id associated with phone numbers. To filter to only
        #   phone numbers that have no billing group associated them, set the value of this
        #   filter to the string 'null'.
        #
        #   @return [String, nil]
        optional :billing_group_id, String

        # @!attribute bundle_id
        #   Filter by the bundle the phone number is assigned to.
        #
        #   @return [String, nil]
        optional :bundle_id, String

        # @!attribute connection_id
        #   Filter by connection_id.
        #
        #   @return [String, nil]
        optional :connection_id, String

        # @!attribute country_iso_alpha2
        #   Filter by phone number country ISO alpha-2 code. Can be a single value or an
        #   array of values.
        #
        #   @return [String, Array<String>, nil]
        optional :country_iso_alpha2, union: -> { Telnyx::PhoneNumberListParams::Filter::CountryISOAlpha2 }

        # @!attribute customer_reference
        #   Filter numbers via the customer_reference set.
        #
        #   @return [String, nil]
        optional :customer_reference, String

        # @!attribute emergency_address_id
        #   Filter by the emergency_address_id associated with phone numbers. To filter only
        #   phone numbers that have no emergency address associated with them, set the value
        #   of this filter to the string 'null'.
        #
        #   @return [String, nil]
        optional :emergency_address_id, String

        # @!attribute emergency_status
        #   Filter by emergency status using a scalar value (filter[emergency_status]) or
        #   nested equality (filter[emergency_status][eq]).
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::EmergencyStatusValue, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators, nil]
        optional :emergency_status, union: -> { Telnyx::PhoneNumberListParams::Filter::EmergencyStatus }

        # @!attribute has_bundle
        #   If "true", return only numbers assigned to a bundle. If "false", only numbers
        #   without a bundle.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::HasBundle, nil]
        optional :has_bundle, enum: -> { Telnyx::PhoneNumberListParams::Filter::HasBundle }

        # @!attribute inbound_call_interception_enabled
        #   If "true", return only numbers with inbound call interception configured. If
        #   "false", only numbers without.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::InboundCallInterceptionEnabled, nil]
        optional :inbound_call_interception_enabled,
                 enum: -> { Telnyx::PhoneNumberListParams::Filter::InboundCallInterceptionEnabled },
                 api_name: :"inbound.call_interception_enabled"

        # @!attribute inbound_interception_app_id
        #   Filter by the ID of the inbound interception application.
        #
        #   @return [String, nil]
        optional :inbound_interception_app_id, String, api_name: :"inbound.interception_app_id"

        # @!attribute inbound_interception_app_name
        #   Filter by the name of the inbound interception application.
        #
        #   @return [String, nil]
        optional :inbound_interception_app_name, String, api_name: :"inbound.interception_app_name"

        # @!attribute mobile_voice_enabled
        #   If "true", return only numbers with mobile voice enabled.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::MobileVoiceEnabled, nil]
        optional :mobile_voice_enabled, enum: -> { Telnyx::PhoneNumberListParams::Filter::MobileVoiceEnabled }

        # @!attribute no_connection_or_forward_only
        #   If "true", return only numbers with no connection set or a connection that only
        #   forwards. Cannot be used with connection filters.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::NoConnectionOrForwardOnly, nil]
        optional :no_connection_or_forward_only,
                 enum: -> { Telnyx::PhoneNumberListParams::Filter::NoConnectionOrForwardOnly }

        # @!attribute number_type
        #   Filter phone numbers by phone number type.
        #
        #   @return [Telnyx::Models::PhoneNumberListParams::Filter::NumberType, nil]
        optional :number_type, -> { Telnyx::PhoneNumberListParams::Filter::NumberType }

        # @!attribute outbound_call_interception_enabled
        #   If "true", return only numbers with outbound call interception configured. If
        #   "false", only numbers without.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::OutboundCallInterceptionEnabled, nil]
        optional :outbound_call_interception_enabled,
                 enum: -> { Telnyx::PhoneNumberListParams::Filter::OutboundCallInterceptionEnabled },
                 api_name: :"outbound.call_interception_enabled"

        # @!attribute outbound_interception_app_id
        #   Filter by the ID of the outbound interception application.
        #
        #   @return [String, nil]
        optional :outbound_interception_app_id, String, api_name: :"outbound.interception_app_id"

        # @!attribute outbound_interception_app_name
        #   Filter by the name of the outbound interception application.
        #
        #   @return [String, nil]
        optional :outbound_interception_app_name, String, api_name: :"outbound.interception_app_name"

        # @!attribute phone_number
        #   Filter by phone number. Requires at least three digits. Non-numerical characters
        #   will result in no values being returned.
        #
        #   @return [String, nil]
        optional :phone_number, String

        # @!attribute source
        #   Filter phone numbers by their source. Use 'ported' for numbers ported from other
        #   carriers, or 'purchased' for numbers bought directly from Telnyx.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::Source, nil]
        optional :source, enum: -> { Telnyx::PhoneNumberListParams::Filter::Source }

        # @!attribute status
        #   Filter by phone number status.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::Status, nil]
        optional :status, enum: -> { Telnyx::PhoneNumberListParams::Filter::Status }

        # @!attribute tag
        #   Filter by phone number tags.
        #
        #   @return [String, nil]
        optional :tag, String

        # @!attribute toll_free
        #   If present, filter to numbers that are ("true") or are not ("false") toll-free.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::TollFree, nil]
        optional :toll_free, enum: -> { Telnyx::PhoneNumberListParams::Filter::TollFree }

        # @!attribute voice_connection_name
        #   Filter by voice connection name pattern matching.
        #
        #   @return [Telnyx::Models::PhoneNumberListParams::Filter::VoiceConnectionName, nil]
        optional :voice_connection_name,
                 -> { Telnyx::PhoneNumberListParams::Filter::VoiceConnectionName },
                 api_name: :"voice.connection_name"

        # @!attribute voice_usage_payment_method
        #   Filter by usage_payment_method.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::VoiceUsagePaymentMethod, nil]
        optional :voice_usage_payment_method,
                 enum: -> { Telnyx::PhoneNumberListParams::Filter::VoiceUsagePaymentMethod },
                 api_name: :"voice.usage_payment_method"

        # @!attribute without_tags
        #   When true, returns numbers with no tags. When false, no tag filtering is
        #   applied.
        #
        #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::WithoutTags, nil]
        optional :without_tags, enum: -> { Telnyx::PhoneNumberListParams::Filter::WithoutTags }

        # @!method initialize(all_numbers: nil, billing_group_id: nil, bundle_id: nil, connection_id: nil, country_iso_alpha2: nil, customer_reference: nil, emergency_address_id: nil, emergency_status: nil, has_bundle: nil, inbound_call_interception_enabled: nil, inbound_interception_app_id: nil, inbound_interception_app_name: nil, mobile_voice_enabled: nil, no_connection_or_forward_only: nil, number_type: nil, outbound_call_interception_enabled: nil, outbound_interception_app_id: nil, outbound_interception_app_name: nil, phone_number: nil, source: nil, status: nil, tag: nil, toll_free: nil, voice_connection_name: nil, voice_usage_payment_method: nil, without_tags: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::PhoneNumberListParams::Filter} for more details.
        #
        #   Consolidated filter parameter (deepObject style). Originally: filter[tag],
        #   filter[phone_number], filter[status], filter[country_iso_alpha2],
        #   filter[connection_id], filter[voice.connection_name],
        #   filter[voice.usage_payment_method], filter[billing_group_id],
        #   filter[emergency_address_id], filter[customer_reference], filter[number_type],
        #   filter[source]
        #
        #   @param all_numbers [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::AllNumbers] This parameter has no effect. It does not include deleted or ported-out numbers.
        #
        #   @param billing_group_id [String] Filter by the billing_group_id associated with phone numbers. To filter to only
        #
        #   @param bundle_id [String] Filter by the bundle the phone number is assigned to.
        #
        #   @param connection_id [String] Filter by connection_id.
        #
        #   @param country_iso_alpha2 [String, Array<String>] Filter by phone number country ISO alpha-2 code. Can be a single value or an arr
        #
        #   @param customer_reference [String] Filter numbers via the customer_reference set.
        #
        #   @param emergency_address_id [String] Filter by the emergency_address_id associated with phone numbers. To filter only
        #
        #   @param emergency_status [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::EmergencyStatusValue, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators] Filter by emergency status using a scalar value (filter[emergency_status]) or ne
        #
        #   @param has_bundle [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::HasBundle] If "true", return only numbers assigned to a bundle. If "false", only numbers wi
        #
        #   @param inbound_call_interception_enabled [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::InboundCallInterceptionEnabled] If "true", return only numbers with inbound call interception configured. If "fa
        #
        #   @param inbound_interception_app_id [String] Filter by the ID of the inbound interception application.
        #
        #   @param inbound_interception_app_name [String] Filter by the name of the inbound interception application.
        #
        #   @param mobile_voice_enabled [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::MobileVoiceEnabled] If "true", return only numbers with mobile voice enabled.
        #
        #   @param no_connection_or_forward_only [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::NoConnectionOrForwardOnly] If "true", return only numbers with no connection set or a connection that only
        #
        #   @param number_type [Telnyx::Models::PhoneNumberListParams::Filter::NumberType] Filter phone numbers by phone number type.
        #
        #   @param outbound_call_interception_enabled [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::OutboundCallInterceptionEnabled] If "true", return only numbers with outbound call interception configured. If "f
        #
        #   @param outbound_interception_app_id [String] Filter by the ID of the outbound interception application.
        #
        #   @param outbound_interception_app_name [String] Filter by the name of the outbound interception application.
        #
        #   @param phone_number [String] Filter by phone number. Requires at least three digits.
        #
        #   @param source [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::Source] Filter phone numbers by their source. Use 'ported' for numbers ported from other
        #
        #   @param status [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::Status] Filter by phone number status.
        #
        #   @param tag [String] Filter by phone number tags.
        #
        #   @param toll_free [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::TollFree] If present, filter to numbers that are ("true") or are not ("false") toll-free.
        #
        #   @param voice_connection_name [Telnyx::Models::PhoneNumberListParams::Filter::VoiceConnectionName] Filter by voice connection name pattern matching.
        #
        #   @param voice_usage_payment_method [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::VoiceUsagePaymentMethod] Filter by usage_payment_method.
        #
        #   @param without_tags [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::WithoutTags] When true, returns numbers with no tags. When false, no tag filtering is applied

        # This parameter has no effect. It does not include deleted or ported-out numbers.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#all_numbers
        module AllNumbers
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Filter by phone number country ISO alpha-2 code. Can be a single value or an
        # array of values.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#country_iso_alpha2
        module CountryISOAlpha2
          extend Telnyx::Internal::Type::Union

          variant String

          variant -> { Telnyx::Models::PhoneNumberListParams::Filter::CountryISOAlpha2::StringArray }

          # @!method self.variants
          #   @return [Array(String, Array<String>)]

          # @type [Telnyx::Internal::Type::Converter]
          StringArray = Telnyx::Internal::Type::ArrayOf[String]
        end

        # Filter by emergency status using a scalar value (filter[emergency_status]) or
        # nested equality (filter[emergency_status][eq]).
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#emergency_status
        module EmergencyStatus
          extend Telnyx::Internal::Type::Union

          variant enum: -> { Telnyx::PhoneNumberListParams::Filter::EmergencyStatus::EmergencyStatusValue }

          variant -> { Telnyx::PhoneNumberListParams::Filter::EmergencyStatus::Operators }

          module EmergencyStatusValue
            extend Telnyx::Internal::Type::Enum

            DISABLED = :disabled
            PROVISIONING = :provisioning
            ACTIVE = :active
            DEPROVISIONING = :deprovisioning
            PROVISIONING_FAILED = :"provisioning-failed"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class Operators < Telnyx::Internal::Type::BaseModel
            # @!attribute eq
            #
            #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators::Eq, nil]
            optional :eq, enum: -> { Telnyx::PhoneNumberListParams::Filter::EmergencyStatus::Operators::Eq }

            # @!method initialize(eq: nil)
            #   @param eq [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators::Eq]

            # @see Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators#eq
            module Eq
              extend Telnyx::Internal::Type::Enum

              DISABLED = :disabled
              PROVISIONING = :provisioning
              ACTIVE = :active
              DEPROVISIONING = :deprovisioning
              PROVISIONING_FAILED = :"provisioning-failed"

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Symbol, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::EmergencyStatusValue, Telnyx::Models::PhoneNumberListParams::Filter::EmergencyStatus::Operators)]
        end

        # If "true", return only numbers assigned to a bundle. If "false", only numbers
        # without a bundle.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#has_bundle
        module HasBundle
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # If "true", return only numbers with inbound call interception configured. If
        # "false", only numbers without.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#inbound_call_interception_enabled
        module InboundCallInterceptionEnabled
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # If "true", return only numbers with mobile voice enabled.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#mobile_voice_enabled
        module MobileVoiceEnabled
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # If "true", return only numbers with no connection set or a connection that only
        # forwards. Cannot be used with connection filters.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#no_connection_or_forward_only
        module NoConnectionOrForwardOnly
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::PhoneNumberListParams::Filter#number_type
        class NumberType < Telnyx::Internal::Type::BaseModel
          # @!attribute eq
          #   Filter phone numbers by phone number type.
          #
          #   @return [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::NumberType::Eq, nil]
          optional :eq, enum: -> { Telnyx::PhoneNumberListParams::Filter::NumberType::Eq }

          # @!method initialize(eq: nil)
          #   Filter phone numbers by phone number type.
          #
          #   @param eq [Symbol, Telnyx::Models::PhoneNumberListParams::Filter::NumberType::Eq] Filter phone numbers by phone number type.

          # Filter phone numbers by phone number type.
          #
          # @see Telnyx::Models::PhoneNumberListParams::Filter::NumberType#eq
          module Eq
            extend Telnyx::Internal::Type::Enum

            LOCAL = :local
            NATIONAL = :national
            TOLL_FREE = :toll_free
            MOBILE = :mobile
            SHARED_COST = :shared_cost

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # If "true", return only numbers with outbound call interception configured. If
        # "false", only numbers without.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#outbound_call_interception_enabled
        module OutboundCallInterceptionEnabled
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Filter phone numbers by their source. Use 'ported' for numbers ported from other
        # carriers, or 'purchased' for numbers bought directly from Telnyx.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#source
        module Source
          extend Telnyx::Internal::Type::Enum

          PORTED = :ported
          PURCHASED = :purchased

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Filter by phone number status.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#status
        module Status
          extend Telnyx::Internal::Type::Enum

          PURCHASE_PENDING = :"purchase-pending"
          PURCHASE_FAILED = :"purchase-failed"
          PORT_PENDING = :"port-pending"
          ACTIVE = :active
          DELETED = :deleted
          PORT_FAILED = :"port-failed"
          EMERGENCY_ONLY = :"emergency-only"
          PORTED_OUT = :"ported-out"
          PORT_OUT_PENDING = :"port-out-pending"
          REQUIREMENT_INFO_PENDING = :"requirement-info-pending"
          REQUIREMENT_INFO_UNDER_REVIEW = :"requirement-info-under-review"
          REQUIREMENT_INFO_EXCEPTION = :"requirement-info-exception"
          PROVISION_PENDING = :"provision-pending"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # If present, filter to numbers that are ("true") or are not ("false") toll-free.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#toll_free
        module TollFree
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::PhoneNumberListParams::Filter#voice_connection_name
        class VoiceConnectionName < Telnyx::Internal::Type::BaseModel
          # @!attribute contains
          #   Filter contains connection name. Requires at least three characters.
          #
          #   @return [String, nil]
          optional :contains, String

          # @!attribute ends_with
          #   Filter ends with connection name. Requires at least three characters.
          #
          #   @return [String, nil]
          optional :ends_with, String

          # @!attribute eq
          #   Filter by connection name.
          #
          #   @return [String, nil]
          optional :eq, String

          # @!attribute starts_with
          #   Filter starts with connection name. Requires at least three characters.
          #
          #   @return [String, nil]
          optional :starts_with, String

          # @!method initialize(contains: nil, ends_with: nil, eq: nil, starts_with: nil)
          #   Filter by voice connection name pattern matching.
          #
          #   @param contains [String] Filter contains connection name. Requires at least three characters.
          #
          #   @param ends_with [String] Filter ends with connection name. Requires at least three characters.
          #
          #   @param eq [String] Filter by connection name.
          #
          #   @param starts_with [String] Filter starts with connection name. Requires at least three characters.
        end

        # Filter by usage_payment_method.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#voice_usage_payment_method
        module VoiceUsagePaymentMethod
          extend Telnyx::Internal::Type::Enum

          PAY_PER_MINUTE = :"pay-per-minute"
          CHANNEL = :channel

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # When true, returns numbers with no tags. When false, no tag filtering is
        # applied.
        #
        # @see Telnyx::Models::PhoneNumberListParams::Filter#without_tags
        module WithoutTags
          extend Telnyx::Internal::Type::Enum

          TRUE = :true
          FALSE = :false

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # Although it is an infrequent occurrence, due to the highly distributed nature of
      # the Telnyx platform, it is possible that there will be an issue when loading in
      # Messaging Profile information. As such, when this parameter is set to `true` and
      # an error in fetching this information occurs, messaging profile related fields
      # will be omitted in the response and an error message will be included instead of
      # returning a 503 error.
      module HandleMessagingProfileError
        extend Telnyx::Internal::Type::Enum

        TRUE = :true
        FALSE = :false

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Specifies the sort order for results. If not given, results are sorted by
      # created_at in descending order.
      module Sort
        extend Telnyx::Internal::Type::Enum

        PURCHASED_AT = :purchased_at
        PHONE_NUMBER = :phone_number
        CONNECTION_NAME = :connection_name
        USAGE_PAYMENT_METHOD = :usage_payment_method
        TAGS = :tags
        MINUS_TAGS = :"-tags"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
