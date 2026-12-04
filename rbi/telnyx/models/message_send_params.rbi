# typed: strong

module Telnyx
  module Models
    class MessageSendParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::MessageSendParams, Telnyx::Internal::AnyHash)
        end

      # Receiving address (+E.164 formatted phone number or short code).
      sig { returns(String) }
      attr_accessor :to

      # When `true`, rejects the request with error `40328` if `text` is longer than 765
      # characters and can be encoded as GSM-7, or longer than 670 characters otherwise.
      # This is a character limit on `text` as submitted, before `encoding` or smart
      # encoding is applied, not a count of the parts the message is sent in. Not
      # applied to MMS or to messages sent from an alphanumeric sender ID.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :auto_detect

      sig { params(auto_detect: T::Boolean).void }
      attr_writer :auto_detect

      # Encoding to use for the message. `auto` (default) uses smart encoding to
      # automatically select the most efficient encoding. `gsm7` forces GSM-7 encoding
      # (returns 400 if message contains characters that cannot be encoded). `ucs2`
      # forces UCS-2 encoding and disables smart encoding. When set, this overrides the
      # messaging profile's `smart_encoding` setting.
      sig { returns(T.nilable(Telnyx::MessageSendParams::Encoding::OrSymbol)) }
      attr_reader :encoding

      sig do
        params(encoding: Telnyx::MessageSendParams::Encoding::OrSymbol).void
      end
      attr_writer :encoding

      # Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
      # code).
      #
      # **Required if sending with a phone number, short code, or alphanumeric sender
      # ID.**
      sig { returns(T.nilable(String)) }
      attr_reader :from

      sig { params(from: String).void }
      attr_writer :from

      # A list of media URLs. The sum of the sizes of all `media_url`s must be no more
      # than 5 MiB.
      #
      # **Required for MMS**
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :media_urls

      sig { params(media_urls: T::Array[String]).void }
      attr_writer :media_urls

      # Unique identifier for a messaging profile.
      #
      # **Required if sending via number pool or with an alphanumeric sender ID.**
      sig { returns(T.nilable(String)) }
      attr_reader :messaging_profile_id

      sig { params(messaging_profile_id: String).void }
      attr_writer :messaging_profile_id

      # ISO 8601 formatted date indicating when to send the message - accurate up till a
      # minute.
      #
      # The `send_at` timestamp must be in ISO 8601 format ending in `Z` (UTC), at least
      # 5 minutes and no more than 5 days in the future.
      sig { returns(T.nilable(Time)) }
      attr_accessor :send_at

      # Subject of multimedia message
      sig { returns(T.nilable(String)) }
      attr_reader :subject

      sig { params(subject: String).void }
      attr_writer :subject

      # A list of user-defined tags to help organize and report on messages.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Message body (i.e., content) as a non-empty string.
      #
      # **Required for SMS**
      sig { returns(T.nilable(String)) }
      attr_reader :text

      sig { params(text: String).void }
      attr_writer :text

      # The protocol for sending the message, either SMS or MMS.
      sig { returns(T.nilable(Telnyx::MessageSendParams::Type::OrSymbol)) }
      attr_reader :type

      sig { params(type: Telnyx::MessageSendParams::Type::OrSymbol).void }
      attr_writer :type

      # If the profile this number is associated with has webhooks, use them for
      # delivery notifications. If webhooks are also specified on the message itself,
      # they will be attempted first, then those on the profile.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :use_profile_webhooks

      sig { params(use_profile_webhooks: T::Boolean).void }
      attr_writer :use_profile_webhooks

      # The number of milliseconds for which the message is valid for delivery. Note:
      # despite the field name, the value is in **milliseconds**. Defaults to 3600000 (1
      # hour).
      sig { returns(T.nilable(Float)) }
      attr_reader :validity_period_secs

      sig { params(validity_period_secs: Float).void }
      attr_writer :validity_period_secs

      # The failover URL where webhooks related to this message will be sent if sending
      # to the primary URL fails.
      sig { returns(T.nilable(String)) }
      attr_reader :webhook_failover_url

      sig { params(webhook_failover_url: String).void }
      attr_writer :webhook_failover_url

      # The URL where webhooks related to this message will be sent.
      sig { returns(T.nilable(String)) }
      attr_reader :webhook_url

      sig { params(webhook_url: String).void }
      attr_writer :webhook_url

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig do
        params(
          to: String,
          auto_detect: T::Boolean,
          encoding: Telnyx::MessageSendParams::Encoding::OrSymbol,
          from: String,
          media_urls: T::Array[String],
          messaging_profile_id: String,
          send_at: T.nilable(Time),
          subject: String,
          tags: T::Array[String],
          text: String,
          type: Telnyx::MessageSendParams::Type::OrSymbol,
          use_profile_webhooks: T::Boolean,
          validity_period_secs: Float,
          webhook_failover_url: String,
          webhook_url: String,
          idempotency_key: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Receiving address (+E.164 formatted phone number or short code).
        to:,
        # When `true`, rejects the request with error `40328` if `text` is longer than 765
        # characters and can be encoded as GSM-7, or longer than 670 characters otherwise.
        # This is a character limit on `text` as submitted, before `encoding` or smart
        # encoding is applied, not a count of the parts the message is sent in. Not
        # applied to MMS or to messages sent from an alphanumeric sender ID.
        auto_detect: nil,
        # Encoding to use for the message. `auto` (default) uses smart encoding to
        # automatically select the most efficient encoding. `gsm7` forces GSM-7 encoding
        # (returns 400 if message contains characters that cannot be encoded). `ucs2`
        # forces UCS-2 encoding and disables smart encoding. When set, this overrides the
        # messaging profile's `smart_encoding` setting.
        encoding: nil,
        # Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
        # code).
        #
        # **Required if sending with a phone number, short code, or alphanumeric sender
        # ID.**
        from: nil,
        # A list of media URLs. The sum of the sizes of all `media_url`s must be no more
        # than 5 MiB.
        #
        # **Required for MMS**
        media_urls: nil,
        # Unique identifier for a messaging profile.
        #
        # **Required if sending via number pool or with an alphanumeric sender ID.**
        messaging_profile_id: nil,
        # ISO 8601 formatted date indicating when to send the message - accurate up till a
        # minute.
        #
        # The `send_at` timestamp must be in ISO 8601 format ending in `Z` (UTC), at least
        # 5 minutes and no more than 5 days in the future.
        send_at: nil,
        # Subject of multimedia message
        subject: nil,
        # A list of user-defined tags to help organize and report on messages.
        tags: nil,
        # Message body (i.e., content) as a non-empty string.
        #
        # **Required for SMS**
        text: nil,
        # The protocol for sending the message, either SMS or MMS.
        type: nil,
        # If the profile this number is associated with has webhooks, use them for
        # delivery notifications. If webhooks are also specified on the message itself,
        # they will be attempted first, then those on the profile.
        use_profile_webhooks: nil,
        # The number of milliseconds for which the message is valid for delivery. Note:
        # despite the field name, the value is in **milliseconds**. Defaults to 3600000 (1
        # hour).
        validity_period_secs: nil,
        # The failover URL where webhooks related to this message will be sent if sending
        # to the primary URL fails.
        webhook_failover_url: nil,
        # The URL where webhooks related to this message will be sent.
        webhook_url: nil,
        idempotency_key: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            to: String,
            auto_detect: T::Boolean,
            encoding: Telnyx::MessageSendParams::Encoding::OrSymbol,
            from: String,
            media_urls: T::Array[String],
            messaging_profile_id: String,
            send_at: T.nilable(Time),
            subject: String,
            tags: T::Array[String],
            text: String,
            type: Telnyx::MessageSendParams::Type::OrSymbol,
            use_profile_webhooks: T::Boolean,
            validity_period_secs: Float,
            webhook_failover_url: String,
            webhook_url: String,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Encoding to use for the message. `auto` (default) uses smart encoding to
      # automatically select the most efficient encoding. `gsm7` forces GSM-7 encoding
      # (returns 400 if message contains characters that cannot be encoded). `ucs2`
      # forces UCS-2 encoding and disables smart encoding. When set, this overrides the
      # messaging profile's `smart_encoding` setting.
      module Encoding
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::MessageSendParams::Encoding) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTO = T.let(:auto, Telnyx::MessageSendParams::Encoding::TaggedSymbol)
        GSM7 = T.let(:gsm7, Telnyx::MessageSendParams::Encoding::TaggedSymbol)
        UCS2 = T.let(:ucs2, Telnyx::MessageSendParams::Encoding::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::MessageSendParams::Encoding::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The protocol for sending the message, either SMS or MMS.
      module Type
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::MessageSendParams::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SMS = T.let(:SMS, Telnyx::MessageSendParams::Type::TaggedSymbol)
        MMS = T.let(:MMS, Telnyx::MessageSendParams::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::MessageSendParams::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
