# typed: strong

module Telnyx
  module Resources
    # Configure your phone numbers
    class PhoneNumbers
      # Configure your phone numbers
      sig { returns(Telnyx::Resources::PhoneNumbers::Actions) }
      attr_reader :actions

      sig { returns(Telnyx::Resources::PhoneNumbers::CsvDownloads) }
      attr_reader :csv_downloads

      # Background jobs performed over a batch of phone numbers
      sig { returns(Telnyx::Resources::PhoneNumbers::Jobs) }
      attr_reader :jobs

      # Configure your phone numbers
      sig { returns(Telnyx::Resources::PhoneNumbers::Messaging) }
      attr_reader :messaging

      # Configure your phone numbers
      sig { returns(Telnyx::Resources::PhoneNumbers::Voice) }
      attr_reader :voice

      # Voicemail API
      sig { returns(Telnyx::Resources::PhoneNumbers::Voicemail) }
      attr_reader :voicemail

      # Returns the detailed configuration and current state of the phone number
      # identified by `id`.
      #
      # ### Get this number's emergency address
      #
      # If `emergency_address_id` is set, use it with
      # `GET /v2/addresses/{emergency_address_id}` to retrieve the address. The response
      # also includes `emergency_enabled` and `emergency_status`.
      #
      # See
      # [Retrieve an address](https://developers.telnyx.com/api-reference/addresses/retrieve-an-address).
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::PhoneNumberRetrieveResponse)
      end
      def retrieve(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Updates the configurable settings of the specified phone number. The response
      # contains the complete updated phone-number representation.
      sig do
        params(
          phone_number_id: String,
          billing_group_id: String,
          connection_id: String,
          customer_reference: String,
          deletion_lock_enabled: T::Boolean,
          external_pin: String,
          hd_voice_enabled: T::Boolean,
          noise_suppression:
            Telnyx::PhoneNumberUpdateParams::NoiseSuppression::OrSymbol,
          tags: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::PhoneNumberUpdateResponse)
      end
      def update(
        # Identifies the resource.
        phone_number_id,
        # Identifies the billing group associated with the phone number.
        billing_group_id: nil,
        # Identifies the connection associated with the phone number.
        connection_id: nil,
        # A customer reference string for customer look ups.
        customer_reference: nil,
        # Enables deletion lock for the phone number. The lock can be disabled by setting
        # this field to false through PATCH /phone_numbers/{id}.
        deletion_lock_enabled: nil,
        # If someone attempts to port your phone number away from Telnyx and your phone
        # number has an external PIN set, we will attempt to verify that you provided the
        # correct external PIN to the winning carrier. Note that not all carriers
        # cooperate with this security mechanism.
        external_pin: nil,
        # Indicates whether HD voice is enabled for this number.
        hd_voice_enabled: nil,
        # Direction in which noise suppression is applied, or disabled.
        noise_suppression: nil,
        # A list of user-assigned tags to help organize phone numbers.
        tags: nil,
        request_options: {}
      )
      end

      # Returns phone numbers associated with the account. Results support pagination,
      # sorting, and filters for number attributes, status, source, connections, billing
      # groups, emergency addresses, tags, and customer references.
      sig do
        params(
          filter: Telnyx::PhoneNumberListParams::Filter::OrHash,
          handle_messaging_profile_error:
            Telnyx::PhoneNumberListParams::HandleMessagingProfileError::OrSymbol,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::PhoneNumberListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[
            Telnyx::NumbersPhoneNumberDetailed
          ]
        )
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally: filter[tag],
        # filter[phone_number], filter[status], filter[country_iso_alpha2],
        # filter[connection_id], filter[voice.connection_name],
        # filter[voice.usage_payment_method], filter[billing_group_id],
        # filter[emergency_address_id], filter[customer_reference], filter[number_type],
        # filter[source]
        filter: nil,
        # Although it is an infrequent occurrence, due to the highly distributed nature of
        # the Telnyx platform, it is possible that there will be an issue when loading in
        # Messaging Profile information. As such, when this parameter is set to `true` and
        # an error in fetching this information occurs, messaging profile related fields
        # will be omitted in the response and an error message will be included instead of
        # returning a 503 error.
        handle_messaging_profile_error: nil,
        page_number: nil,
        page_size: nil,
        # Specifies the sort order for results. If not given, results are sorted by
        # created_at in descending order.
        sort: nil,
        request_options: {}
      )
      end

      # Deletes the specified phone number from the account. The response contains the
      # phone number's final deleted representation.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::PhoneNumberDeleteResponse)
      end
      def delete(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # List phone numbers, This endpoint is a lighter version of the /phone_numbers
      # endpoint having higher performance and rate limit.
      sig do
        params(
          filter: Telnyx::PhoneNumberSlimListParams::Filter::OrHash,
          include_connection: T::Boolean,
          include_tags: T::Boolean,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::PhoneNumberSlimListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[
            Telnyx::Models::PhoneNumberSlimListResponse
          ]
        )
      end
      def slim_list(
        # Consolidated filter parameter (deepObject style). Originally: filter[tag],
        # filter[phone_number], filter[status], filter[country_iso_alpha2],
        # filter[connection_id], filter[voice.connection_name],
        # filter[voice.usage_payment_method], filter[billing_group_id],
        # filter[emergency_address_id], filter[customer_reference], filter[number_type],
        # filter[source]
        filter: nil,
        # Include the connection associated with the phone number.
        include_connection: nil,
        # Include the tags associated with the phone number.
        include_tags: nil,
        page_number: nil,
        page_size: nil,
        # Specifies the sort order for results. If not given, results are sorted by
        # created_at in descending order.
        sort: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
