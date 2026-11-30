# typed: strong

module Telnyx
  module Models
    class MessageScheduleParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::MessageScheduleParams, Telnyx::Internal::AnyHash)
        end

      # Receiving address (+E.164 formatted phone number or short code).
      sig { returns(String) }
      attr_accessor :to

      # When `true`, rejects the request with error `40328` if `text` is longer than 765
      # characters and can be encoded as GSM-7, or longer than 670 characters otherwise.
      # This is a character limit on `text` as submitted, before smart encoding is
      # applied, not a count of the parts the message is sent in. Not applied to MMS or
      # to messages sent from an alphanumeric sender ID.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :auto_detect

      sig { params(auto_detect: T::Boolean).void }
      attr_writer :auto_detect

      # Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
      # code).
      #
      # **Required if sending with a phone number, short code, or alphanumeric sender
      # ID.**
      sig { returns(T.nilable(String)) }
      attr_reader :from

      sig { params(from: String).void }
      attr_writer :from

      # A list of media URLs. The total media size must be less than 1 MB.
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
      sig { returns(T.nilable(Time)) }
      attr_reader :send_at

      sig { params(send_at: Time).void }
      attr_writer :send_at

      # Subject of multimedia message
      sig { returns(T.nilable(String)) }
      attr_reader :subject

      sig { params(subject: String).void }
      attr_writer :subject

      # Message body (i.e., content) as a non-empty string.
      #
      # **Required for SMS**
      sig { returns(T.nilable(String)) }
      attr_reader :text

      sig { params(text: String).void }
      attr_writer :text

      # The protocol for sending the message, either SMS or MMS.
      sig { returns(T.nilable(Telnyx::MessageScheduleParams::Type::OrSymbol)) }
      attr_reader :type

      sig { params(type: Telnyx::MessageScheduleParams::Type::OrSymbol).void }
      attr_writer :type

      # If the profile this number is associated with has webhooks, use them for
      # delivery notifications. If webhooks are also specified on the message itself,
      # they will be attempted first, then those on the profile.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :use_profile_webhooks

      sig { params(use_profile_webhooks: T::Boolean).void }
      attr_writer :use_profile_webhooks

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

      sig do
        params(
          to: String,
          auto_detect: T::Boolean,
          from: String,
          media_urls: T::Array[String],
          messaging_profile_id: String,
          send_at: Time,
          subject: String,
          text: String,
          type: Telnyx::MessageScheduleParams::Type::OrSymbol,
          use_profile_webhooks: T::Boolean,
          webhook_failover_url: String,
          webhook_url: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Receiving address (+E.164 formatted phone number or short code).
        to:,
        # When `true`, rejects the request with error `40328` if `text` is longer than 765
        # characters and can be encoded as GSM-7, or longer than 670 characters otherwise.
        # This is a character limit on `text` as submitted, before smart encoding is
        # applied, not a count of the parts the message is sent in. Not applied to MMS or
        # to messages sent from an alphanumeric sender ID.
        auto_detect: nil,
        # Sending address (+E.164 formatted phone number, alphanumeric sender ID, or short
        # code).
        #
        # **Required if sending with a phone number, short code, or alphanumeric sender
        # ID.**
        from: nil,
        # A list of media URLs. The total media size must be less than 1 MB.
        #
        # **Required for MMS**
        media_urls: nil,
        # Unique identifier for a messaging profile.
        #
        # **Required if sending via number pool or with an alphanumeric sender ID.**
        messaging_profile_id: nil,
        # ISO 8601 formatted date indicating when to send the message - accurate up till a
        # minute.
        send_at: nil,
        # Subject of multimedia message
        subject: nil,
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
        # The failover URL where webhooks related to this message will be sent if sending
        # to the primary URL fails.
        webhook_failover_url: nil,
        # The URL where webhooks related to this message will be sent.
        webhook_url: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            to: String,
            auto_detect: T::Boolean,
            from: String,
            media_urls: T::Array[String],
            messaging_profile_id: String,
            send_at: Time,
            subject: String,
            text: String,
            type: Telnyx::MessageScheduleParams::Type::OrSymbol,
            use_profile_webhooks: T::Boolean,
            webhook_failover_url: String,
            webhook_url: String,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # The protocol for sending the message, either SMS or MMS.
      module Type
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::MessageScheduleParams::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SMS = T.let(:SMS, Telnyx::MessageScheduleParams::Type::TaggedSymbol)
        MMS = T.let(:MMS, Telnyx::MessageScheduleParams::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::MessageScheduleParams::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
