# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Messages#send_
    class MessageSendParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute to
      #   Receiving address (+E.164 formatted phone number or short code).
      #
      #   @return [String]
      required :to, String

      # @!attribute auto_detect
      #   When `true`, rejects the request with error `40328` if `text` is longer than 765
      #   characters and can be encoded as GSM-7, or longer than 670 characters otherwise.
      #   This is a character limit on `text` as submitted, before `encoding` or smart
      #   encoding is applied, not a count of the parts the message is sent in. Not
      #   applied to MMS or to messages sent from an alphanumeric sender ID.
      #
      #   @return [Boolean, nil]
      optional :auto_detect, Telnyx::Internal::Type::Boolean

      # @!attribute encoding
      #   Encoding to use for the message. `auto` (default) uses smart encoding to
      #   automatically select the most efficient encoding. `gsm7` forces GSM-7 encoding
      #   (returns 400 if message contains characters that cannot be encoded). `ucs2`
      #   forces UCS-2 encoding and disables smart encoding. When set, this overrides the
      #   messaging profile's `smart_encoding` setting.
      #
      #   @return [Symbol, Telnyx::Models::MessageSendParams::Encoding, nil]
      optional :encoding, enum: -> { Telnyx::MessageSendParams::Encoding }

      # @!attribute from
      #   Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
      #   code).
      #
      #   **Required if sending with a phone number, short code, or alphanumeric sender
      #   ID.**
      #
      #   @return [String, nil]
      optional :from, String

      # @!attribute media_urls
      #   A list of media URLs. The sum of the sizes of all `media_url`s must be no more
      #   than 5 MiB.
      #
      #   **Required for MMS**
      #
      #   @return [Array<String>, nil]
      optional :media_urls, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute messaging_profile_id
      #   Unique identifier for a messaging profile.
      #
      #   **Required if sending via number pool or with an alphanumeric sender ID.**
      #
      #   @return [String, nil]
      optional :messaging_profile_id, String

      # @!attribute send_at
      #   ISO 8601 formatted date indicating when to send the message - accurate up till a
      #   minute.
      #
      #   The `send_at` timestamp must be in ISO 8601 format ending in `Z` (UTC), at least
      #   5 minutes and no more than 5 days in the future.
      #
      #   @return [Time, nil]
      optional :send_at, Time, nil?: true

      # @!attribute subject
      #   Subject of multimedia message
      #
      #   @return [String, nil]
      optional :subject, String

      # @!attribute tags
      #   A list of user-defined tags to help organize and report on messages.
      #
      #   @return [Array<String>, nil]
      optional :tags, Telnyx::Internal::Type::ArrayOf[String]

      # @!attribute text
      #   Message body (i.e., content) as a non-empty string.
      #
      #   **Required for SMS**
      #
      #   @return [String, nil]
      optional :text, String

      # @!attribute type
      #   The protocol for sending the message, either SMS or MMS.
      #
      #   @return [Symbol, Telnyx::Models::MessageSendParams::Type, nil]
      optional :type, enum: -> { Telnyx::MessageSendParams::Type }

      # @!attribute use_profile_webhooks
      #   If the profile this number is associated with has webhooks, use them for
      #   delivery notifications. If webhooks are also specified on the message itself,
      #   they will be attempted first, then those on the profile.
      #
      #   @return [Boolean, nil]
      optional :use_profile_webhooks, Telnyx::Internal::Type::Boolean

      # @!attribute validity_period_secs
      #   The number of milliseconds for which the message is valid for delivery. Note:
      #   despite the field name, the value is in **milliseconds**. Defaults to 3600000 (1
      #   hour).
      #
      #   @return [Float, nil]
      optional :validity_period_secs, Float

      # @!attribute webhook_failover_url
      #   The failover URL where webhooks related to this message will be sent if sending
      #   to the primary URL fails.
      #
      #   @return [String, nil]
      optional :webhook_failover_url, String

      # @!attribute webhook_url
      #   The URL where webhooks related to this message will be sent.
      #
      #   @return [String, nil]
      optional :webhook_url, String

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!method initialize(to:, auto_detect: nil, encoding: nil, from: nil, media_urls: nil, messaging_profile_id: nil, send_at: nil, subject: nil, tags: nil, text: nil, type: nil, use_profile_webhooks: nil, validity_period_secs: nil, webhook_failover_url: nil, webhook_url: nil, idempotency_key: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MessageSendParams} for more details.
      #
      #   @param to [String] Receiving address (+E.164 formatted phone number or short code).
      #
      #   @param auto_detect [Boolean] When `true`, rejects the request with error `40328` if `text` is longer than 765
      #
      #   @param encoding [Symbol, Telnyx::Models::MessageSendParams::Encoding] Encoding to use for the message. `auto` (default) uses smart encoding to automat
      #
      #   @param from [String] Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
      #
      #   @param media_urls [Array<String>] A list of media URLs. The sum of the sizes of all `media_url`s must be no more t
      #
      #   @param messaging_profile_id [String] Unique identifier for a messaging profile.
      #
      #   @param send_at [Time, nil] ISO 8601 formatted date indicating when to send the message - accurate up till a
      #
      #   @param subject [String] Subject of multimedia message
      #
      #   @param tags [Array<String>] A list of user-defined tags to help organize and report on messages.
      #
      #   @param text [String] Message body (i.e., content) as a non-empty string.
      #
      #   @param type [Symbol, Telnyx::Models::MessageSendParams::Type] The protocol for sending the message, either SMS or MMS.
      #
      #   @param use_profile_webhooks [Boolean] If the profile this number is associated with has webhooks, use them for deliver
      #
      #   @param validity_period_secs [Float] The number of milliseconds for which the message is valid for delivery. Note: de
      #
      #   @param webhook_failover_url [String] The failover URL where webhooks related to this message will be sent if sending
      #
      #   @param webhook_url [String] The URL where webhooks related to this message will be sent.
      #
      #   @param idempotency_key [String]
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Encoding to use for the message. `auto` (default) uses smart encoding to
      # automatically select the most efficient encoding. `gsm7` forces GSM-7 encoding
      # (returns 400 if message contains characters that cannot be encoded). `ucs2`
      # forces UCS-2 encoding and disables smart encoding. When set, this overrides the
      # messaging profile's `smart_encoding` setting.
      module Encoding
        extend Telnyx::Internal::Type::Enum

        AUTO = :auto
        GSM7 = :gsm7
        UCS2 = :ucs2

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The protocol for sending the message, either SMS or MMS.
      module Type
        extend Telnyx::Internal::Type::Enum

        SMS = :SMS
        MMS = :MMS

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
