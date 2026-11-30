# typed: strong

module Telnyx
  module Models
    module Iam
      class ServiceAccountListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Iam::ServiceAccountListParams,
              Telnyx::Internal::AnyHash
            )
          end

        # Keeps the service accounts whose name contains this text, without regard to
        # case.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_name_contains

        sig { params(filter_name_contains: String).void }
        attr_writer :filter_name_contains

        # Keeps the service accounts with these statuses. One value, or several separated
        # by commas.
        sig do
          returns(
            T.nilable(
              T::Array[
                Telnyx::Iam::ServiceAccountListParams::FilterStatus::OrSymbol
              ]
            )
          )
        end
        attr_reader :filter_status

        sig do
          params(
            filter_status:
              T::Array[
                Telnyx::Iam::ServiceAccountListParams::FilterStatus::OrSymbol
              ]
          ).void
        end
        attr_writer :filter_status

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
            filter_name_contains: String,
            filter_status:
              T::Array[
                Telnyx::Iam::ServiceAccountListParams::FilterStatus::OrSymbol
              ],
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Keeps the service accounts whose name contains this text, without regard to
          # case.
          filter_name_contains: nil,
          # Keeps the service accounts with these statuses. One value, or several separated
          # by commas.
          filter_status: nil,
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
              filter_name_contains: String,
              filter_status:
                T::Array[
                  Telnyx::Iam::ServiceAccountListParams::FilterStatus::OrSymbol
                ],
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        module FilterStatus
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Iam::ServiceAccountListParams::FilterStatus)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              Telnyx::Iam::ServiceAccountListParams::FilterStatus::TaggedSymbol
            )
          INACTIVE =
            T.let(
              :inactive,
              Telnyx::Iam::ServiceAccountListParams::FilterStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Iam::ServiceAccountListParams::FilterStatus::TaggedSymbol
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
