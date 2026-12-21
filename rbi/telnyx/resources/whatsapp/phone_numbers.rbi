# typed: strong

module Telnyx
  module Resources
    class Whatsapp
      # Manage Whatsapp phone numbers
      class PhoneNumbers
        # Manage Whatsapp phone numbers
        sig do
          returns(Telnyx::Resources::Whatsapp::PhoneNumbers::CallingSettings)
        end
        attr_reader :calling_settings

        # Manage Whatsapp phone numbers
        sig { returns(Telnyx::Resources::Whatsapp::PhoneNumbers::Profile) }
        attr_reader :profile

        # Manage Whatsapp phone numbers
        sig do
          returns(
            Telnyx::Resources::Whatsapp::PhoneNumbers::ConversationalComponents
          )
        end
        attr_reader :conversational_components

        # Manage Whatsapp phone numbers
        sig do
          returns(Telnyx::Resources::Whatsapp::PhoneNumbers::CallingRouting)
        end
        attr_reader :calling_routing

        # Retrieve a list of the phone numbers registered for WhatsApp on your account.
        sig do
          params(
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[
              Telnyx::Whatsapp::WhatsappPhoneResponse
            ]
          )
        end
        def list(page_number: nil, page_size: nil, request_options: {})
        end

        # Delete a phone number's WhatsApp registration from your account.
        sig do
          params(
            phone_number: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def delete(
          # Phone number (E.164 format)
          phone_number,
          request_options: {}
        )
        end

        # Retrieve a list of the phone numbers registered for WhatsApp on your account.
        sig do
          params(
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Whatsapp::PhoneNumberGetResponse)
        end
        def get(page_number: nil, page_size: nil, request_options: {})
        end

        # Resend the verification code for a phone number that is being registered with
        # WhatsApp.
        sig do
          params(
            phone_number: String,
            verification_method:
              Telnyx::Whatsapp::PhoneNumberResendVerificationParams::VerificationMethod::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def resend_verification(
          # Phone number (E.164 format)
          phone_number,
          verification_method: nil,
          request_options: {}
        )
        end

        # Returns whether the 24-hour conversation window is currently open for a given
        # source/destination pair. If window_active is false, only template messages may
        # be sent.
        sig do
          params(
            phone_number: String,
            destination_number: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Models::Whatsapp::PhoneNumberRetrieveConversationWindowResponse
          )
        end
        def retrieve_conversation_window(
          # Phone number (E.164 format)
          phone_number,
          # Destination phone number in E.164 format
          destination_number:,
          request_options: {}
        )
        end

        # Returns one WhatsApp phone number linked to the authenticated Telnyx account.
        # For a coexistence number in the `syncing` state, the response includes
        # `sync_progress`.
        sig do
          params(
            phone_number: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Models::Whatsapp::PhoneNumberRetrievePhoneNumberResponse
          )
        end
        def retrieve_phone_number(
          # Phone number (E.164 format)
          phone_number,
          request_options: {}
        )
        end

        # Submit the verification code to complete WhatsApp registration of a phone
        # number.
        sig do
          params(
            phone_number: String,
            code: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).void
        end
        def verify(
          # Phone number (E.164 format)
          phone_number,
          code:,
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
end
