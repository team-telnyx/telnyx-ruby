# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MessagingProfiles#update
    class MessagingProfileUpdateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute messaging_profile_id
      #
      #   @return [String]
      required :messaging_profile_id, String

      # @!attribute ai_assistant_id
      #   The ID of the AI assistant associated with this messaging profile.
      #
      #   @return [String, nil]
      optional :ai_assistant_id, String, nil?: true

      # @!attribute alpha_sender
      #   The alphanumeric sender ID to use when sending to destinations that require an
      #   alphanumeric sender ID.
      #
      #   @return [String, nil]
      optional :alpha_sender, String, nil?: true

      # @!attribute daily_spend_limit
      #   The maximum amount of money (in USD) that can be spent by this profile before
      #   midnight UTC.
      #
      #   @return [String, nil]
      optional :daily_spend_limit, String

      # @!attribute daily_spend_limit_enabled
      #   Whether to enforce the value configured by `daily_spend_limit`.
      #
      #   @return [Boolean, nil]
      optional :daily_spend_limit_enabled, Telnyx::Internal::Type::Boolean

      # @!attribute enabled
      #   Specifies whether the messaging profile is enabled or not.
      #
      #   @return [Boolean, nil]
      optional :enabled, Telnyx::Internal::Type::Boolean

      # @!attribute features
      #   Telnyx product features the messaging customer can enable on the messaging
      #   profile. Keys map to individual feature flags; unknown keys are accepted and
      #   preserved for forward compatibility with rolling deployments.
      #
      #   @return [Telnyx::Models::MessagingProfileFeatures, nil]
      optional :features, -> { Telnyx::MessagingProfileFeatures }, nil?: true

      # @!attribute mm7_metadata
      #   MM7 settings for inbound messages
      #
      #   @return [Telnyx::Models::Mm7Metadata, nil]
      optional :mm7_metadata, -> { Telnyx::Mm7Metadata }, nil?: true

      # @!attribute mms_fall_back_to_sms
      #   enables SMS fallback for MMS messages.
      #
      #   @return [Boolean, nil]
      optional :mms_fall_back_to_sms, Telnyx::Internal::Type::Boolean

      # @!attribute mms_transcoding
      #   enables automated resizing of MMS media.
      #
      #   @return [Boolean, nil]
      optional :mms_transcoding, Telnyx::Internal::Type::Boolean

      # @!attribute mobile_only
      #   Send messages only to mobile phone numbers.
      #
      #   @return [Boolean, nil]
      optional :mobile_only, Telnyx::Internal::Type::Boolean

      # @!attribute name
      #   A user friendly name for the messaging profile.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute number_pool_settings
      #   Number Pool allows you to send messages from a pool of numbers of different
      #   types, assigning weights to each type. The pool consists of all the long code
      #   and toll free numbers assigned to the messaging profile.
      #
      #   To disable this feature, set the object field to `null`.
      #
      #   @return [Telnyx::Models::NumberPoolSettings, nil]
      optional :number_pool_settings, -> { Telnyx::NumberPoolSettings }, nil?: true

      # @!attribute redaction_enabled
      #   Enables message content redaction for allowlisted organizations. Contact support
      #   to enable access. Updates to these fields are ignored for organizations not on
      #   the allowlist.
      #
      #   @return [Boolean, nil]
      optional :redaction_enabled, Telnyx::Internal::Type::Boolean

      # @!attribute redaction_level
      #   Applies when redaction_enabled is true. Level 1 redacts message records and
      #   reporting, but not inbound webhook payloads. Level 2 (default) also redacts
      #   message body, media, and source phone number in inbound webhook payloads.
      #   Available only to allowlisted organizations. Updates to these fields are ignored
      #   for organizations not on the allowlist.
      #
      #   @return [Integer, nil]
      optional :redaction_level, Integer

      # @!attribute smart_encoding
      #   Enables automatic character encoding optimization for SMS messages. When
      #   enabled, the system automatically selects the most efficient encoding (GSM-7 or
      #   UCS-2) based on message content to maximize character limits and minimize costs.
      #
      #   @return [Boolean, nil]
      optional :smart_encoding, Telnyx::Internal::Type::Boolean

      # @!attribute url_shortener_settings
      #   The URL shortener feature allows automatic replacement of URLs that were
      #   generated using a public URL shortener service. Some examples include bit.do,
      #   bit.ly, goo.gl, ht.ly, is.gd, ow.ly, rebrand.ly, t.co, tiny.cc, and tinyurl.com.
      #   Such URLs are replaced with with links generated by Telnyx. The use of custom
      #   links can improve branding and message deliverability.
      #
      #   To disable this feature, set the object field to `null`.
      #
      #   @return [Telnyx::Models::URLShortenerSettings, nil]
      optional :url_shortener_settings, -> { Telnyx::URLShortenerSettings }, nil?: true

      # @!attribute v1_secret
      #   Secret used to authenticate with v1 endpoints.
      #
      #   @return [String, nil]
      optional :v1_secret, String

      # @!attribute webhook_api_version
      #   Determines which webhook format will be used, Telnyx API v1, v2, or a legacy
      #   2010-04-01 format.
      #
      #   @return [Symbol, Telnyx::Models::MessagingProfileUpdateParams::WebhookAPIVersion, nil]
      optional :webhook_api_version, enum: -> { Telnyx::MessagingProfileUpdateParams::WebhookAPIVersion }

      # @!attribute webhook_failover_url
      #   The failover URL where webhooks related to this messaging profile will be sent
      #   if sending to the primary URL fails.
      #
      #   @return [String, nil]
      optional :webhook_failover_url, String, nil?: true

      # @!attribute webhook_url
      #   The URL where webhooks related to this messaging profile will be sent.
      #
      #   @return [String, nil]
      optional :webhook_url, String, nil?: true

      # @!attribute whitelisted_destinations
      #   Destinations to which the messaging profile is allowed to send. The elements in
      #   the list must be valid ISO 3166-1 alpha-2 country codes. If set to `["*"]`, all
      #   destinations will be allowed.
      #
      #   This field is required if the messaging profile doesn't have it defined yet.
      #
      #   @return [Array<String>, nil]
      optional :whitelisted_destinations, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(messaging_profile_id:, ai_assistant_id: nil, alpha_sender: nil, daily_spend_limit: nil, daily_spend_limit_enabled: nil, enabled: nil, features: nil, mm7_metadata: nil, mms_fall_back_to_sms: nil, mms_transcoding: nil, mobile_only: nil, name: nil, number_pool_settings: nil, redaction_enabled: nil, redaction_level: nil, smart_encoding: nil, url_shortener_settings: nil, v1_secret: nil, webhook_api_version: nil, webhook_failover_url: nil, webhook_url: nil, whitelisted_destinations: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MessagingProfileUpdateParams} for more details.
      #
      #   @param messaging_profile_id [String]
      #
      #   @param ai_assistant_id [String, nil] The ID of the AI assistant associated with this messaging profile.
      #
      #   @param alpha_sender [String, nil] The alphanumeric sender ID to use when sending to destinations that require an a
      #
      #   @param daily_spend_limit [String] The maximum amount of money (in USD) that can be spent by this profile before mi
      #
      #   @param daily_spend_limit_enabled [Boolean] Whether to enforce the value configured by `daily_spend_limit`.
      #
      #   @param enabled [Boolean] Specifies whether the messaging profile is enabled or not.
      #
      #   @param features [Telnyx::Models::MessagingProfileFeatures, nil] Telnyx product features the messaging customer can enable on the messaging profi
      #
      #   @param mm7_metadata [Telnyx::Models::Mm7Metadata, nil] MM7 settings for inbound messages
      #
      #   @param mms_fall_back_to_sms [Boolean] enables SMS fallback for MMS messages.
      #
      #   @param mms_transcoding [Boolean] enables automated resizing of MMS media.
      #
      #   @param mobile_only [Boolean] Send messages only to mobile phone numbers.
      #
      #   @param name [String] A user friendly name for the messaging profile.
      #
      #   @param number_pool_settings [Telnyx::Models::NumberPoolSettings, nil] Number Pool allows you to send messages from a pool of numbers of different type
      #
      #   @param redaction_enabled [Boolean] Enables message content redaction for allowlisted organizations. Contact support
      #
      #   @param redaction_level [Integer] Applies when redaction_enabled is true. Level 1 redacts message records and repo
      #
      #   @param smart_encoding [Boolean] Enables automatic character encoding optimization for SMS messages. When enabled
      #
      #   @param url_shortener_settings [Telnyx::Models::URLShortenerSettings, nil] The URL shortener feature allows automatic replacement of URLs that were generat
      #
      #   @param v1_secret [String] Secret used to authenticate with v1 endpoints.
      #
      #   @param webhook_api_version [Symbol, Telnyx::Models::MessagingProfileUpdateParams::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1, v2, or a legacy 201
      #
      #   @param webhook_failover_url [String, nil] The failover URL where webhooks related to this messaging profile will be sent i
      #
      #   @param webhook_url [String, nil] The URL where webhooks related to this messaging profile will be sent.
      #
      #   @param whitelisted_destinations [Array<String>] Destinations to which the messaging profile is allowed to send. The elements in
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Determines which webhook format will be used, Telnyx API v1, v2, or a legacy
      # 2010-04-01 format.
      module WebhookAPIVersion
        extend Telnyx::Internal::Type::Enum

        V1 = :"1"
        V2 = :"2"
        V2010_04_01 = :"2010-04-01"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
