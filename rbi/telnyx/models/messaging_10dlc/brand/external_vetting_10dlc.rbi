# typed: strong

module Telnyx
  module Models
    module Messaging10dlc
      module Brand
        class ExternalVetting10dlc < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc,
                Telnyx::Internal::AnyHash
              )
            end

          # Vetting submission date. This is the date when the vetting request is generated
          # in ISO 8601 format.
          sig { returns(T.nilable(String)) }
          attr_reader :create_date

          sig { params(create_date: String).void }
          attr_writer :create_date

          # External vetting provider ID for the brand.
          sig { returns(T.nilable(String)) }
          attr_reader :evp_id

          sig { params(evp_id: String).void }
          attr_writer :evp_id

          # Date the vet actually expired, in ISO 8601 format. Null while the record is
          # active, and can also be null on some expired records.
          sig { returns(T.nilable(Time)) }
          attr_accessor :expiration_date

          # Expiry date assigned to the vet by the vetting provider, in ISO 8601 format.
          # This may differ from the date the vet actually expired (see expirationDate).
          sig { returns(T.nilable(Time)) }
          attr_accessor :valid_until

          # Vetting effective date. This is the date when vetting was completed, or the
          # starting effective date in ISO 8601 format. If this date is missing, then the
          # vetting was not complete or not valid.
          sig { returns(T.nilable(String)) }
          attr_reader :vetted_date

          sig { params(vetted_date: String).void }
          attr_writer :vetted_date

          # Identifies the vetting classification.
          sig { returns(T.nilable(String)) }
          attr_reader :vetting_class

          sig { params(vetting_class: String).void }
          attr_writer :vetting_class

          # Unique ID that identifies a vetting transaction performed by a vetting provider.
          # This ID is provided by the vetting provider at time of vetting.
          sig { returns(T.nilable(String)) }
          attr_reader :vetting_id

          sig { params(vetting_id: String).void }
          attr_writer :vetting_id

          # Vetting score ranging from 0-100.
          sig { returns(T.nilable(Integer)) }
          attr_reader :vetting_score

          sig { params(vetting_score: Integer).void }
          attr_writer :vetting_score

          # Status of the vetting record.
          sig do
            returns(
              T.nilable(
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )
            )
          end
          attr_reader :vetting_status

          sig do
            params(
              vetting_status:
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::OrSymbol
            ).void
          end
          attr_writer :vetting_status

          # Required by some providers for vetting record confirmation.
          sig { returns(T.nilable(String)) }
          attr_reader :vetting_token

          sig { params(vetting_token: String).void }
          attr_writer :vetting_token

          sig do
            params(
              create_date: String,
              evp_id: String,
              expiration_date: T.nilable(Time),
              valid_until: T.nilable(Time),
              vetted_date: String,
              vetting_class: String,
              vetting_id: String,
              vetting_score: Integer,
              vetting_status:
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::OrSymbol,
              vetting_token: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Vetting submission date. This is the date when the vetting request is generated
            # in ISO 8601 format.
            create_date: nil,
            # External vetting provider ID for the brand.
            evp_id: nil,
            # Date the vet actually expired, in ISO 8601 format. Null while the record is
            # active, and can also be null on some expired records.
            expiration_date: nil,
            # Expiry date assigned to the vet by the vetting provider, in ISO 8601 format.
            # This may differ from the date the vet actually expired (see expirationDate).
            valid_until: nil,
            # Vetting effective date. This is the date when vetting was completed, or the
            # starting effective date in ISO 8601 format. If this date is missing, then the
            # vetting was not complete or not valid.
            vetted_date: nil,
            # Identifies the vetting classification.
            vetting_class: nil,
            # Unique ID that identifies a vetting transaction performed by a vetting provider.
            # This ID is provided by the vetting provider at time of vetting.
            vetting_id: nil,
            # Vetting score ranging from 0-100.
            vetting_score: nil,
            # Status of the vetting record.
            vetting_status: nil,
            # Required by some providers for vetting record confirmation.
            vetting_token: nil
          )
          end

          sig do
            override.returns(
              {
                create_date: String,
                evp_id: String,
                expiration_date: T.nilable(Time),
                valid_until: T.nilable(Time),
                vetted_date: String,
                vetting_class: String,
                vetting_id: String,
                vetting_score: Integer,
                vetting_status:
                  Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol,
                vetting_token: String
              }
            )
          end
          def to_hash
          end

          # Status of the vetting record.
          module VettingStatus
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PENDING =
              T.let(
                :PENDING,
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )
            UNSCORE =
              T.let(
                :UNSCORE,
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )
            ACTIVE =
              T.let(
                :ACTIVE,
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )
            FAILED =
              T.let(
                :FAILED,
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :EXPIRED,
                Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc::VettingStatus::TaggedSymbol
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
