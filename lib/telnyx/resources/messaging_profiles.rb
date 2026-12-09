# frozen_string_literal: true

module Telnyx
  module Resources
    class MessagingProfiles
      # Opt-Out Management
      # @return [Telnyx::Resources::MessagingProfiles::AutorespConfigs]
      attr_reader :autoresp_configs

      # @return [Telnyx::Resources::MessagingProfiles::Actions]
      attr_reader :actions

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::MessagingProfileCreateParams} for more details.
      #
      # Creates a messaging profile that controls outbound sender selection, webhook
      # delivery, and inbound message handling for associated numbers and short codes.
      #
      # @overload create(name:, whitelisted_destinations:, ai_assistant_id: nil, alpha_sender: nil, daily_spend_limit: nil, daily_spend_limit_enabled: nil, enabled: nil, features: nil, health_webhook_url: nil, mm7_metadata: nil, mms_fall_back_to_sms: nil, mms_transcoding: nil, mobile_only: nil, number_pool_settings: nil, redaction_enabled: nil, redaction_level: nil, resource_group_id: nil, smart_encoding: nil, url_shortener_settings: nil, webhook_api_version: nil, webhook_failover_url: nil, webhook_url: nil, request_options: {})
      #
      # @param name [String] A user friendly name for the messaging profile.
      #
      # @param whitelisted_destinations [Array<String>] Destinations to which the messaging profile is allowed to send. The elements in
      #
      # @param ai_assistant_id [String, nil] The AI assistant ID to associate with this messaging profile.
      #
      # @param alpha_sender [String, nil] The alphanumeric sender ID to use when sending to destinations that require an a
      #
      # @param daily_spend_limit [String] The maximum amount of money (in USD) that can be spent by this profile before mi
      #
      # @param daily_spend_limit_enabled [Boolean] Whether to enforce the value configured by `daily_spend_limit`.
      #
      # @param enabled [Boolean] Specifies whether the messaging profile is enabled or not.
      #
      # @param features [Telnyx::Models::MessagingProfileFeatures, nil] Telnyx product features the messaging customer can enable on the messaging profi
      #
      # @param health_webhook_url [String, nil] A URL to receive health check webhooks for numbers in this profile.
      #
      # @param mm7_metadata [Telnyx::Models::Mm7Metadata, nil] MM7 settings for inbound messages
      #
      # @param mms_fall_back_to_sms [Boolean] enables SMS fallback for MMS messages.
      #
      # @param mms_transcoding [Boolean] enables automated resizing of MMS media.
      #
      # @param mobile_only [Boolean] Send messages only to mobile phone numbers.
      #
      # @param number_pool_settings [Telnyx::Models::NumberPoolSettings, nil] Number Pool allows you to send messages from a pool of numbers of different type
      #
      # @param redaction_enabled [Boolean] Enables message content redaction for allowlisted organizations. Contact support
      #
      # @param redaction_level [Integer] Applies when redaction_enabled is true. Level 1 redacts message records and repo
      #
      # @param resource_group_id [String, nil] The resource group ID to associate with this messaging profile.
      #
      # @param smart_encoding [Boolean] Enables automatic character encoding optimization for SMS messages. When enabled
      #
      # @param url_shortener_settings [Telnyx::Models::URLShortenerSettings, nil] The URL shortener feature allows automatic replacement of URLs that were generat
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::MessagingProfileCreateParams::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1, v2, or a legacy 201
      #
      # @param webhook_failover_url [String, nil] The failover URL where webhooks related to this messaging profile will be sent i
      #
      # @param webhook_url [String, nil] The URL where webhooks related to this messaging profile will be sent.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MessagingProfileCreateResponse]
      #
      # @see Telnyx::Models::MessagingProfileCreateParams
      def create(params)
        parsed, options = Telnyx::MessagingProfileCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "messaging_profiles",
          body: parsed,
          model: Telnyx::Models::MessagingProfileCreateResponse,
          options: options
        )
      end

      # Returns the complete configuration of the specified messaging profile, including
      # webhook and sender-selection settings.
      #
      # @overload retrieve(messaging_profile_id, request_options: {})
      #
      # @param messaging_profile_id [String] The id of the messaging profile to retrieve
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MessagingProfileRetrieveResponse]
      #
      # @see Telnyx::Models::MessagingProfileRetrieveParams
      def retrieve(messaging_profile_id, params = {})
        @client.request(
          method: :get,
          path: ["messaging_profiles/%1$s", messaging_profile_id],
          model: Telnyx::Models::MessagingProfileRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::MessagingProfileUpdateParams} for more details.
      #
      # Updates the supplied settings on the specified messaging profile. Settings
      # omitted from the request remain unchanged.
      #
      # @overload update(messaging_profile_id, ai_assistant_id: nil, alpha_sender: nil, daily_spend_limit: nil, daily_spend_limit_enabled: nil, enabled: nil, features: nil, mm7_metadata: nil, mms_fall_back_to_sms: nil, mms_transcoding: nil, mobile_only: nil, name: nil, number_pool_settings: nil, redaction_enabled: nil, redaction_level: nil, smart_encoding: nil, url_shortener_settings: nil, v1_secret: nil, webhook_api_version: nil, webhook_failover_url: nil, webhook_url: nil, whitelisted_destinations: nil, request_options: {})
      #
      # @param messaging_profile_id [String] The id of the messaging profile to retrieve
      #
      # @param ai_assistant_id [String, nil] The ID of the AI assistant associated with this messaging profile.
      #
      # @param alpha_sender [String, nil] The alphanumeric sender ID to use when sending to destinations that require an a
      #
      # @param daily_spend_limit [String] The maximum amount of money (in USD) that can be spent by this profile before mi
      #
      # @param daily_spend_limit_enabled [Boolean] Whether to enforce the value configured by `daily_spend_limit`.
      #
      # @param enabled [Boolean] Specifies whether the messaging profile is enabled or not.
      #
      # @param features [Telnyx::Models::MessagingProfileFeatures, nil] Telnyx product features the messaging customer can enable on the messaging profi
      #
      # @param mm7_metadata [Telnyx::Models::Mm7Metadata, nil] MM7 settings for inbound messages
      #
      # @param mms_fall_back_to_sms [Boolean] enables SMS fallback for MMS messages.
      #
      # @param mms_transcoding [Boolean] enables automated resizing of MMS media.
      #
      # @param mobile_only [Boolean] Send messages only to mobile phone numbers.
      #
      # @param name [String] A user friendly name for the messaging profile.
      #
      # @param number_pool_settings [Telnyx::Models::NumberPoolSettings, nil] Number Pool allows you to send messages from a pool of numbers of different type
      #
      # @param redaction_enabled [Boolean] Enables message content redaction for allowlisted organizations. Contact support
      #
      # @param redaction_level [Integer] Applies when redaction_enabled is true. Level 1 redacts message records and repo
      #
      # @param smart_encoding [Boolean] Enables automatic character encoding optimization for SMS messages. When enabled
      #
      # @param url_shortener_settings [Telnyx::Models::URLShortenerSettings, nil] The URL shortener feature allows automatic replacement of URLs that were generat
      #
      # @param v1_secret [String] Secret used to authenticate with v1 endpoints.
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::MessagingProfileUpdateParams::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1, v2, or a legacy 201
      #
      # @param webhook_failover_url [String, nil] The failover URL where webhooks related to this messaging profile will be sent i
      #
      # @param webhook_url [String, nil] The URL where webhooks related to this messaging profile will be sent.
      #
      # @param whitelisted_destinations [Array<String>] Destinations to which the messaging profile is allowed to send. The elements in
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MessagingProfileUpdateResponse]
      #
      # @see Telnyx::Models::MessagingProfileUpdateParams
      def update(messaging_profile_id, params = {})
        parsed, options = Telnyx::MessagingProfileUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["messaging_profiles/%1$s", messaging_profile_id],
          body: parsed,
          model: Telnyx::Models::MessagingProfileUpdateResponse,
          options: options
        )
      end

      # Lists messaging profiles owned by the authenticated account. Apply the
      # documented filters and pagination parameters to narrow the result set.
      #
      # @overload list(filter: nil, filter_name_contains: nil, filter_name_eq: nil, page_number: nil, page_size: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::MessagingProfileListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[name]
      #
      # @param filter_name_contains [String] Filter profiles by name containing the given string.
      #
      # @param filter_name_eq [String] Filter profiles by exact name match.
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::MessagingProfile>]
      #
      # @see Telnyx::Models::MessagingProfileListParams
      def list(params = {})
        parsed, options = Telnyx::MessagingProfileListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "messaging_profiles",
          query: query.transform_keys(
            filter_name_contains: "filter[name][contains]",
            filter_name_eq: "filter[name][eq]",
            page_number: "page[number]",
            page_size: "page[size]"
          ),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::MessagingProfile,
          options: options
        )
      end

      # Deletes the specified messaging profile and returns the profile's final
      # configuration.
      #
      # @overload delete(messaging_profile_id, request_options: {})
      #
      # @param messaging_profile_id [String] The id of the messaging profile to retrieve
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MessagingProfileDeleteResponse]
      #
      # @see Telnyx::Models::MessagingProfileDeleteParams
      def delete(messaging_profile_id, params = {})
        @client.request(
          method: :delete,
          path: ["messaging_profiles/%1$s", messaging_profile_id],
          model: Telnyx::Models::MessagingProfileDeleteResponse,
          options: params[:request_options]
        )
      end

      # List all alphanumeric sender IDs associated with a specific messaging profile.
      #
      # @overload list_alphanumeric_sender_ids(id, page_number: nil, page_size: nil, request_options: {})
      #
      # @param id [String] The identifier of the messaging profile.
      #
      # @param page_number [Integer] Page number to retrieve (1-based).
      #
      # @param page_size [Integer] Number of items to return per page.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AlphanumericSenderID>]
      #
      # @see Telnyx::Models::MessagingProfileListAlphanumericSenderIDsParams
      def list_alphanumeric_sender_ids(id, params = {})
        parsed, options = Telnyx::MessagingProfileListAlphanumericSenderIDsParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["messaging_profiles/%1$s/alphanumeric_sender_ids", id],
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::AlphanumericSenderID,
          options: options
        )
      end

      # Returns the phone numbers currently associated with the specified messaging
      # profile.
      #
      # @overload list_phone_numbers(messaging_profile_id, page_number: nil, page_size: nil, request_options: {})
      #
      # @param messaging_profile_id [String] The id of the messaging profile to retrieve
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::PhoneNumberWithMessagingSettings>]
      #
      # @see Telnyx::Models::MessagingProfileListPhoneNumbersParams
      def list_phone_numbers(messaging_profile_id, params = {})
        parsed, options = Telnyx::MessagingProfileListPhoneNumbersParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["messaging_profiles/%1$s/phone_numbers", messaging_profile_id],
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::PhoneNumberWithMessagingSettings,
          options: options
        )
      end

      # Returns the short codes currently associated with the specified messaging
      # profile.
      #
      # @overload list_short_codes(messaging_profile_id, page_number: nil, page_size: nil, request_options: {})
      #
      # @param messaging_profile_id [String] The id of the messaging profile to retrieve
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::ShortCode>]
      #
      # @see Telnyx::Models::MessagingProfileListShortCodesParams
      def list_short_codes(messaging_profile_id, params = {})
        parsed, options = Telnyx::MessagingProfileListShortCodesParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["messaging_profiles/%1$s/short_codes", messaging_profile_id],
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::ShortCode,
          options: options
        )
      end

      # Get detailed metrics for a specific messaging profile, broken down by time
      # interval.
      #
      # @overload retrieve_metrics(id, time_frame: nil, request_options: {})
      #
      # @param id [String] The identifier of the messaging profile.
      #
      # @param time_frame [Symbol, Telnyx::Models::MessagingMetricsTimeFrame] The time frame for metrics.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::MessagingProfileRetrieveMetricsResponse]
      #
      # @see Telnyx::Models::MessagingProfileRetrieveMetricsParams
      def retrieve_metrics(id, params = {})
        parsed, options = Telnyx::MessagingProfileRetrieveMetricsParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["messaging_profiles/%1$s/metrics", id],
          query: query,
          model: Telnyx::Models::MessagingProfileRetrieveMetricsResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @autoresp_configs = Telnyx::Resources::MessagingProfiles::AutorespConfigs.new(client: client)
        @actions = Telnyx::Resources::MessagingProfiles::Actions.new(client: client)
      end
    end
  end
end
