# typed: strong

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
      sig { returns(Telnyx::Resources::Addresses::Actions) }
      attr_reader :actions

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
      sig do
        params(
          business_name: String,
          country_code: String,
          first_name: String,
          last_name: String,
          locality: String,
          street_address: String,
          address_book: T::Boolean,
          administrative_area: String,
          borough: String,
          customer_reference: String,
          extended_address: String,
          neighborhood: String,
          phone_number: String,
          postal_code: String,
          validate_address: T::Boolean,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::AddressCreateResponse)
      end
      def create(
        # The business name associated with the address. An address must have either a
        # first last name or a business name.
        business_name:,
        # The two-character (ISO 3166-1 alpha-2) country code of the address.
        country_code:,
        # The first name associated with the address. An address must have either a first
        # last name or a business name.
        first_name:,
        # The last name associated with the address. An address must have either a first
        # last name or a business name.
        last_name:,
        # The locality of the address. For US addresses, this corresponds to the city of
        # the address.
        locality:,
        # The primary street address information about the address.
        street_address:,
        # Indicates whether or not the address should be considered part of your list of
        # addresses that appear for regular use.
        address_book: nil,
        # The locality of the address. For US addresses, this corresponds to the state of
        # the address.
        administrative_area: nil,
        # The borough of the address. This field is not used for addresses in the US but
        # is used for some international addresses.
        borough: nil,
        # A customer reference string for customer look ups.
        customer_reference: nil,
        # Additional street address information about the address such as, but not limited
        # to, unit number or apartment number.
        extended_address: nil,
        # The neighborhood of the address. This field is not used for addresses in the US
        # but is used for some international addresses.
        neighborhood: nil,
        # The phone number associated with the address.
        phone_number: nil,
        # The postal code of the address.
        postal_code: nil,
        # Indicates whether or not the address should be validated for emergency use upon
        # creation or not. This should be left with the default value of `true` unless you
        # have used the `/addresses/actions/validate` endpoint to validate the address
        # separately prior to creation. If an address is not validated for emergency use
        # upon creation and it is not valid, it will not be able to be used for emergency
        # services. In an address record, this flag indicates whether emergency validation
        # was performed at creation: `true` means the record passed emergency validation
        # before it was created; `false` means validation was skipped during this creation
        # request, and the address may have been validated separately. This flag is not a
        # current validity status; emergency use still requires a valid address.
        validate_address: nil,
        request_options: {}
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
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::AddressRetrieveResponse)
      end
      def retrieve(
        # address ID
        id,
        request_options: {}
      )
      end

      # Returns a paginated list of the addresses on your account, with support for
      # filtering and sorting.
      sig do
        params(
          filter: Telnyx::AddressListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::AddressListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Internal::DefaultFlatPagination[Telnyx::Address])
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally:
        # filter[customer_reference][eq], filter[customer_reference][contains],
        # filter[used_as_emergency], filter[street_address][contains],
        # filter[address_book][eq]
        filter: nil,
        page_number: nil,
        page_size: nil,
        # Specifies the sort order for results. By default sorting direction is ascending.
        # To have the results sorted in descending order add the <code> -</code>
        # prefix.<br/><br/> That is: <ul>
        #
        #   <li>
        #     <code>street_address</code>: sorts the result by the
        #     <code>street_address</code> field in ascending order.
        #   </li>
        #
        #   <li>
        #     <code>-street_address</code>: sorts the result by the
        #     <code>street_address</code> field in descending order.
        #   </li>
        # </ul> <br/> If not given, results are sorted by <code>created_at</code> in descending order.
        sort: nil,
        request_options: {}
      )
      end

      # Permanently deletes the specified address from your account.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::AddressDeleteResponse)
      end
      def delete(
        # address ID
        id,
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
