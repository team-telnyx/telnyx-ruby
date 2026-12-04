# frozen_string_literal: true

module Telnyx
  module Resources
    class Messaging10dlc
      class Brand
        # Brand operations
        class ExternalVetting
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams} for more
          # details.
          #
          # Get list of external vetting records for a given brand. Only ACTIVE records are
          # returned unless `vettingStatus` is set.
          #
          # @overload list(brand_id, vetting_status: nil, request_options: {})
          #
          # @param brand_id [String] Unique identifier of the brand.
          #
          # @param vetting_status [Array<Symbol, Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus>] Filter vetting records by status. Repeat the parameter to include multiple statu
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Array<Telnyx::Models::Messaging10dlc::Brand::BrandExternalVetting>]
          #
          # @see Telnyx::Models::Messaging10dlc::Brand::ExternalVettingListParams
          def list(brand_id, params = {})
            parsed, options = Telnyx::Messaging10dlc::Brand::ExternalVettingListParams.dump_request(params)
            query = Telnyx::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["10dlc/brand/%1$s/externalVetting", brand_id],
              query: query.transform_keys(vetting_status: "vettingStatus"),
              model: Telnyx::Internal::Type::ArrayOf[Telnyx::Messaging10dlc::Brand::BrandExternalVetting],
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Messaging10dlc::Brand::ExternalVettingImportsParams} for more
          # details.
          #
          # This operation can be used to import an external vetting record from a
          # TCR-approved vetting provider. If the vetting provider confirms validity of the
          # record, it will be saved with the brand and will be considered for future
          # campaign qualification.
          #
          # @overload imports(brand_id, evp_id:, vetting_id:, vetting_token: nil, request_options: {})
          #
          # @param brand_id [String] Unique identifier of the brand.
          #
          # @param evp_id [String] External vetting provider ID for the brand.
          #
          # @param vetting_id [String] Unique ID that identifies a vetting transaction performed by a vetting provider.
          #
          # @param vetting_token [String] Required by some providers for vetting record confirmation.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Messaging10dlc::Brand::BrandExternalVetting]
          #
          # @see Telnyx::Models::Messaging10dlc::Brand::ExternalVettingImportsParams
          def imports(brand_id, params)
            parsed, options = Telnyx::Messaging10dlc::Brand::ExternalVettingImportsParams.dump_request(params)
            @client.request(
              method: :put,
              path: ["10dlc/brand/%1$s/externalVetting", brand_id],
              body: parsed,
              model: Telnyx::Messaging10dlc::Brand::BrandExternalVetting,
              options: options
            )
          end

          # Order new external vetting for a brand.
          #
          # Duplicate orders for the same `evpId` and `vettingClass` return `400` with code
          # `10012` if a successful vetting exists within the last 180 days, or one is
          # currently being processed. Failed vettings can be retried immediately.
          #
          # @overload order(brand_id, evp_id:, vetting_class:, request_options: {})
          #
          # @param brand_id [String] Unique identifier of the brand.
          #
          # @param evp_id [String] External vetting provider ID for the brand.
          #
          # @param vetting_class [String] Identifies the vetting classification.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Messaging10dlc::Brand::BrandExternalVetting]
          #
          # @see Telnyx::Models::Messaging10dlc::Brand::ExternalVettingOrderParams
          def order(brand_id, params)
            parsed, options = Telnyx::Messaging10dlc::Brand::ExternalVettingOrderParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["10dlc/brand/%1$s/externalVetting", brand_id],
              body: parsed,
              model: Telnyx::Messaging10dlc::Brand::BrandExternalVetting,
              options: options
            )
          end

          # @api private
          #
          # @param client [Telnyx::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
