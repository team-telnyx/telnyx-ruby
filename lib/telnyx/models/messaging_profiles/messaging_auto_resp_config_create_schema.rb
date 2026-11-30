# frozen_string_literal: true

module Telnyx
  module Models
    module MessagingProfiles
      class MessagingAutoRespConfigCreateSchema < Telnyx::Internal::Type::BaseModel
        # @!attribute country_code
        #   ISO 3166-1 alpha-2 code of the sender's country the rule applies to, or `*` for
        #   every country. A rule for the sender's country takes precedence over a `*` rule,
        #   keyword by keyword. A `*` rule must include its `op`'s default keyword, exactly
        #   as written: `STOP` for `stop`, `START` for `start`, `HELP` for `info`.
        #
        #   @return [String]
        required :country_code, String

        # @!attribute keywords
        #   Keywords that trigger this rule, 1 to 20 characters each. Matching ignores case
        #   and surrounding spaces, and a keyword can appear in only one rule per messaging
        #   profile and `country_code`. Reserved keywords can only be used with one `op`:
        #   `STOP`, `STOPALL`, `STOP ALL`, `END`, `CANCEL`, `UNSUBSCRIBE`, `QUIT`, `REVOKE`,
        #   `OPT OUT`, `OPTOUT` and `OPT-OUT` with `stop`; `START` and `UNSTOP` with
        #   `start`; `HELP` with `info`. A rule created before these limits may keep an
        #   existing keyword that breaks them when updated with the same `op`.
        #
        #   @return [Array<String>]
        required :keywords, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute op
        #   What a matching inbound message does: `stop` opts the sender out (creates a
        #   block rule), `start` opts them back in (removes it), and `info` only sends
        #   `resp_text`.
        #
        #   @return [Symbol, Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op]
        required :op, enum: -> { Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op }

        # @!attribute resp_text
        #   Reply sent to the sender when the rule matches.
        #
        #   @return [String, nil]
        optional :resp_text, String

        # @!method initialize(country_code:, keywords:, op:, resp_text: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema} for
        #   more details.
        #
        #   @param country_code [String] ISO 3166-1 alpha-2 code of the sender's country the rule applies to, or `*` for
        #
        #   @param keywords [Array<String>] Keywords that trigger this rule, 1 to 20 characters each. Matching ignores case
        #
        #   @param op [Symbol, Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op] What a matching inbound message does: `stop` opts the sender out (creates a bloc
        #
        #   @param resp_text [String] Reply sent to the sender when the rule matches.

        # What a matching inbound message does: `stop` opts the sender out (creates a
        # block rule), `start` opts them back in (removes it), and `info` only sends
        # `resp_text`.
        #
        # @see Telnyx::Models::MessagingProfiles::MessagingAutoRespConfigCreateSchema#op
        module Op
          extend Telnyx::Internal::Type::Enum

          START = :start
          STOP = :stop
          INFO = :info

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
