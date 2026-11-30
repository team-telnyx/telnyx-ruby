# typed: strong

module Telnyx
  module Models
    module Iam
      class APIKeyListParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Iam::APIKeyListParams, Telnyx::Internal::AnyHash)
          end

        # Keeps the keys with these statuses. One value, or several separated by commas.
        sig do
          returns(
            T.nilable(
              T::Array[Telnyx::Iam::APIKeyListParams::FilterStatus::OrSymbol]
            )
          )
        end
        attr_reader :filter_status

        sig do
          params(
            filter_status:
              T::Array[Telnyx::Iam::APIKeyListParams::FilterStatus::OrSymbol]
          ).void
        end
        attr_writer :filter_status

        # Leaves out the keys with this status.
        sig do
          returns(
            T.nilable(Telnyx::Iam::APIKeyListParams::FilterStatusNe::OrSymbol)
          )
        end
        attr_reader :filter_status_ne

        sig do
          params(
            filter_status_ne:
              Telnyx::Iam::APIKeyListParams::FilterStatusNe::OrSymbol
          ).void
        end
        attr_writer :filter_status_ne

        # Keeps the keys of this user.
        sig { returns(T.nilable(String)) }
        attr_reader :filter_user_id

        sig { params(filter_user_id: String).void }
        attr_writer :filter_user_id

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
            filter_status:
              T::Array[Telnyx::Iam::APIKeyListParams::FilterStatus::OrSymbol],
            filter_status_ne:
              Telnyx::Iam::APIKeyListParams::FilterStatusNe::OrSymbol,
            filter_user_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Keeps the keys with these statuses. One value, or several separated by commas.
          filter_status: nil,
          # Leaves out the keys with this status.
          filter_status_ne: nil,
          # Keeps the keys of this user.
          filter_user_id: nil,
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
              filter_status:
                T::Array[Telnyx::Iam::APIKeyListParams::FilterStatus::OrSymbol],
              filter_status_ne:
                Telnyx::Iam::APIKeyListParams::FilterStatusNe::OrSymbol,
              filter_user_id: String,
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
              T.all(Symbol, Telnyx::Iam::APIKeyListParams::FilterStatus)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              Telnyx::Iam::APIKeyListParams::FilterStatus::TaggedSymbol
            )
          INACTIVE =
            T.let(
              :inactive,
              Telnyx::Iam::APIKeyListParams::FilterStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Iam::APIKeyListParams::FilterStatus::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Leaves out the keys with this status.
        module FilterStatusNe
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Iam::APIKeyListParams::FilterStatusNe)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              Telnyx::Iam::APIKeyListParams::FilterStatusNe::TaggedSymbol
            )
          INACTIVE =
            T.let(
              :inactive,
              Telnyx::Iam::APIKeyListParams::FilterStatusNe::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Iam::APIKeyListParams::FilterStatusNe::TaggedSymbol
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
