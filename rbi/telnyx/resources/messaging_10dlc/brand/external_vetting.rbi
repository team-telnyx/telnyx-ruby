# typed: strong

module Telnyx
  module Resources
    class Messaging10dlc
      class Brand
        # Brand operations
        class ExternalVetting
          # Get list of external vetting records for a given brand. Only ACTIVE records are
          # returned unless `vettingStatus` is set.
          sig do
            params(
              brand_id: String,
              vetting_status:
                T::Array[
                  Telnyx::Messaging10dlc::Brand::ExternalVettingListParams::VettingStatus::OrSymbol
                ],
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              T::Array[Telnyx::Messaging10dlc::Brand::BrandExternalVetting]
            )
          end
          def list(
            # Unique identifier of the brand.
            brand_id,
            # Filter vetting records by status. Repeat the parameter to include multiple
            # statuses, for example `?vettingStatus=ACTIVE&vettingStatus=EXPIRED`.
            vetting_status: nil,
            request_options: {}
          )
          end

          # This operation can be used to import an external vetting record from a
          # TCR-approved vetting provider. If the vetting provider confirms validity of the
          # record, it will be saved with the brand and will be considered for future
          # campaign qualification.
          sig do
            params(
              brand_id: String,
              evp_id: String,
              vetting_id: String,
              vetting_token: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc)
          end
          def imports(
            # Unique identifier of the brand.
            brand_id,
            # External vetting provider ID for the brand.
            evp_id:,
            # Unique ID that identifies a vetting transaction performed by a vetting provider.
            # This ID is provided by the vetting provider at time of vetting.
            vetting_id:,
            # Required by some providers for vetting record confirmation.
            vetting_token: nil,
            request_options: {}
          )
          end

          # Order new external vetting for a brand.
          #
          # Duplicate orders for the same `evpId` and `vettingClass` return `400` with code
          # `10012` if a successful vetting exists within the last 180 days, or one is
          # currently being processed. Failed vettings can be retried immediately.
          sig do
            params(
              brand_id: String,
              evp_id: String,
              vetting_class: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Messaging10dlc::Brand::ExternalVetting10dlc)
          end
          def order(
            # Unique identifier of the brand.
            brand_id,
            # External vetting provider ID for the brand.
            evp_id:,
            # Identifies the vetting classification.
            vetting_class:,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Telnyx::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
