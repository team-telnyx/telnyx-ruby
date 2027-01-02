# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#simulate
    class IamSimulateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute principal_id
      #   The ID of the user or service account to decide for.
      #
      #   @return [String]
      required :principal_id, String

      # @!attribute principal_type
      #   Whether the principal is a user or a service account.
      #
      #   @return [Symbol, Telnyx::Models::IamSimulateParams::PrincipalType]
      required :principal_type, enum: -> { Telnyx::IamSimulateParams::PrincipalType }

      # @!attribute requests
      #   The requests to decide.
      #
      #   @return [Array<Telnyx::Models::IamSimulateParams::Request>]
      required :requests, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::IamSimulateParams::Request] }

      # @!attribute with_role_ids
      #   The roles of the organization to decide with, in place of the principal's
      #   grants. Duplicates are removed.
      #
      #   @return [Array<String>]
      required :with_role_ids, Telnyx::Internal::Type::ArrayOf[String]

      # @!method initialize(principal_id:, principal_type:, requests:, with_role_ids:, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::IamSimulateParams} for more details.
      #
      #   @param principal_id [String] The ID of the user or service account to decide for.
      #
      #   @param principal_type [Symbol, Telnyx::Models::IamSimulateParams::PrincipalType] Whether the principal is a user or a service account.
      #
      #   @param requests [Array<Telnyx::Models::IamSimulateParams::Request>] The requests to decide.
      #
      #   @param with_role_ids [Array<String>] The roles of the organization to decide with, in place of the principal's grants
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Whether the principal is a user or a service account.
      module PrincipalType
        extend Telnyx::Internal::Type::Enum

        USER = :user
        SERVICE_ACCOUNT = :service_account

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class Request < Telnyx::Internal::Type::BaseModel
        # @!attribute action
        #   An exact action ID from the catalog. A wildcard is refused.
        #
        #   @return [String]
        required :action, String

        # @!attribute auth_method
        #   Authentication method of the hypothetical request. Actual API-key scopes are not
        #   evaluated.
        #
        #   @return [Symbol, Telnyx::Models::IamSimulateParams::Request::AuthMethod]
        required :auth_method, enum: -> { Telnyx::IamSimulateParams::Request::AuthMethod }

        # @!attribute ip
        #   The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
        #   it, a matching statement with an IP condition counts as a deny.
        #
        #   @return [String, nil]
        optional :ip, String, nil?: true

        # @!method initialize(action:, auth_method:, ip: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::IamSimulateParams::Request} for more details.
        #
        #   @param action [String] An exact action ID from the catalog. A wildcard is refused.
        #
        #   @param auth_method [Symbol, Telnyx::Models::IamSimulateParams::Request::AuthMethod] Authentication method of the hypothetical request. Actual API-key scopes are not
        #
        #   @param ip [String, nil] The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without it

        # Authentication method of the hypothetical request. Actual API-key scopes are not
        # evaluated.
        #
        # @see Telnyx::Models::IamSimulateParams::Request#auth_method
        module AuthMethod
          extend Telnyx::Internal::Type::Enum

          V2_API_KEY = :v2_api_key
          OAUTH2 = :oauth2
          SERVICE_ACCOUNT_TOKEN = :service_account_token
          WORKLOAD_IDENTITY_TOKEN = :workload_identity_token

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
