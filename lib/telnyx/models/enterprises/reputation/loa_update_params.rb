# frozen_string_literal: true

module Telnyx
  module Models
    module Enterprises
      module Reputation
        # @see Telnyx::Resources::Enterprises::Reputation::Loa#update
        class LoaUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute enterprise_id
          #
          #   @return [String]
          required :enterprise_id, String

          # @!attribute loa_document_id
          #   Id of the new signed LOA document (from the Telnyx Documents API). Changing it
          #   resets LOA approval; the new document must be approved before more numbers can
          #   be added.
          #
          #   @return [String]
          required :loa_document_id, String

          # @!attribute loa_template_version
          #   Name of the Telnyx LOA form the document was generated from, as returned in
          #   `template_version` by `GET .../reputation/loa` at the time you rendered it. Copy
          #   that value; do not hard-code a form name. Recorded with the document so Telnyx
          #   knows which form was signed. Omit when uploading a letter that was not generated
          #   by Telnyx. `400` (error code `10015`) when the value is not a known Telnyx
          #   reputation LOA template name.
          #
          #   @return [String, nil]
          optional :loa_template_version, String

          # @!method initialize(enterprise_id:, loa_document_id:, loa_template_version: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::Enterprises::Reputation::LoaUpdateParams} for more details.
          #
          #   @param enterprise_id [String]
          #
          #   @param loa_document_id [String] Id of the new signed LOA document (from the Telnyx Documents API). Changing it r
          #
          #   @param loa_template_version [String] Name of the Telnyx LOA form the document was generated from, as returned in `tem
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
