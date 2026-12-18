# frozen_string_literal: true

module Telnyx
  module Resources
    class Enterprises
      class Reputation
        # Phone-number reputation monitoring (spam-score lookup and tracking).
        class Loa
          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Enterprises::Reputation::LoaUpdateParams} for more details.
          #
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
          #
          # @overload update(enterprise_id, loa_document_id:, loa_template_version: nil, request_options: {})
          #
          # @param enterprise_id [String] The enterprise id. Lowercase UUID.
          #
          # @param loa_document_id [String] Id of the new signed LOA document (from the Telnyx Documents API). Changing it r
          #
          # @param loa_template_version [String] Name of the Telnyx LOA form the document was generated from, as returned in `tem
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Enterprises::EnterpriseReputationPublicWrapped]
          #
          # @see Telnyx::Models::Enterprises::Reputation::LoaUpdateParams
          def update(enterprise_id, params)
            parsed, options = Telnyx::Enterprises::Reputation::LoaUpdateParams.dump_request(params)
            @client.request(
              method: :patch,
              path: ["enterprises/%1$s/reputation/loa", enterprise_id],
              body: parsed,
              model: Telnyx::Enterprises::EnterpriseReputationPublicWrapped,
              options: options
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
          #
          # @overload list(enterprise_id, request_options: {})
          #
          # @param enterprise_id [String] The enterprise id. Lowercase UUID.
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Enterprises::Reputation::LoaListResponse]
          #
          # @see Telnyx::Models::Enterprises::Reputation::LoaListParams
          def list(enterprise_id, params = {})
            @client.request(
              method: :get,
              path: ["enterprises/%1$s/reputation/loa", enterprise_id],
              model: Telnyx::Models::Enterprises::Reputation::LoaListResponse,
              options: params[:request_options]
            )
          end

          # Some parameter documentations has been truncated, see
          # {Telnyx::Models::Enterprises::Reputation::LoaRenderParams} for more details.
          #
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
          #
          # @overload render(enterprise_id, agent: nil, signature: nil, request_options: {})
          #
          # @param enterprise_id [String] The enterprise id. Lowercase UUID.
          #
          # @param agent [Telnyx::Models::Enterprises::Reputation::LoaRenderParams::Agent] Third-party reseller / partner managing the enterprise's phone numbers. Omit whe
          #
          # @param signature [Telnyx::Models::Enterprises::Reputation::LoaRenderParams::Signature] Optional signature embedded in the rendered PDF. When omitted the PDF is returne
          #
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [StringIO]
          #
          # @see Telnyx::Models::Enterprises::Reputation::LoaRenderParams
          def render(enterprise_id, params = {})
            parsed, options = Telnyx::Enterprises::Reputation::LoaRenderParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["enterprises/%1$s/reputation/loa", enterprise_id],
              headers: {"accept" => "application/pdf"},
              body: parsed,
              model: StringIO,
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
