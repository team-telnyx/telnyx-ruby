# frozen_string_literal: true

module Telnyx
  module Resources
    class PhoneNumbers
      # Configure your phone numbers
      class Actions
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::PhoneNumbers::ActionChangeBundleStatusParams} for more details.
        #
        # Adds the specified phone number to a bundle or removes it from a bundle
        # according to the requested status change. The response contains the phone number
        # with its updated bundle state.
        #
        # @overload change_bundle_status(id, bundle_id:, request_options: {})
        #
        # @param id [String] Identifies the resource.
        #
        # @param bundle_id [String, nil] The new bundle_id setting for the number. If you are assigning the number to a b
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::PhoneNumbers::ActionChangeBundleStatusResponse]
        #
        # @see Telnyx::Models::PhoneNumbers::ActionChangeBundleStatusParams
        def change_bundle_status(id, params)
          parsed, options = Telnyx::PhoneNumbers::ActionChangeBundleStatusParams.dump_request(params)
          @client.request(
            method: :patch,
            path: ["phone_numbers/%1$s/actions/bundle_status_change", id],
            body: parsed,
            model: Telnyx::Models::PhoneNumbers::ActionChangeBundleStatusResponse,
            options: options
          )
        end

        # Associates emergency-service settings with the specified phone number. The
        # operation returns the updated phone-number configuration when completed
        # immediately or an accepted state when processing continues asynchronously.
        #
        # @overload enable_emergency(id, emergency_address_id:, emergency_enabled:, request_options: {})
        #
        # @param id [String] Identifies the resource.
        #
        # @param emergency_address_id [String] Identifies the address to be used with emergency services.
        #
        # @param emergency_enabled [Boolean] Indicates whether to enable emergency services on this number.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::PhoneNumbers::ActionEnableEmergencyResponse]
        #
        # @see Telnyx::Models::PhoneNumbers::ActionEnableEmergencyParams
        def enable_emergency(id, params)
          parsed, options = Telnyx::PhoneNumbers::ActionEnableEmergencyParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["phone_numbers/%1$s/actions/enable_emergency", id],
            body: parsed,
            model: Telnyx::Models::PhoneNumbers::ActionEnableEmergencyResponse,
            options: options
          )
        end

        # Disable dynamic emergency calling with PIDF-LO MIME on this phone number. If
        # standard emergency calling is active, its registered address and configuration
        # stay in effect. Send the request without a body.
        #
        # @overload update_disable_pidflo_mime(id, request_options: {})
        #
        # @param id [String] Identifies the resource.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::PhoneNumbers::ActionUpdateDisablePidfloMimeResponse]
        #
        # @see Telnyx::Models::PhoneNumbers::ActionUpdateDisablePidfloMimeParams
        def update_disable_pidflo_mime(id, params = {})
          @client.request(
            method: :patch,
            path: ["phone_numbers/%1$s/actions/disable_pidflo_mime", id],
            model: Telnyx::Models::PhoneNumbers::ActionUpdateDisablePidfloMimeResponse,
            options: params[:request_options]
          )
        end

        # Enable dynamic emergency calling so the caller can supply a location in a
        # PIDF-LO MIME attachment in the SIP INVITE. The account must have accepted the
        # emergency calling terms, and the number must be eligible for updates. Numbers
        # using Operator Connect dynamic emergency calling are ineligible. Standard
        # emergency calling can remain active. Send the request without a body.
        #
        # @overload update_enable_pidflo_mime(id, request_options: {})
        #
        # @param id [String] Identifies the resource.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::PhoneNumbers::ActionUpdateEnablePidfloMimeResponse]
        #
        # @see Telnyx::Models::PhoneNumbers::ActionUpdateEnablePidfloMimeParams
        def update_enable_pidflo_mime(id, params = {})
          @client.request(
            method: :patch,
            path: ["phone_numbers/%1$s/actions/enable_pidflo_mime", id],
            model: Telnyx::Models::PhoneNumbers::ActionUpdateEnablePidfloMimeResponse,
            options: params[:request_options]
          )
        end

        # Verifies ownership of the provided phone numbers and returns a mapping of
        # numbers to their IDs, plus a list of numbers not found in the account.
        #
        # @overload verify_ownership(phone_numbers:, request_options: {})
        #
        # @param phone_numbers [Array<String>] Array of phone numbers to verify ownership for
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::PhoneNumbers::ActionVerifyOwnershipResponse]
        #
        # @see Telnyx::Models::PhoneNumbers::ActionVerifyOwnershipParams
        def verify_ownership(params)
          parsed, options = Telnyx::PhoneNumbers::ActionVerifyOwnershipParams.dump_request(params)
          @client.request(
            method: :post,
            path: "phone_numbers/actions/verify_ownership",
            body: parsed,
            model: Telnyx::Models::PhoneNumbers::ActionVerifyOwnershipResponse,
            options: options
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
