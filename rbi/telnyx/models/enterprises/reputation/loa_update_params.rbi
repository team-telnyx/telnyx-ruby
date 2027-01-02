# typed: strong

module Telnyx
  module Models
    module Enterprises
      module Reputation
        class LoaUpdateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Enterprises::Reputation::LoaUpdateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :enterprise_id

          # Id of the new signed LOA document (from the Telnyx Documents API). Changing it
          # resets LOA approval; the new document must be approved before more numbers can
          # be added.
          sig { returns(String) }
          attr_accessor :loa_document_id

          # Name of the Telnyx LOA form the document was generated from, as returned in
          # `template_version` by `GET .../reputation/loa` at the time you rendered it. Copy
          # that value; do not hard-code a form name. Recorded with the document so Telnyx
          # knows which form was signed. Omit when uploading a letter that was not generated
          # by Telnyx. `400` (error code `10015`) when the value is not a known Telnyx
          # reputation LOA template name.
          sig { returns(T.nilable(String)) }
          attr_reader :loa_template_version

          sig { params(loa_template_version: String).void }
          attr_writer :loa_template_version

          sig do
            params(
              enterprise_id: String,
              loa_document_id: String,
              loa_template_version: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            enterprise_id:,
            # Id of the new signed LOA document (from the Telnyx Documents API). Changing it
            # resets LOA approval; the new document must be approved before more numbers can
            # be added.
            loa_document_id:,
            # Name of the Telnyx LOA form the document was generated from, as returned in
            # `template_version` by `GET .../reputation/loa` at the time you rendered it. Copy
            # that value; do not hard-code a form name. Recorded with the document so Telnyx
            # knows which form was signed. Omit when uploading a letter that was not generated
            # by Telnyx. `400` (error code `10015`) when the value is not a known Telnyx
            # reputation LOA template name.
            loa_template_version: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                enterprise_id: String,
                loa_document_id: String,
                loa_template_version: String,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
