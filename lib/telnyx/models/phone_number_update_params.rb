# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::PhoneNumbers#update
    class PhoneNumberUpdateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute phone_number_id
      #
      #   @return [String]
      required :phone_number_id, String

      # @!attribute billing_group_id
      #   Identifies the billing group associated with the phone number.
      #
      #   @return [String, nil]
      optional :billing_group_id, String

      # @!attribute connection_id
      #   Identifies the connection associated with the phone number.
      #
      #   @return [String, nil]
      optional :connection_id, String

      # @!attribute customer_reference
      #   A customer reference string for customer look ups.
      #
      #   @return [String, nil]
      optional :customer_reference, String

      # @!attribute deletion_lock_enabled
      #   Enables deletion lock for the phone number. The lock can be disabled by setting
      #   this field to false through PATCH /phone_numbers/{id}.
      #
      #   @return [Boolean, nil]
      optional :deletion_lock_enabled, Telnyx::Internal::Type::Boolean

      # @!attribute external_pin
      #   If someone attempts to port your phone number away from Telnyx and your phone
      #   number has an external PIN set, we will attempt to verify that you provided the
      #   correct external PIN to the winning carrier. Note that not all carriers
      #   cooperate with this security mechanism.
      #
      #   @return [String, nil]
      optional :external_pin, String

      # @!attribute hd_voice_enabled
      #   Indicates whether HD voice is enabled for this number.
      #
      #   @return [Boolean, nil]
      optional :hd_voice_enabled, Telnyx::Internal::Type::Boolean

      # @!attribute noise_suppression
      #   Direction in which noise suppression is applied, or disabled.
      #
      #   @return [Symbol, Telnyx::Models::PhoneNumberUpdateParams::NoiseSuppression, nil]
      optional :noise_suppression, enum: -> { Telnyx::PhoneNumberUpdateParams::NoiseSuppression }

      # @!attribute tags
      #   A list of user-assigned tags to help organize phone numbers.
      #
      #   @return [Array<String>, nil]
      optional :tags, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(phone_number_id:, billing_group_id: nil, connection_id: nil, customer_reference: nil, deletion_lock_enabled: nil, external_pin: nil, hd_voice_enabled: nil, noise_suppression: nil, tags: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::PhoneNumberUpdateParams} for more details.
      #
      #   @param phone_number_id [String]
      #
      #   @param billing_group_id [String] Identifies the billing group associated with the phone number.
      #
      #   @param connection_id [String] Identifies the connection associated with the phone number.
      #
      #   @param customer_reference [String] A customer reference string for customer look ups.
      #
      #   @param deletion_lock_enabled [Boolean] Enables deletion lock for the phone number. The lock can be disabled by setting
      #
      #   @param external_pin [String] If someone attempts to port your phone number away from Telnyx and your phone nu
      #
      #   @param hd_voice_enabled [Boolean] Indicates whether HD voice is enabled for this number.
      #
      #   @param noise_suppression [Symbol, Telnyx::Models::PhoneNumberUpdateParams::NoiseSuppression] Direction in which noise suppression is applied, or disabled.
      #
      #   @param tags [Array<String>] A list of user-assigned tags to help organize phone numbers.
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Direction in which noise suppression is applied, or disabled.
      module NoiseSuppression
        extend Telnyx::Internal::Type::Enum

        INBOUND = :inbound
        OUTBOUND = :outbound
        BOTH = :both
        DISABLED = :disabled

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
