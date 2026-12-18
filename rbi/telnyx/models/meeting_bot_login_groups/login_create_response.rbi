# typed: strong

module Telnyx
  module Models
    module MeetingBotLoginGroups
      class LoginCreateResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::MeetingBotLoginGroups::LoginCreateResponse,
              Telnyx::Internal::AnyHash
            )
          end

        # One bot account in a login group. Passwords, certificates, and private keys are
        # never returned.
        sig { returns(Telnyx::MeetingBotLoginGroups::MeetingBotLogin) }
        attr_reader :data

        sig do
          params(
            data: Telnyx::MeetingBotLoginGroups::MeetingBotLogin::OrHash
          ).void
        end
        attr_writer :data

        sig do
          params(
            data: Telnyx::MeetingBotLoginGroups::MeetingBotLogin::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # One bot account in a login group. Passwords, certificates, and private keys are
          # never returned.
          data:
        )
        end

        sig do
          override.returns(
            { data: Telnyx::MeetingBotLoginGroups::MeetingBotLogin }
          )
        end
        def to_hash
        end
      end
    end
  end
end
