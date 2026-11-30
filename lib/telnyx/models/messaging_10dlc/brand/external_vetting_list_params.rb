# frozen_string_literal: true

module Telnyx
  module Models
    module Messaging10dlc
      module Brand
        # @see Telnyx::Resources::Messaging10dlc::Brand::ExternalVetting#list
        class ExternalVettingListParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute brand_id
          #
          #   @return [String]
          required :brand_id, String

          # @!attribute vetting_status
          #   Filter vetting records by status. Repeat the parameter to include multiple
          #   statuses, for example `?vettingStatus=ACTIVE&vettingStatus=EXPIRED`.
          #
          #   @return [Array<Symbol, Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus>, nil]
          optional :vetting_status,
                   -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus] }

          # @!method initialize(brand_id:, vetting_status: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams} for more
          #   details.
          #
          #   @param brand_id [String]
          #
          #   @param vetting_status [Array<Symbol, Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus>] Filter vetting records by status. Repeat the parameter to include multiple statu
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          module VettingStatus
            extend Telnyx::Internal::Type::Enum

            PENDING = :PENDING
            UNSCORE = :UNSCORE
            ACTIVE = :ACTIVE
            FAILED = :FAILED
            EXPIRED = :EXPIRED

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
