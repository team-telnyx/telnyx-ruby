# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Messages#whatsapp
    class MessageWhatsappParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute from
      #   Phone number in +E.164 format associated with Whatsapp account
      #
      #   @return [String]
      required :from, String

      # @!attribute to
      #   Recipient phone number in +E.164 format, or the business-scoped user ID (BSUID)
      #   of a WhatsApp user who hides their phone number, for example
      #   `US.13491208655302741918`. Authentication templates cannot be sent to a BSUID.
      #
      #   @return [String]
      required :to, String

      # @!attribute whatsapp_message
      #
      #   @return [Telnyx::Models::WhatsappMessageContent]
      required :whatsapp_message, -> { Telnyx::WhatsappMessageContent }

      # @!attribute messaging_profile_id
      #   Messaging profile ID - required if the 'from' number is not SMS-enabled
      #
      #   @return [String, nil]
      optional :messaging_profile_id, String

      # @!attribute type
      #   Message type - must be set to "WHATSAPP"
      #
      #   @return [Symbol, Telnyx::Models::MessageWhatsappParams::Type, nil]
      optional :type, enum: -> { Telnyx::MessageWhatsappParams::Type }

      # @!attribute webhook_failover_url
      #   The failover URL where webhooks related to this message will be sent if the
      #   primary `webhook_url` is unreachable.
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

      # @!method initialize(from:, to:, whatsapp_message:, messaging_profile_id: nil, type: nil, webhook_failover_url: nil, webhook_url: nil, idempotency_key: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MessageWhatsappParams} for more details.
      #
      #   @param from [String] Phone number in +E.164 format associated with Whatsapp account
      #
      #   @param to [String] Recipient phone number in +E.164 format, or the business-scoped user ID (BSUID)
      #
      #   @param whatsapp_message [Telnyx::Models::WhatsappMessageContent]
      #
      #   @param messaging_profile_id [String] Messaging profile ID - required if the 'from' number is not SMS-enabled
      #
      #   @param type [Symbol, Telnyx::Models::MessageWhatsappParams::Type] Message type - must be set to "WHATSAPP"
      #
      #   @param webhook_failover_url [String] The failover URL where webhooks related to this message will be sent if the prim
      #
      #   @param webhook_url [String] The URL where webhooks related to this message will be sent.
      #
      #   @param idempotency_key [String]
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Message type - must be set to "WHATSAPP"
      module Type
        extend Telnyx::Internal::Type::Enum

        WHATSAPP = :WHATSAPP

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
