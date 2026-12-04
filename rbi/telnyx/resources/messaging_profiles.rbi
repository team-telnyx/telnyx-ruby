# typed: strong

module Telnyx
  module Resources
    class MessagingProfiles
      # Opt-Out Management
      sig { returns(Telnyx::Resources::MessagingProfiles::AutorespConfigs) }
      attr_reader :autoresp_configs

      sig { returns(Telnyx::Resources::MessagingProfiles::Actions) }
      attr_reader :actions

      # Creates a messaging profile that controls outbound sender selection, webhook
      # delivery, and inbound message handling for associated numbers and short codes.
      sig do
        params(
          name: String,
          whitelisted_destinations: T::Array[String],
          ai_assistant_id: T.nilable(String),
          alpha_sender: T.nilable(String),
          daily_spend_limit: String,
          daily_spend_limit_enabled: T::Boolean,
          enabled: T::Boolean,
          features: T.nilable(Telnyx::MessagingProfileFeatures::OrHash),
          health_webhook_url: T.nilable(String),
          mm7_metadata: T.nilable(Telnyx::Mm7Metadata::OrHash),
          mms_fall_back_to_sms: T::Boolean,
          mms_transcoding: T::Boolean,
          mobile_only: T::Boolean,
          number_pool_settings: T.nilable(Telnyx::NumberPoolSettings::OrHash),
          redaction_enabled: T::Boolean,
          redaction_level: Integer,
          resource_group_id: T.nilable(String),
          smart_encoding: T::Boolean,
          url_shortener_settings:
            T.nilable(Telnyx::URLShortenerSettings::OrHash),
          webhook_api_version:
            Telnyx::MessagingProfileCreateParams::WebhookAPIVersion::OrSymbol,
          webhook_failover_url: T.nilable(String),
          webhook_url: T.nilable(String),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::MessagingProfileCreateResponse)
      end
      def create(
        # A user friendly name for the messaging profile.
        name:,
        # Destinations to which the messaging profile is allowed to send. The elements in
        # the list must be valid ISO 3166-1 alpha-2 country codes. If set to `["*"]` all
        # destinations will be allowed.
        whitelisted_destinations:,
        # The AI assistant ID to associate with this messaging profile.
        ai_assistant_id: nil,
        # The alphanumeric sender ID to use when sending to destinations that require an
        # alphanumeric sender ID.
        alpha_sender: nil,
        # The maximum amount of money (in USD) that can be spent by this profile before
        # midnight UTC.
        daily_spend_limit: nil,
        # Whether to enforce the value configured by `daily_spend_limit`.
        daily_spend_limit_enabled: nil,
        # Specifies whether the messaging profile is enabled or not.
        enabled: nil,
        # Telnyx product features the messaging customer can enable on the messaging
        # profile. Keys map to individual feature flags; unknown keys are accepted and
        # preserved for forward compatibility with rolling deployments.
        features: nil,
        # A URL to receive health check webhooks for numbers in this profile.
        health_webhook_url: nil,
        # MM7 settings for inbound messages
        mm7_metadata: nil,
        # enables SMS fallback for MMS messages.
        mms_fall_back_to_sms: nil,
        # enables automated resizing of MMS media.
        mms_transcoding: nil,
        # Send messages only to mobile phone numbers.
        mobile_only: nil,
        # Number Pool allows you to send messages from a pool of numbers of different
        # types, assigning weights to each type. The pool consists of all the long code
        # and toll free numbers assigned to the messaging profile.
        #
        # To disable this feature, set the object field to `null`.
        number_pool_settings: nil,
        # Enables message content redaction for allowlisted organizations. Contact support
        # to enable access. For organizations not on the allowlist, creation uses
        # redaction_enabled=false and redaction_level=2.
        redaction_enabled: nil,
        # Applies when redaction_enabled is true. Level 1 redacts message records and
        # reporting, but not inbound webhook payloads. Level 2 (default) also redacts
        # message body, media, and source phone number in inbound webhook payloads.
        # Available only to allowlisted organizations. For organizations not on the
        # allowlist, creation uses redaction_enabled=false and redaction_level=2.
        redaction_level: nil,
        # The resource group ID to associate with this messaging profile.
        resource_group_id: nil,
        # Enables automatic character encoding optimization for SMS messages. When
        # enabled, the system automatically selects the most efficient encoding (GSM-7 or
        # UCS-2) based on message content to maximize character limits and minimize costs.
        smart_encoding: nil,
        # The URL shortener feature allows automatic replacement of URLs that were
        # generated using a public URL shortener service. Some examples include bit.do,
        # bit.ly, goo.gl, ht.ly, is.gd, ow.ly, rebrand.ly, t.co, tiny.cc, and tinyurl.com.
        # Such URLs are replaced with with links generated by Telnyx. The use of custom
        # links can improve branding and message deliverability.
        #
        # To disable this feature, set the object field to `null`.
        url_shortener_settings: nil,
        # Determines which webhook format will be used, Telnyx API v1, v2, or a legacy
        # 2010-04-01 format.
        webhook_api_version: nil,
        # The failover URL where webhooks related to this messaging profile will be sent
        # if sending to the primary URL fails.
        webhook_failover_url: nil,
        # The URL where webhooks related to this messaging profile will be sent.
        webhook_url: nil,
        request_options: {}
      )
      end

      # Returns the complete configuration of the specified messaging profile, including
      # webhook and sender-selection settings.
      sig do
        params(
          messaging_profile_id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::MessagingProfileRetrieveResponse)
      end
      def retrieve(
        # The id of the messaging profile to retrieve
        messaging_profile_id,
        request_options: {}
      )
      end

      # Updates the supplied settings on the specified messaging profile. Settings
      # omitted from the request remain unchanged.
      sig do
        params(
          messaging_profile_id: String,
          ai_assistant_id: T.nilable(String),
          alpha_sender: T.nilable(String),
          daily_spend_limit: String,
          daily_spend_limit_enabled: T::Boolean,
          enabled: T::Boolean,
          features: T.nilable(Telnyx::MessagingProfileFeatures::OrHash),
          mm7_metadata: T.nilable(Telnyx::Mm7Metadata::OrHash),
          mms_fall_back_to_sms: T::Boolean,
          mms_transcoding: T::Boolean,
          mobile_only: T::Boolean,
          name: String,
          number_pool_settings: T.nilable(Telnyx::NumberPoolSettings::OrHash),
          redaction_enabled: T::Boolean,
          redaction_level: Integer,
          smart_encoding: T::Boolean,
          url_shortener_settings:
            T.nilable(Telnyx::URLShortenerSettings::OrHash),
          v1_secret: String,
          webhook_api_version:
            Telnyx::MessagingProfileUpdateParams::WebhookAPIVersion::OrSymbol,
          webhook_failover_url: T.nilable(String),
          webhook_url: T.nilable(String),
          whitelisted_destinations: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::MessagingProfileUpdateResponse)
      end
      def update(
        # The id of the messaging profile to retrieve
        messaging_profile_id,
        # The ID of the AI assistant associated with this messaging profile.
        ai_assistant_id: nil,
        # The alphanumeric sender ID to use when sending to destinations that require an
        # alphanumeric sender ID.
        alpha_sender: nil,
        # The maximum amount of money (in USD) that can be spent by this profile before
        # midnight UTC.
        daily_spend_limit: nil,
        # Whether to enforce the value configured by `daily_spend_limit`.
        daily_spend_limit_enabled: nil,
        # Specifies whether the messaging profile is enabled or not.
        enabled: nil,
        # Telnyx product features the messaging customer can enable on the messaging
        # profile. Keys map to individual feature flags; unknown keys are accepted and
        # preserved for forward compatibility with rolling deployments.
        features: nil,
        # MM7 settings for inbound messages
        mm7_metadata: nil,
        # enables SMS fallback for MMS messages.
        mms_fall_back_to_sms: nil,
        # enables automated resizing of MMS media.
        mms_transcoding: nil,
        # Send messages only to mobile phone numbers.
        mobile_only: nil,
        # A user friendly name for the messaging profile.
        name: nil,
        # Number Pool allows you to send messages from a pool of numbers of different
        # types, assigning weights to each type. The pool consists of all the long code
        # and toll free numbers assigned to the messaging profile.
        #
        # To disable this feature, set the object field to `null`.
        number_pool_settings: nil,
        # Enables message content redaction for allowlisted organizations. Contact support
        # to enable access. Updates to these fields are ignored for organizations not on
        # the allowlist.
        redaction_enabled: nil,
        # Applies when redaction_enabled is true. Level 1 redacts message records and
        # reporting, but not inbound webhook payloads. Level 2 (default) also redacts
        # message body, media, and source phone number in inbound webhook payloads.
        # Available only to allowlisted organizations. Updates to these fields are ignored
        # for organizations not on the allowlist.
        redaction_level: nil,
        # Enables automatic character encoding optimization for SMS messages. When
        # enabled, the system automatically selects the most efficient encoding (GSM-7 or
        # UCS-2) based on message content to maximize character limits and minimize costs.
        smart_encoding: nil,
        # The URL shortener feature allows automatic replacement of URLs that were
        # generated using a public URL shortener service. Some examples include bit.do,
        # bit.ly, goo.gl, ht.ly, is.gd, ow.ly, rebrand.ly, t.co, tiny.cc, and tinyurl.com.
        # Such URLs are replaced with with links generated by Telnyx. The use of custom
        # links can improve branding and message deliverability.
        #
        # To disable this feature, set the object field to `null`.
        url_shortener_settings: nil,
        # Secret used to authenticate with v1 endpoints.
        v1_secret: nil,
        # Determines which webhook format will be used, Telnyx API v1, v2, or a legacy
        # 2010-04-01 format.
        webhook_api_version: nil,
        # The failover URL where webhooks related to this messaging profile will be sent
        # if sending to the primary URL fails.
        webhook_failover_url: nil,
        # The URL where webhooks related to this messaging profile will be sent.
        webhook_url: nil,
        # Destinations to which the messaging profile is allowed to send. The elements in
        # the list must be valid ISO 3166-1 alpha-2 country codes. If set to `["*"]`, all
        # destinations will be allowed.
        #
        # This field is required if the messaging profile doesn't have it defined yet.
        whitelisted_destinations: nil,
        request_options: {}
      )
      end

      # Lists messaging profiles owned by the authenticated account. Apply the
      # documented filters and pagination parameters to narrow the result set.
      sig do
        params(
          filter: Telnyx::MessagingProfileListParams::Filter::OrHash,
          filter_name_contains: String,
          filter_name_eq: String,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::MessagingProfile]
        )
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally: filter[name]
        filter: nil,
        # Filter profiles by name containing the given string.
        filter_name_contains: nil,
        # Filter profiles by exact name match.
        filter_name_eq: nil,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Deletes the specified messaging profile and returns the profile's final
      # configuration.
      sig do
        params(
          messaging_profile_id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::MessagingProfileDeleteResponse)
      end
      def delete(
        # The id of the messaging profile to retrieve
        messaging_profile_id,
        request_options: {}
      )
      end

      # List all alphanumeric sender IDs associated with a specific messaging profile.
      sig do
        params(
          id: String,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::AlphanumericSenderID]
        )
      end
      def list_alphanumeric_sender_ids(
        # The identifier of the messaging profile.
        id,
        # Page number to retrieve (1-based).
        page_number: nil,
        # Number of items to return per page.
        page_size: nil,
        request_options: {}
      )
      end

      # Returns the phone numbers currently associated with the specified messaging
      # profile.
      sig do
        params(
          messaging_profile_id: String,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[
            Telnyx::PhoneNumberWithMessagingSettings
          ]
        )
      end
      def list_phone_numbers(
        # The id of the messaging profile to retrieve
        messaging_profile_id,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Returns the short codes currently associated with the specified messaging
      # profile.
      sig do
        params(
          messaging_profile_id: String,
          page_number: Integer,
          page_size: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Internal::DefaultFlatPagination[Telnyx::ShortCode])
      end
      def list_short_codes(
        # The id of the messaging profile to retrieve
        messaging_profile_id,
        page_number: nil,
        page_size: nil,
        request_options: {}
      )
      end

      # Get detailed metrics for a specific messaging profile, broken down by time
      # interval.
      sig do
        params(
          id: String,
          time_frame: Telnyx::MessagingMetricsTimeFrame::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::MessagingProfileRetrieveMetricsResponse)
      end
      def retrieve_metrics(
        # The identifier of the messaging profile.
        id,
        # The time frame for metrics.
        time_frame: nil,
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
