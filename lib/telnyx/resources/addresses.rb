# frozen_string_literal: true

module Telnyx
  module Resources
    # Operations to work with Address records. Address records are emergency-validated
    # addresses meant to be associated with phone numbers. They are validated for
    # emergency usage purposes at creation time, although you may validate them
    # separately with a custom workflow using the ValidateAddress operation
    # separately. Address records are not usable for physical orders, such as for
    # Telnyx SIM cards, please use UserAddress for that. It is not possible to
    # entirely skip emergency service validation for Address records; if an emergency
    # provider for a phone number rejects the address then it cannot be used on a
    # phone number. To prevent records from getting out of sync, Address records are
    # immutable and cannot be altered once created. If you realize you need to alter
    # an address, a new record must be created with the differing address.
    class Addresses
      # Operations to work with Address records. Address records are emergency-validated
      # addresses meant to be associated with phone numbers. They are validated for
      # emergency usage purposes at creation time, although you may validate them
      # separately with a custom workflow using the ValidateAddress operation
      # separately. Address records are not usable for physical orders, such as for
      # Telnyx SIM cards, please use UserAddress for that. It is not possible to
      # entirely skip emergency service validation for Address records; if an emergency
      # provider for a phone number rejects the address then it cannot be used on a
      # phone number. To prevent records from getting out of sync, Address records are
      # immutable and cannot be altered once created. If you realize you need to alter
      # an address, a new record must be created with the differing address.
      # @return [Telnyx::Resources::Addresses::Actions]
      attr_reader :actions

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::AddressCreateParams} for more details.
      #
      # Creates a new address on your account from the provided details, for use with
      # services that require a physical address such as emergency calling and
      # regulatory compliance.
      #
      # By default, the new record is validated for emergency use at creation time. If
      # the address fails validation, no record is created and the request is rejected
      # with a 422 response; the `errors` array includes a suggested value for each
      # offending field when one is available.
      #
      # Set `validate_address` to `false` to skip validation at creation, for example
      # when the address was already validated with the Validate an address action. The
      # record is then created without emergency validation: if it is not valid it will
      # not be able to be used for emergency services (such as a phone number's
      # emergency address), and because address records cannot be updated, a new record
      # has to be created to correct it.
      #
      # @overload create(business_name:, country_code:, first_name:, last_name:, locality:, street_address:, address_book: nil, administrative_area: nil, borough: nil, customer_reference: nil, extended_address: nil, neighborhood: nil, phone_number: nil, postal_code: nil, validate_address: nil, request_options: {})
      #
      # @param business_name [String] The business name associated with the address. An address must have either a fir
      #
      # @param country_code [String] The two-character (ISO 3166-1 alpha-2) country code of the address.
      #
      # @param first_name [String] The first name associated with the address. An address must have either a first
      #
      # @param last_name [String] The last name associated with the address. An address must have either a first l
      #
      # @param locality [String] The locality of the address. For US addresses, this corresponds to the city of t
      #
      # @param street_address [String] The primary street address information about the address.
      #
      # @param address_book [Boolean] Indicates whether or not the address should be considered part of your list of a
      #
      # @param administrative_area [String] The locality of the address. For US addresses, this corresponds to the state of
      #
      # @param borough [String] The borough of the address. This field is not used for addresses in the US but i
      #
      # @param customer_reference [String] A customer reference string for customer look ups.
      #
      # @param extended_address [String] Additional street address information about the address such as, but not limited
      #
      # @param neighborhood [String] The neighborhood of the address. This field is not used for addresses in the US
      #
      # @param phone_number [String] The phone number associated with the address.
      #
      # @param postal_code [String] The postal code of the address.
      #
      # @param validate_address [Boolean] Indicates whether or not the address should be validated for emergency use upon
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AddressCreateResponse]
      #
      # @see Telnyx::Models::AddressCreateParams
      def create(params)
        parsed, options = Telnyx::AddressCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "addresses",
          body: parsed,
          model: Telnyx::Models::AddressCreateResponse,
          options: options
        )
      end

      # Retrieves the details of an existing address.
      #
      # ### Get the emergency address for a phone number
      #
      # Retrieve the phone number first. If its `emergency_address_id` is set, use that
      # value as the address ID for this request.
      #
      # See
      # [Retrieve a phone number](https://developers.telnyx.com/api-reference/phone-number-configurations/retrieve-a-phone-number).
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] address ID
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AddressRetrieveResponse]
      #
      # @see Telnyx::Models::AddressRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["addresses/%1$s", id],
          model: Telnyx::Models::AddressRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::AddressListParams} for more details.
      #
      # Returns a paginated list of the addresses on your account, with support for
      # filtering and sorting.
      #
      # @overload list(filter: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::AddressListParams::Filter] Consolidated filter parameter (deepObject style). Originally: filter[customer_re
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param sort [Symbol, Telnyx::Models::AddressListParams::Sort] Specifies the sort order for results. By default sorting direction is ascending.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::Address>]
      #
      # @see Telnyx::Models::AddressListParams
      def list(params = {})
        parsed, options = Telnyx::AddressListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "addresses",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::Address,
          options: options
        )
      end

      # Permanently deletes the specified address from your account.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] address ID
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AddressDeleteResponse]
      #
      # @see Telnyx::Models::AddressDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["addresses/%1$s", id],
          model: Telnyx::Models::AddressDeleteResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @actions = Telnyx::Resources::Addresses::Actions.new(client: client)
      end
    end
  end
end
