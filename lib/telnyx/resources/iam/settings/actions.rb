# frozen_string_literal: true

module Telnyx
  module Resources
    class Iam
      class Settings
        # Whether the organization has enabled IAM.
        class Actions
          # Organization owner only. Seeds an empty guardrail, denies v2_api_key
          # authentication on regular IAM requests, denies API-key creation, and sets the
          # SAT lifetime cap to exactly 90 days. Preserves IAM enablement and API-key rules.
          # Existing tokens and IAM-exempt routes are unchanged. Steps persist
          # independently; on failure earlier successes remain and later steps are skipped.
          # Repeating the request reuses existing statements.
          #
          # @overload apply_template(template:, request_options: {})
          #
          # @param template [Symbol, Telnyx::Models::Iam::Settings::ActionApplyTemplateParams::Template]
          # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse]
          #
          # @see Telnyx::Models::Iam::Settings::ActionApplyTemplateParams
          def apply_template(params)
            parsed, options = Telnyx::Iam::Settings::ActionApplyTemplateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "iam/settings/actions/apply_template",
              body: parsed,
              model: Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse,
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
