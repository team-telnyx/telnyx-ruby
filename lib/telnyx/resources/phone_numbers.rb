# frozen_string_literal: true

module Telnyx
  module Resources
    # Configure your phone numbers
    class PhoneNumbers
      # Configure your phone numbers
      # @return [Telnyx::Resources::PhoneNumbers::Actions]
      attr_reader :actions

      # @return [Telnyx::Resources::PhoneNumbers::CsvDownloads]
      attr_reader :csv_downloads

      # Background jobs performed over a batch of phone numbers
      # @return [Telnyx::Resources::PhoneNumbers::Jobs]
      attr_reader :jobs

      # Configure your phone numbers
      # @return [Telnyx::Resources::PhoneNumbers::Messaging]
      attr_reader :messaging

      # Configure your phone numbers
      # @return [Telnyx::Resources::PhoneNumbers::Voice]
      attr_reader :voice

      # Voicemail API
      # @return [Telnyx::Resources::PhoneNumbers::Voicemail]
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
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PhoneNumberRetrieveResponse]
      #
      # @see Telnyx::Models::PhoneNumberRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["phone_numbers/%1$s", id],
          model: Telnyx::Models::PhoneNumberRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::PhoneNumberUpdateParams} for more details.
      #
      # Updates the configurable settings of the specified phone number. The response
      # contains the complete updated phone-number representation.
      #
      # @overload update(phone_number_id, billing_group_id: nil, connection_id: nil, customer_reference: nil, deletion_lock_enabled: nil, external_pin: nil, hd_voice_enabled: nil, noise_suppression: nil, tags: nil, request_options: {})
      #
      # @param phone_number_id [String] Identifies the resource.
      #
      # @param billing_group_id [String] Identifies the billing group associated with the phone number.
      #
      # @param connection_id [String] Identifies the connection associated with the phone number.
      #
      # @param customer_reference [String] A customer reference string for customer look ups.
      #
      # @param deletion_lock_enabled [Boolean] Enables deletion lock for the phone number. The lock can be disabled by setting
      #
      # @param external_pin [String] If someone attempts to port your phone number away from Telnyx and your phone nu
      #
      # @param hd_voice_enabled [Boolean] Indicates whether HD voice is enabled for this number.
      #
      # @param noise_suppression [Symbol, Telnyx::Models::PhoneNumberUpdateParams::NoiseSuppression] Direction in which noise suppression is applied, or disabled.
      #
      # @param tags [Array<String>] A list of user-assigned tags to help organize phone numbers.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PhoneNumberUpdateResponse]
      #
      # @see Telnyx::Models::PhoneNumberUpdateParams
      def update(phone_number_id, params = {})
        parsed, options = Telnyx::PhoneNumberUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["phone_numbers/%1$s", phone_number_id],
          body: parsed,
          model: Telnyx::Models::PhoneNumberUpdateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::PhoneNumberListParams} for more details.
      #
      # Returns phone numbers associated with the account. Results support pagination,
      # sorting, and filters for number attributes, status, source, connections, billing
      # groups, emergency addresses, tags, and customer references.
      #
      # @overload list(filter: nil, handle_messaging_profile_error: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::PhoneNumberListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[tag], filte
      #
      # @param handle_messaging_profile_error [Symbol, Telnyx::Models::PhoneNumberListParams::HandleMessagingProfileError] Although it is an infrequent occurrence, due to the highly distributed nature of
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param sort [Symbol, Telnyx::Models::PhoneNumberListParams::Sort] Specifies the sort order for results. If not given, results are sorted by create
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::NumbersPhoneNumberDetailed>]
      #
      # @see Telnyx::Models::PhoneNumberListParams
      def list(params = {})
        parsed, options = Telnyx::PhoneNumberListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "phone_numbers",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::NumbersPhoneNumberDetailed,
          options: options
        )
      end

      # Deletes the specified phone number from the account. The response contains the
      # phone number's final deleted representation.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::PhoneNumberDeleteResponse]
      #
      # @see Telnyx::Models::PhoneNumberDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["phone_numbers/%1$s", id],
          model: Telnyx::Models::PhoneNumberDeleteResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::PhoneNumberSlimListParams} for more details.
      #
      # List phone numbers, This endpoint is a lighter version of the /phone_numbers
      # endpoint having higher performance and rate limit.
      #
      # @overload slim_list(filter: nil, include_connection: nil, include_tags: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::PhoneNumberSlimListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[tag], filte
      #
      # @param include_connection [Boolean] Include the connection associated with the phone number.
      #
      # @param include_tags [Boolean] Include the tags associated with the phone number.
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param sort [Symbol, Telnyx::Models::PhoneNumberSlimListParams::Sort] Specifies the sort order for results. If not given, results are sorted by create
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::PhoneNumberSlimListResponse>]
      #
      # @see Telnyx::Models::PhoneNumberSlimListParams
      def slim_list(params = {})
        parsed, options = Telnyx::PhoneNumberSlimListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "phone_numbers/slim",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::Models::PhoneNumberSlimListResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @actions = Telnyx::Resources::PhoneNumbers::Actions.new(client: client)
        @csv_downloads = Telnyx::Resources::PhoneNumbers::CsvDownloads.new(client: client)
        @jobs = Telnyx::Resources::PhoneNumbers::Jobs.new(client: client)
        @messaging = Telnyx::Resources::PhoneNumbers::Messaging.new(client: client)
        @voice = Telnyx::Resources::PhoneNumbers::Voice.new(client: client)
        @voicemail = Telnyx::Resources::PhoneNumbers::Voicemail.new(client: client)
      end
    end
  end
end
