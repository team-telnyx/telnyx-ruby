# typed: strong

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
          sig do
            params(
              template:
                Telnyx::Iam::Settings::ActionApplyTemplateParams::Template::OrSymbol,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(
              Telnyx::Models::Iam::Settings::ActionApplyTemplateResponse
            )
          end
          def apply_template(template:, request_options: {})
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
