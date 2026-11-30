# typed: strong

module Telnyx
  module Models
    module Iam
      module ServiceAccounts
        class TokenListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Iam::ServiceAccounts::TokenListParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          # Keeps the tokens whose name contains this text, without regard to case.
          sig { returns(T.nilable(String)) }
          attr_reader :filter_name_contains

          sig { params(filter_name_contains: String).void }
          attr_writer :filter_name_contains

          # Keeps the tokens with these statuses. One value, or several separated by commas.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::OrSymbol
                ]
              )
            )
          end
          attr_reader :filter_status

          sig do
            params(
              filter_status:
                T::Array[
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::OrSymbol
                ]
            ).void
          end
          attr_writer :filter_status

          # Keeps the tokens with at least one of these tags. Repeat the parameter for each
          # tag.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :filter_tags_overlaps

          sig { params(filter_tags_overlaps: T::Array[String]).void }
          attr_writer :filter_tags_overlaps

          # `true` keeps the tokens that have authenticated a request, and `false` the
          # tokens never used.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :filter_used

          sig { params(filter_used: T::Boolean).void }
          attr_writer :filter_used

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
              id: String,
              filter_name_contains: String,
              filter_status:
                T::Array[
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::OrSymbol
                ],
              filter_tags_overlaps: T::Array[String],
              filter_used: T::Boolean,
              page_number: Integer,
              page_size: Integer,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            # Keeps the tokens whose name contains this text, without regard to case.
            filter_name_contains: nil,
            # Keeps the tokens with these statuses. One value, or several separated by commas.
            filter_status: nil,
            # Keeps the tokens with at least one of these tags. Repeat the parameter for each
            # tag.
            filter_tags_overlaps: nil,
            # `true` keeps the tokens that have authenticated a request, and `false` the
            # tokens never used.
            filter_used: nil,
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
                id: String,
                filter_name_contains: String,
                filter_status:
                  T::Array[
                    Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::OrSymbol
                  ],
                filter_tags_overlaps: T::Array[String],
                filter_used: T::Boolean,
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
                T.all(
                  Symbol,
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACTIVE =
              T.let(
                :active,
                Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::TaggedSymbol
              )
            INACTIVE =
              T.let(
                :inactive,
                Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Iam::ServiceAccounts::TokenListParams::FilterStatus::TaggedSymbol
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
end
