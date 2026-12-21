# typed: strong

module Telnyx
  module Resources
    class Enterprises
      class Reputation
        # Phone-number reputation monitoring (spam-score lookup and tracking).
        class Loa
          # Point the enterprise's reputation settings at a new signed LOA document. This
          # resets LOA approval to `pending` (and clears `loa_approved_at`); the new
          # document must be approved before additional phone numbers can be added.
          #
          # Allowed while `loa_status` is `pending` or `rejected`. Once the LOA is
          # `approved` the document is locked in, with one exception: when
          # `loa_resign_required` is `true`, you may replace it with a document generated
          # from a form that appoints Telnyx as RND Caller Agent (send its
          # `loa_template_version`, see `GET .../reputation/loa`). That re-sign also resets
          # `loa_status` to `pending`, so no numbers can be added until the new LOA is
          # approved; `loa_resign_required` becomes `false` as soon as the new document is
          # recorded, so ownership proof can be submitted right away.
          #
          # Failure modes:
          #
          # - `400` - LOA already approved and the change is not a required re-sign ("The
          #   authorization document cannot be changed after it has been approved.").
          # - `400` - `loa_template_version` is not a known Telnyx reputation LOA template
          #   name (error code `10015`, `detail` lists the accepted names).
          # - `404` - enterprise does not exist, does not belong to your account, or
          #   reputation is not enabled.
          sig do
            params(
              enterprise_id: String,
              loa_document_id: String,
              loa_template_version: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Enterprises::EnterpriseReputationPublicWrapped)
          end
          def update(
            # The enterprise id. Lowercase UUID.
            enterprise_id,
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

          # Describe the LOA form that `POST .../reputation/loa` renders today.
          # `template_version` is the name of that form (the rendered PDF is named after
          # it); send it back as `loa_template_version` when you enable reputation or
          # replace the LOA with a document generated from that form. Always copy the value
          # from this response rather than hard-coding a form name: the rendered form
          # changes when Telnyx publishes a new version, and the value you send is recorded
          # as the form that was signed. `rnd_caller_agent_appointment` tells you whether
          # the form appoints Telnyx as the enterprise's Caller Agent for the FCC Reassigned
          # Numbers Database (RND); a signed LOA with that appointment is required before
          # phone numbers hosted with another provider can be verified (see
          # `loa_resign_required` on the reputation settings).
          #
          # Failure modes:
          #
          # - `403` - Phone Number Reputation Terms of Service not accepted.
          # - `404` - enterprise does not exist or does not belong to your account.
          sig do
            params(
              enterprise_id: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(Telnyx::Models::Enterprises::Reputation::LoaListResponse)
          end
          def list(
            # The enterprise id. Lowercase UUID.
            enterprise_id,
            request_options: {}
          )
          end

          # Render the LOA for this enterprise as a PDF. The enterprise identity, address,
          # and authorized-representative contact are taken from the enterprise record; the
          # optional `agent` block is supplied only when a third-party partner manages the
          # numbers. The response is the PDF itself (unsigned unless a `signature` is
          # provided). Sign it and upload it to the Telnyx Documents API
          # (`POST /v2/documents`, see https://developers.telnyx.com/api/documents) to
          # obtain the `loa_document_id` required by `POST .../reputation`.
          # `GET .../reputation/loa` tells you which form is rendered; pass its
          # `template_version` as `loa_template_version` together with the
          # `loa_document_id`.
          sig do
            params(
              enterprise_id: String,
              agent:
                Telnyx::Enterprises::Reputation::LoaRenderParams::Agent::OrHash,
              signature:
                Telnyx::Enterprises::Reputation::LoaRenderParams::Signature::OrHash,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def render(
            # The enterprise id. Lowercase UUID.
            enterprise_id,
            # Third-party reseller / partner managing the enterprise's phone numbers. Omit
            # when the enterprise works directly with Telnyx.
            agent: nil,
            # Optional signature embedded in the rendered PDF. When omitted the PDF is
            # returned unsigned for the customer to sign and upload.
            signature: nil,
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
