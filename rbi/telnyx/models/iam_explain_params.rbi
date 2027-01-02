# typed: strong

module Telnyx
  module Models
    class IamExplainParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::IamExplainParams, Telnyx::Internal::AnyHash)
        end

      # An exact action ID from the catalog. A wildcard is refused.
      sig { returns(String) }
      attr_accessor :action

      # Authentication method of the hypothetical request. Actual API-key scopes are not
      # evaluated.
      sig { returns(Telnyx::IamExplainParams::AuthMethod::OrSymbol) }
      attr_accessor :auth_method

      # The ID of the user or service account to decide for.
      sig { returns(String) }
      attr_accessor :principal_id

      # Whether the principal is a user or a service account.
      sig { returns(Telnyx::IamExplainParams::PrincipalType::OrSymbol) }
      attr_accessor :principal_type

      # The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
      # it, a matching statement with an IP condition counts as a deny.
      sig { returns(T.nilable(String)) }
      attr_accessor :ip

      sig do
        params(
          action: String,
          auth_method: Telnyx::IamExplainParams::AuthMethod::OrSymbol,
          principal_id: String,
          principal_type: Telnyx::IamExplainParams::PrincipalType::OrSymbol,
          ip: T.nilable(String),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # An exact action ID from the catalog. A wildcard is refused.
        action:,
        # Authentication method of the hypothetical request. Actual API-key scopes are not
        # evaluated.
        auth_method:,
        # The ID of the user or service account to decide for.
        principal_id:,
        # Whether the principal is a user or a service account.
        principal_type:,
        # The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
        # it, a matching statement with an IP condition counts as a deny.
        ip: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            action: String,
            auth_method: Telnyx::IamExplainParams::AuthMethod::OrSymbol,
            principal_id: String,
            principal_type: Telnyx::IamExplainParams::PrincipalType::OrSymbol,
            ip: T.nilable(String),
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Authentication method of the hypothetical request. Actual API-key scopes are not
      # evaluated.
      module AuthMethod
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::IamExplainParams::AuthMethod) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        V2_API_KEY =
          T.let(:v2_api_key, Telnyx::IamExplainParams::AuthMethod::TaggedSymbol)
        OAUTH2 =
          T.let(:oauth2, Telnyx::IamExplainParams::AuthMethod::TaggedSymbol)
        SERVICE_ACCOUNT_TOKEN =
          T.let(
            :service_account_token,
            Telnyx::IamExplainParams::AuthMethod::TaggedSymbol
          )
        WORKLOAD_IDENTITY_TOKEN =
          T.let(
            :workload_identity_token,
            Telnyx::IamExplainParams::AuthMethod::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::IamExplainParams::AuthMethod::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Whether the principal is a user or a service account.
      module PrincipalType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::IamExplainParams::PrincipalType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        USER =
          T.let(:user, Telnyx::IamExplainParams::PrincipalType::TaggedSymbol)
        SERVICE_ACCOUNT =
          T.let(
            :service_account,
            Telnyx::IamExplainParams::PrincipalType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::IamExplainParams::PrincipalType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
