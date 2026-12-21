# typed: strong

module Telnyx
  module Models
    module Iam
      class GrantListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::GrantListParams, Telnyx::Internal::AnyHash)
          end

        # Keeps the grants to this user or service account.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_principal_id

        sig { params(filter_principal_id: String).void }
        attr_writer :filter_principal_id

        # Keep grants for this principal type: `user`, `service_account`, or `group`.
        sig do
          returns(
            T.nilable(
              Telnyx::Iam::GrantListParams::FilterPrincipalType::OrSymbol
            )
          )
        end
        attr_reader :filter_principal_type

        sig do
          params(
            filter_principal_type:
              Telnyx::Iam::GrantListParams::FilterPrincipalType::OrSymbol
          ).void
        end
        attr_writer :filter_principal_type

        # Keeps the grants of this role.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_role_id

        sig { params(filter_role_id: String).void }
        attr_writer :filter_role_id

        # The page to return, counting from 1.
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_number

        sig { params(page_number: Integer).void }
        attr_writer :page_number

        # The number of results per page.
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        sig do
          params(
            filter_principal_id: String,
            filter_principal_type:
              Telnyx::Iam::GrantListParams::FilterPrincipalType::OrSymbol,
            filter_role_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Keeps the grants to this user or service account.
          filter_principal_id: nil,
          # Keep grants for this principal type: `user`, `service_account`, or `group`.
          filter_principal_type: nil,
          # Keeps the grants of this role.
          filter_role_id: nil,
          # The page to return, counting from 1.
          page_number: nil,
          # The number of results per page.
          page_size: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              filter_principal_id: String,
              filter_principal_type:
                Telnyx::Iam::GrantListParams::FilterPrincipalType::OrSymbol,
              filter_role_id: String,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        # Keep grants for this principal type: `user`, `service_account`, or `group`.
        module FilterPrincipalType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Iam::GrantListParams::FilterPrincipalType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER =
            T.let(
              :user,
              Telnyx::Iam::GrantListParams::FilterPrincipalType::TaggedSymbol
            )
          SERVICE_ACCOUNT =
            T.let(
              :service_account,
              Telnyx::Iam::GrantListParams::FilterPrincipalType::TaggedSymbol
            )
          GROUP =
            T.let(
              :group,
              Telnyx::Iam::GrantListParams::FilterPrincipalType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Iam::GrantListParams::FilterPrincipalType::TaggedSymbol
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
