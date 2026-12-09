# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Messages#send_number_pool
    class MessageSendNumberPoolParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute messaging_profile_id
      #   Unique identifier for a messaging profile.
      #
      #   @return [String]
      required :messaging_profile_id, String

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
      #   applied to MMS.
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
      #   @return [Symbol, Telnyx::Models::MessageSendNumberPoolParams::Encoding, nil]
      optional :encoding, enum: -> { Telnyx::MessageSendNumberPoolParams::Encoding }

      # @!attribute media_urls
      #   A list of media URLs. The sum of the sizes of all `media_url`s must be no more
      #   than 5 MiB.
      #
      #   **Required for MMS**
      #
      #   @return [Array<String>, nil]
      optional :media_urls, Telnyx::Internal::Type::ArrayOf[String]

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
      #   @return [Symbol, Telnyx::Models::MessageSendNumberPoolParams::Type, nil]
      optional :type, enum: -> { Telnyx::MessageSendNumberPoolParams::Type }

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

      # @!method initialize(messaging_profile_id:, to:, auto_detect: nil, encoding: nil, media_urls: nil, subject: nil, tags: nil, text: nil, type: nil, use_profile_webhooks: nil, validity_period_secs: nil, webhook_failover_url: nil, webhook_url: nil, idempotency_key: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MessageSendNumberPoolParams} for more details.
      #
      #   @param messaging_profile_id [String] Unique identifier for a messaging profile.
      #
      #   @param to [String] Receiving address (+E.164 formatted phone number or short code).
      #
      #   @param auto_detect [Boolean] When `true`, rejects the request with error `40328` if `text` is longer than 765
      #
      #   @param encoding [Symbol, Telnyx::Models::MessageSendNumberPoolParams::Encoding] Encoding to use for the message. `auto` (default) uses smart encoding to automat
      #
      #   @param media_urls [Array<String>] A list of media URLs. The sum of the sizes of all `media_url`s must be no more t
      #
      #   @param subject [String] Subject of multimedia message
      #
      #   @param tags [Array<String>] A list of user-defined tags to help organize and report on messages.
      #
      #   @param text [String] Message body (i.e., content) as a non-empty string.
      #
      #   @param type [Symbol, Telnyx::Models::MessageSendNumberPoolParams::Type] The protocol for sending the message, either SMS or MMS.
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
