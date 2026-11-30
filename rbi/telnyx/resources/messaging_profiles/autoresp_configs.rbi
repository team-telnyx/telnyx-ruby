# typed: strong

module Telnyx
  module Resources
    class MessagingProfiles
      # Opt-Out Management
      class AutorespConfigs
        # Creates an auto-response rule on the specified messaging profile. Matching
        # inbound messages trigger the configured response.
        sig do
          params(
            profile_id: String,
            country_code: String,
            keywords: T::Array[String],
            op:
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::OrSymbol,
            resp_text: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::MessagingProfiles::AutoRespConfigResponse)
        end
        def create(
          # Unique identifier of the profile.
          profile_id,
          # ISO 3166-1 alpha-2 code of the sender's country the rule applies to, or `*` for
          # every country. A rule for the sender's country takes precedence over a `*` rule,
          # keyword by keyword. A `*` rule must include its `op`'s default keyword, exactly
          # as written: `STOP` for `stop`, `START` for `start`, `HELP` for `info`.
          country_code:,
          # Keywords that trigger this rule, 1 to 20 characters each. Matching ignores case
          # and surrounding spaces, and a keyword can appear in only one rule per messaging
          # profile and `country_code`. Reserved keywords can only be used with one `op`:
          # `STOP`, `STOPALL`, `STOP ALL`, `END`, `CANCEL`, `UNSUBSCRIBE`, `QUIT`, `REVOKE`,
          # `OPT OUT`, `OPTOUT` and `OPT-OUT` with `stop`; `START` and `UNSTOP` with
          # `start`; `HELP` with `info`. A rule created before these limits may keep an
          # existing keyword that breaks them when updated with the same `op`.
          keywords:,
          # What a matching inbound message does: `stop` opts the sender out (creates a
          # block rule), `start` opts them back in (removes it), and `info` only sends
          # `resp_text`.
          op:,
          # Reply sent to the sender when the rule matches.
          resp_text: nil,
          request_options: {}
        )
        end

        # Returns the matching criteria and response content for the specified
        # auto-response rule.
        sig do
          params(
            autoresp_cfg_id: String,
            profile_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::MessagingProfiles::AutoRespConfigResponse)
        end
        def retrieve(
          # Unique identifier of the autoresp cfg.
          autoresp_cfg_id,
          # Unique identifier of the profile.
          profile_id:,
          request_options: {}
        )
        end

        # Replaces the configuration of the specified auto-response rule.
        sig do
          params(
            autoresp_cfg_id: String,
            profile_id: String,
            country_code: String,
            keywords: T::Array[String],
            op:
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::OrSymbol,
            resp_text: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::MessagingProfiles::AutoRespConfigResponse)
        end
        def update(
          # Path param: Unique identifier of the autoresp cfg.
          autoresp_cfg_id,
          # Path param: Unique identifier of the profile.
          profile_id:,
          # Body param: ISO 3166-1 alpha-2 code of the sender's country the rule applies to,
          # or `*` for every country. A rule for the sender's country takes precedence over
          # a `*` rule, keyword by keyword. A `*` rule must include its `op`'s default
          # keyword, exactly as written: `STOP` for `stop`, `START` for `start`, `HELP` for
          # `info`.
          country_code:,
          # Body param: Keywords that trigger this rule, 1 to 20 characters each. Matching
          # ignores case and surrounding spaces, and a keyword can appear in only one rule
          # per messaging profile and `country_code`. Reserved keywords can only be used
          # with one `op`: `STOP`, `STOPALL`, `STOP ALL`, `END`, `CANCEL`, `UNSUBSCRIBE`,
          # `QUIT`, `REVOKE`, `OPT OUT`, `OPTOUT` and `OPT-OUT` with `stop`; `START` and
          # `UNSTOP` with `start`; `HELP` with `info`. A rule created before these limits
          # may keep an existing keyword that breaks them when updated with the same `op`.
          keywords:,
          # Body param: What a matching inbound message does: `stop` opts the sender out
          # (creates a block rule), `start` opts them back in (removes it), and `info` only
          # sends `resp_text`.
          op:,
          # Body param: Reply sent to the sender when the rule matches.
          resp_text: nil,
          request_options: {}
        )
        end

        # Returns the auto-response rules configured for the specified messaging profile.
        sig do
          params(
            profile_id: String,
            country_code: String,
            created_at:
              Telnyx::MessagingProfiles::AutorespConfigListParams::CreatedAt::OrHash,
            updated_at:
              Telnyx::MessagingProfiles::AutorespConfigListParams::UpdatedAt::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Models::MessagingProfiles::AutorespConfigListResponse
          )
        end
        def list(
          # Unique identifier of the profile.
          profile_id,
          # Filter results by country code.
          country_code: nil,
          # Consolidated created_at parameter (deepObject style). Originally:
          # created_at[gte], created_at[lte]
          created_at: nil,
          # Consolidated updated_at parameter (deepObject style). Originally:
          # updated_at[gte], updated_at[lte]
          updated_at: nil,
          request_options: {}
        )
        end

        # Deletes the specified auto-response rule from the messaging profile.
        sig do
          params(
            autoresp_cfg_id: String,
            profile_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(String)
        end
        def delete(
          # Unique identifier of the autoresp cfg.
          autoresp_cfg_id,
          # Unique identifier of the profile.
          profile_id:,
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
