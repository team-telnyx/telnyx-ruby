# frozen_string_literal: true

module Telnyx
  module Resources
    class Whatsapp
      # Manage Whatsapp phone numbers
      class PhoneNumbers
        # Manage Whatsapp phone numbers
        # @return [Telnyx::Resources::Whatsapp::PhoneNumbers::CallingSettings]
        attr_reader :calling_settings

        # Manage Whatsapp phone numbers
        # @return [Telnyx::Resources::Whatsapp::PhoneNumbers::Profile]
        attr_reader :profile

        # Manage Whatsapp phone numbers
        # @return [Telnyx::Resources::Whatsapp::PhoneNumbers::ConversationalComponents]
        attr_reader :conversational_components

        # Manage Whatsapp phone numbers
        # @return [Telnyx::Resources::Whatsapp::PhoneNumbers::CallingRouting]
        attr_reader :calling_routing

        # Retrieve a list of the phone numbers registered for WhatsApp on your account.
        #
        # @overload list(page_number: nil, page_size: nil, request_options: {})
        #
        # @param page_number [Integer]
        # @param page_size [Integer]
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Whatsapp::WhatsappPhoneResponse>]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberListParams
        def list(params = {})
          parsed, options = Telnyx::Whatsapp::PhoneNumberListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "whatsapp/phone_numbers",
            query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::Whatsapp::WhatsappPhoneResponse,
            options: options
          )
        end

        # Delete a phone number's WhatsApp registration from your account.
        #
        # @overload delete(phone_number, request_options: {})
        #
        # @param phone_number [String] Phone number (E.164 format)
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberDeleteParams
        def delete(phone_number, params = {})
          @client.request(
            method: :delete,
            path: ["whatsapp/phone_numbers/%1$s", phone_number],
            model: NilClass,
            options: params[:request_options]
          )
        end

        # Retrieve a list of the phone numbers registered for WhatsApp on your account.
        #
        # @overload get(page_number: nil, page_size: nil, request_options: {})
        #
        # @param page_number [Integer]
        # @param page_size [Integer]
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Whatsapp::PhoneNumberGetResponse]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberGetParams
        def get(params = {})
          parsed, options = Telnyx::Whatsapp::PhoneNumberGetParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "whatsapp/phone_numbers",
            query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
            model: Telnyx::Models::Whatsapp::PhoneNumberGetResponse,
            options: options
          )
        end

        # Resend the verification code for a phone number that is being registered with
        # WhatsApp.
        #
        # @overload resend_verification(phone_number, verification_method: nil, request_options: {})
        #
        # @param phone_number [String] Phone number (E.164 format)
        #
        # @param verification_method [Symbol, Telnyx::Models::Whatsapp::PhoneNumberResendVerificationParams::VerificationMethod]
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberResendVerificationParams
        def resend_verification(phone_number, params = {})
          parsed, options = Telnyx::Whatsapp::PhoneNumberResendVerificationParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["whatsapp/phone_numbers/%1$s/resend_verification", phone_number],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # Returns whether the 24-hour conversation window is currently open for a given
        # source/destination pair. If window_active is false, only template messages may
        # be sent.
        #
        # @overload retrieve_conversation_window(phone_number, destination_number:, request_options: {})
        #
        # @param phone_number [String] Phone number (E.164 format)
        #
        # @param destination_number [String] Destination phone number in E.164 format
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowResponse]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowParams
        def retrieve_conversation_window(phone_number, params)
          parsed, options = Telnyx::Whatsapp::PhoneNumberRetrieveConversationWindowParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["whatsapp/phone_numbers/%1$s/conversation_window", phone_number],
            query: query,
            model: Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowResponse,
            options: options
          )
        end

        # Returns one WhatsApp phone number linked to the authenticated Telnyx account.
        # For a coexistence number in the `syncing` state, the response includes
        # `sync_progress`.
        #
        # @overload retrieve_phone_number(phone_number, request_options: {})
        #
        # @param phone_number [String] Phone number (E.164 format)
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::Whatsapp::PhoneNumberRetrievePhoneNumberResponse]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberRetrievePhoneNumberParams
        def retrieve_phone_number(phone_number, params = {})
          @client.request(
            method: :get,
            path: ["whatsapp/phone_numbers/%1$s", phone_number],
            model: Telnyx::Models::Whatsapp::PhoneNumberRetrievePhoneNumberResponse,
            options: params[:request_options]
          )
        end

        # Submit the verification code to complete WhatsApp registration of a phone
        # number.
        #
        # @overload verify(phone_number, code:, request_options: {})
        #
        # @param phone_number [String] Phone number (E.164 format)
        #
        # @param code [String]
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Telnyx::Models::Whatsapp::PhoneNumberVerifyParams
        def verify(phone_number, params)
          parsed, options = Telnyx::Whatsapp::PhoneNumberVerifyParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["whatsapp/phone_numbers/%1$s/verify", phone_number],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @calling_settings = Telnyx::Resources::Whatsapp::PhoneNumbers::CallingSettings.new(client: client)
          @profile = Telnyx::Resources::Whatsapp::PhoneNumbers::Profile.new(client: client)
          @conversational_components =
            Telnyx::Resources::Whatsapp::PhoneNumbers::ConversationalComponents.new(client: client)
          @calling_routing = Telnyx::Resources::Whatsapp::PhoneNumbers::CallingRouting.new(client: client)
        end
      end
    end
  end
end
