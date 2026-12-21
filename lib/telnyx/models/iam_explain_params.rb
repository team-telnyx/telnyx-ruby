# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::Iam#explain
    class IamExplainParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute action
      #   An exact action ID from the catalog. A wildcard is refused.
      #
      #   @return [String]
      required :action, String

      # @!attribute auth_method
      #   Authentication method of the hypothetical request. Actual API-key scopes are not
      #   evaluated.
      #
      #   @return [Symbol, Telnyx::Models::IamExplainParams::AuthMethod]
      required :auth_method, enum: -> { Telnyx::IamExplainParams::AuthMethod }

      # @!attribute principal_id
      #   The ID of the user or service account to decide for.
      #
      #   @return [String]
      required :principal_id, String

      # @!attribute principal_type
      #   Whether the principal is a user or a service account.
      #
      #   @return [Symbol, Telnyx::Models::IamExplainParams::PrincipalType]
      required :principal_type, enum: -> { Telnyx::IamExplainParams::PrincipalType }

      # @!attribute ip
      #   The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
      #   it, a matching statement with an IP condition counts as a deny.
      #
      #   @return [String, nil]
      optional :ip, String, nil?: true

      # @!method initialize(action:, auth_method:, principal_id:, principal_type:, ip: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::IamExplainParams} for more details.
      #
      #   @param action [String] An exact action ID from the catalog. A wildcard is refused.
      #
      #   @param auth_method [Symbol, Telnyx::Models::IamExplainParams::AuthMethod] Authentication method of the hypothetical request. Actual API-key scopes are not
      #
      #   @param principal_id [String] The ID of the user or service account to decide for.
      #
      #   @param principal_type [Symbol, Telnyx::Models::IamExplainParams::PrincipalType] Whether the principal is a user or a service account.
      #
      #   @param ip [String, nil] The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without it
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # Authentication method of the hypothetical request. Actual API-key scopes are not
      # evaluated.
      module AuthMethod
        extend Telnyx::Internal::Type::Enum

        V2_API_KEY = :v2_api_key
        OAUTH2 = :oauth2
        SERVICE_ACCOUNT_TOKEN = :service_account_token
        WORKLOAD_IDENTITY_TOKEN = :workload_identity_token

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Whether the principal is a user or a service account.
      module PrincipalType
        extend Telnyx::Internal::Type::Enum

        USER = :user
        SERVICE_ACCOUNT = :service_account

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
