# typed: strong

module Telnyx
  module Models
    class IamSimulateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Telnyx::IamSimulateParams, Telnyx::Internal::AnyHash)
        end

      # The ID of the user or service account to decide for.
      sig { returns(String) }
      attr_accessor :principal_id

      # Whether the principal is a user or a service account.
      sig { returns(Telnyx::IamSimulateParams::PrincipalType::OrSymbol) }
      attr_accessor :principal_type

      # The requests to decide.
      sig { returns(T::Array[Telnyx::IamSimulateParams::Request]) }
      attr_accessor :requests

      # The roles of the organization to decide with, in place of the principal's
      # grants. Duplicates are removed.
      sig { returns(T::Array[String]) }
      attr_accessor :with_role_ids

      sig do
        params(
          principal_id: String,
          principal_type: Telnyx::IamSimulateParams::PrincipalType::OrSymbol,
          requests: T::Array[Telnyx::IamSimulateParams::Request::OrHash],
          with_role_ids: T::Array[String],
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the user or service account to decide for.
        principal_id:,
        # Whether the principal is a user or a service account.
        principal_type:,
        # The requests to decide.
        requests:,
        # The roles of the organization to decide with, in place of the principal's
        # grants. Duplicates are removed.
        with_role_ids:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            principal_id: String,
            principal_type: Telnyx::IamSimulateParams::PrincipalType::OrSymbol,
            requests: T::Array[Telnyx::IamSimulateParams::Request],
            with_role_ids: T::Array[String],
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Whether the principal is a user or a service account.
      module PrincipalType
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::IamSimulateParams::PrincipalType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        USER =
          T.let(:user, Telnyx::IamSimulateParams::PrincipalType::TaggedSymbol)
        SERVICE_ACCOUNT =
          T.let(
            :service_account,
            Telnyx::IamSimulateParams::PrincipalType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::IamSimulateParams::PrincipalType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Request < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::IamSimulateParams::Request, Telnyx::Internal::AnyHash)
          end

        # An exact action ID from the catalog. A wildcard is refused.
        sig { returns(String) }
        attr_accessor :action

        # Authentication method of the hypothetical request. Actual API-key scopes are not
        # evaluated.
        sig do
          returns(Telnyx::IamSimulateParams::Request::AuthMethod::OrSymbol)
        end
        attr_accessor :auth_method

        # The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
        # it, a matching statement with an IP condition counts as a deny.
        sig { returns(T.nilable(String)) }
        attr_accessor :ip

        sig do
          params(
            action: String,
            auth_method:
              Telnyx::IamSimulateParams::Request::AuthMethod::OrSymbol,
            ip: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # An exact action ID from the catalog. A wildcard is refused.
          action:,
          # Authentication method of the hypothetical request. Actual API-key scopes are not
          # evaluated.
          auth_method:,
          # The client IPv4 or IPv6 address to decide for, without a CIDR prefix. Without
          # it, a matching statement with an IP condition counts as a deny.
          ip: nil
        )
        end

        sig do
          override.returns(
            {
              action: String,
              auth_method:
                Telnyx::IamSimulateParams::Request::AuthMethod::OrSymbol,
              ip: T.nilable(String)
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
            T.type_alias do
              T.all(Symbol, Telnyx::IamSimulateParams::Request::AuthMethod)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          V2_API_KEY =
            T.let(
              :v2_api_key,
              Telnyx::IamSimulateParams::Request::AuthMethod::TaggedSymbol
            )
          OAUTH2 =
            T.let(
              :oauth2,
              Telnyx::IamSimulateParams::Request::AuthMethod::TaggedSymbol
            )
          SERVICE_ACCOUNT_TOKEN =
            T.let(
              :service_account_token,
              Telnyx::IamSimulateParams::Request::AuthMethod::TaggedSymbol
            )
          WORKLOAD_IDENTITY_TOKEN =
            T.let(
              :workload_identity_token,
              Telnyx::IamSimulateParams::Request::AuthMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::IamSimulateParams::Request::AuthMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
