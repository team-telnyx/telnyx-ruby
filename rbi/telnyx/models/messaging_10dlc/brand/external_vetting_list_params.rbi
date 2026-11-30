# typed: strong

module Telnyx
  module Models
    module Messaging10dlc
      module Brand
        class ExternalVettingListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :brand_id

          # Filter vetting records by status. Repeat the parameter to include multiple
          # statuses, for example `?vettingStatus=ACTIVE&vettingStatus=EXPIRED`.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::OrSymbol
                ]
              )
            )
          end
          attr_reader :vetting_status

          sig do
            params(
              vetting_status:
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::OrSymbol
                ]
            ).void
          end
          attr_writer :vetting_status

          sig do
            params(
              brand_id: String,
              vetting_status:
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::OrSymbol
                ],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            brand_id:,
            # Filter vetting records by status. Repeat the parameter to include multiple
            # statuses, for example `?vettingStatus=ACTIVE&vettingStatus=EXPIRED`.
            vetting_status: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                brand_id: String,
                vetting_status:
                  T::Array[
                    Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::OrSymbol
                  ],
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          module VettingStatus
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PENDING =
              T.let(
                :PENDING,
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
              )
            UNSCORE =
              T.let(
                :UNSCORE,
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
              )
            ACTIVE =
              T.let(
                :ACTIVE,
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
              )
            FAILED =
              T.let(
                :FAILED,
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :EXPIRED,
                Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::TaggedSymbol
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
