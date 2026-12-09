# typed: strong

module Telnyx
  module Resources
    class PhoneNumbers
      # Configure your phone numbers
      class Messaging
        # Returns the messaging product and messaging-profile assignment for the specified
        # phone number.
        sig do
          params(
            id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::PhoneNumbers::MessagingRetrieveResponse)
        end
        def retrieve(
          # Identifies the type of resource.
          id,
          request_options: {}
        )
        end

        # Updates the messaging product, messaging profile, or both for the specified
        # phone number.
        sig do
          params(
            id: String,
            messaging_product: String,
            messaging_profile_id: String,
            tags: T::Array[String],
            test_mode: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::PhoneNumbers::MessagingUpdateResponse)
        end
        def update(
          # The phone number to update.
          id,
          # Configure the messaging product for this number:
          #
          # - Omit this field or set its value to `null` to keep the current value.
          # - Set this field to a quoted product ID to set this phone number to that product
          messaging_product: nil,
          # Configure the messaging profile this phone number is assigned to:
          #
          # - Omit this field or set its value to `null` to keep the current value.
          # - Set this field to `""` to unassign the number from its messaging profile
          # - Set this field to a quoted UUID of a messaging profile to assign this number
          #   to that messaging profile
          messaging_profile_id: nil,
          # Tags to set on this phone number.
          tags: nil,
          # If true, one can send test messages from this number to the verified phone
          # number.
          test_mode: nil,
          request_options: {}
        )
        end

        # Returns phone numbers with their current messaging product and messaging-profile
        # assignments.
        sig do
          params(
            filter_messaging_profile_id: String,
            filter_phone_number: String,
            filter_phone_number_contains: String,
            filter_type:
              Telnyx::PhoneNumbers::MessagingListParams::FilterType::OrSymbol,
            page_number: Integer,
            page_size: Integer,
            sort_phone_number:
              Telnyx::PhoneNumbers::MessagingListParams::SortPhoneNumber::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[
              Telnyx::PhoneNumberWithMessagingSettings
            ]
          )
        end
        def list(
          # Filter by messaging profile ID.
          filter_messaging_profile_id: nil,
          # Filter by exact phone number (supports comma-separated list).
          filter_phone_number: nil,
          # Filter by phone number substring.
          filter_phone_number_contains: nil,
          # Filter by phone number type.
          filter_type: nil,
          page_number: nil,
          page_size: nil,
          # Sort by phone number.
          sort_phone_number: nil,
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
