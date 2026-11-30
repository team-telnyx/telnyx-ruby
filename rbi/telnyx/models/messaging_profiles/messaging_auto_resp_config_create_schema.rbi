# typed: strong

module Telnyx
  module Models
    module MessagingProfiles
      class MessagingAutoRespConfigCreateSchema < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema,
              Telnyx::Internal::AnyHash
            )
          end

        # ISO 3166-1 alpha-2 code of the sender's country the rule applies to, or `*` for
        # every country. A rule for the sender's country takes precedence over a `*` rule,
        # keyword by keyword. A `*` rule must include its `op`'s default keyword, exactly
        # as written: `STOP` for `stop`, `START` for `start`, `HELP` for `info`.
        sig { returns(String) }
        attr_accessor :country_code

        # Keywords that trigger this rule, 1 to 20 characters each. Matching ignores case
        # and surrounding spaces, and a keyword can appear in only one rule per messaging
        # profile and `country_code`. Reserved keywords can only be used with one `op`:
        # `STOP`, `STOPALL`, `STOP ALL`, `END`, `CANCEL`, `UNSUBSCRIBE`, `QUIT`, `REVOKE`,
        # `OPT OUT`, `OPTOUT` and `OPT-OUT` with `stop`; `START` and `UNSTOP` with
        # `start`; `HELP` with `info`. A rule created before these limits may keep an
        # existing keyword that breaks them when updated with the same `op`.
        sig { returns(T::Array[String]) }
        attr_accessor :keywords

        # What a matching inbound message does: `stop` opts the sender out (creates a
        # block rule), `start` opts them back in (removes it), and `info` only sends
        # `resp_text`.
        sig do
          returns(
            Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::OrSymbol
          )
        end
        attr_accessor :op

        # Reply sent to the sender when the rule matches.
        sig { returns(T.nilable(String)) }
        attr_reader :resp_text

        sig { params(resp_text: String).void }
        attr_writer :resp_text

        sig do
          params(
            country_code: String,
            keywords: T::Array[String],
            op:
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::OrSymbol,
            resp_text: String
          ).returns(T.attached_class)
        end
        def self.new(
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
          resp_text: nil
        )
        end

        sig do
          override.returns(
            {
              country_code: String,
              keywords: T::Array[String],
              op:
                Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::OrSymbol,
              resp_text: String
            }
          )
        end
        def to_hash
        end

        # What a matching inbound message does: `stop` opts the sender out (creates a
        # block rule), `start` opts them back in (removes it), and `info` only sends
        # `resp_text`.
        module Op
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          START =
            T.let(
              :start,
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::TaggedSymbol
            )
          STOP =
            T.let(
              :stop,
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::TaggedSymbol
            )
          INFO =
            T.let(
              :info,
              Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::MessagingProfiles::MessagingAutoRespConfigCreateSchema::Op::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
