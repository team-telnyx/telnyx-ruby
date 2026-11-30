# typed: strong

module Telnyx
  module Models
    module Messaging10dlc
      class PhoneNumberCampaign < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Messaging10dlc::PhoneNumberCampaign,
              Telnyx::Internal::AnyHash
            )
          end

        # For shared campaigns, this is the TCR campaign ID, otherwise it is the campaign
        # ID
        sig { returns(String) }
        attr_accessor :campaign_id

        sig { returns(String) }
        attr_accessor :created_at

        sig { returns(String) }
        attr_accessor :phone_number

        sig { returns(String) }
        attr_accessor :updated_at

        # The assignment status of the number.
        sig do
          returns(
            T.nilable(
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )
          )
        end
        attr_reader :assignment_status

        sig do
          params(
            assignment_status:
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::OrSymbol
          ).void
        end
        attr_writer :assignment_status

        # The AT&T assignment status of the number. One of `PENDING`, `ADDED`, `FAILED`,
        # or `DELETED`.
        sig { returns(T.nilable(String)) }
        attr_reader :att_number_mapping_status

        sig { params(att_number_mapping_status: String).void }
        attr_writer :att_number_mapping_status

        # Brand ID. Empty if the number is associated to a shared campaign.
        sig { returns(T.nilable(String)) }
        attr_reader :brand_id

        sig { params(brand_id: String).void }
        attr_writer :brand_id

        # Extra info about a failure to assign/unassign a number. Relevant only if the
        # assignmentStatus is either FAILED_ASSIGNMENT or FAILED_UNASSIGNMENT
        sig { returns(T.nilable(String)) }
        attr_reader :failure_reasons

        sig { params(failure_reasons: String).void }
        attr_writer :failure_reasons

        # The assignment status of the number with carriers other than T-Mobile and AT&T,
        # such as Verizon. The only value is `ADDED`.
        sig { returns(T.nilable(String)) }
        attr_reader :non_tmobile_number_mapping_status

        sig { params(non_tmobile_number_mapping_status: String).void }
        attr_writer :non_tmobile_number_mapping_status

        # TCR's alphanumeric ID for the brand.
        sig { returns(T.nilable(String)) }
        attr_reader :tcr_brand_id

        sig { params(tcr_brand_id: String).void }
        attr_writer :tcr_brand_id

        # TCR's alphanumeric ID for the campaign.
        sig { returns(T.nilable(String)) }
        attr_reader :tcr_campaign_id

        sig { params(tcr_campaign_id: String).void }
        attr_writer :tcr_campaign_id

        # Campaign ID. Empty if the number is associated to a shared campaign.
        sig { returns(T.nilable(String)) }
        attr_reader :telnyx_campaign_id

        sig { params(telnyx_campaign_id: String).void }
        attr_writer :telnyx_campaign_id

        # The T-Mobile assignment status of the number. One of `PENDING`, `ADDED`,
        # `FAILED`, or `DELETED`.
        sig { returns(T.nilable(String)) }
        attr_reader :tmobile_number_mapping_status

        sig { params(tmobile_number_mapping_status: String).void }
        attr_writer :tmobile_number_mapping_status

        sig do
          params(
            campaign_id: String,
            created_at: String,
            phone_number: String,
            updated_at: String,
            assignment_status:
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::OrSymbol,
            att_number_mapping_status: String,
            brand_id: String,
            failure_reasons: String,
            non_tmobile_number_mapping_status: String,
            tcr_brand_id: String,
            tcr_campaign_id: String,
            telnyx_campaign_id: String,
            tmobile_number_mapping_status: String
          ).returns(T.attached_class)
        end
        def self.new(
          # For shared campaigns, this is the TCR campaign ID, otherwise it is the campaign
          # ID
          campaign_id:,
          created_at:,
          phone_number:,
          updated_at:,
          # The assignment status of the number.
          assignment_status: nil,
          # The AT&T assignment status of the number. One of `PENDING`, `ADDED`, `FAILED`,
          # or `DELETED`.
          att_number_mapping_status: nil,
          # Brand ID. Empty if the number is associated to a shared campaign.
          brand_id: nil,
          # Extra info about a failure to assign/unassign a number. Relevant only if the
          # assignmentStatus is either FAILED_ASSIGNMENT or FAILED_UNASSIGNMENT
          failure_reasons: nil,
          # The assignment status of the number with carriers other than T-Mobile and AT&T,
          # such as Verizon. The only value is `ADDED`.
          non_tmobile_number_mapping_status: nil,
          # TCR's alphanumeric ID for the brand.
          tcr_brand_id: nil,
          # TCR's alphanumeric ID for the campaign.
          tcr_campaign_id: nil,
          # Campaign ID. Empty if the number is associated to a shared campaign.
          telnyx_campaign_id: nil,
          # The T-Mobile assignment status of the number. One of `PENDING`, `ADDED`,
          # `FAILED`, or `DELETED`.
          tmobile_number_mapping_status: nil
        )
        end

        sig do
          override.returns(
            {
              campaign_id: String,
              created_at: String,
              phone_number: String,
              updated_at: String,
              assignment_status:
                Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol,
              att_number_mapping_status: String,
              brand_id: String,
              failure_reasons: String,
              non_tmobile_number_mapping_status: String,
              tcr_brand_id: String,
              tcr_campaign_id: String,
              telnyx_campaign_id: String,
              tmobile_number_mapping_status: String
            }
          )
        end
        def to_hash
        end

        # The assignment status of the number.
        module AssignmentStatus
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAILED_ASSIGNMENT =
            T.let(
              :FAILED_ASSIGNMENT,
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )
          PENDING_ASSIGNMENT =
            T.let(
              :PENDING_ASSIGNMENT,
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )
          ASSIGNED =
            T.let(
              :ASSIGNED,
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )
          PENDING_UNASSIGNMENT =
            T.let(
              :PENDING_UNASSIGNMENT,
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )
          FAILED_UNASSIGNMENT =
            T.let(
              :FAILED_UNASSIGNMENT,
              Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Messaging10dlc::PhoneNumberCampaign::AssignmentStatus::TaggedSymbol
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
