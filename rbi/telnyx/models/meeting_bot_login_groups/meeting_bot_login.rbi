# typed: strong

module Telnyx
  module Models
    module MeetingBotLoginGroups
      class MeetingBotLogin < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MeetingBotLoginGroups::MeetingBotLogin,
              Telnyx::Internal::AnyHash
            )
          end

        # Login ID.
        sig { returns(String) }
        attr_accessor :id

        # Failed sign-ins since the last success or upload.
        sig { returns(Integer) }
        attr_accessor :consecutive_sign_in_failures

        sig { returns(Time) }
        attr_accessor :created_at

        # The account's address, lowercased.
        sig { returns(String) }
        attr_accessor :email

        # Whether sessions can use the login.
        sig { returns(T::Boolean) }
        attr_accessor :is_active

        # When a sign-in with the login last failed.
        sig { returns(T.nilable(Time)) }
        attr_accessor :last_sign_in_failed_at

        # When a sign-in with the login last succeeded.
        sig { returns(T.nilable(Time)) }
        attr_accessor :last_sign_in_succeeded_at

        # When a session last used the login.
        sig { returns(T.nilable(Time)) }
        attr_accessor :last_used_at

        # `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
        # one has failed since. `failing`: two or more sign-ins failed in a row; fix the
        # account and upload the login again to reset it.
        sig do
          returns(
            Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        sig { returns(Time) }
        attr_accessor :updated_at

        # Google Meet only: the Workspace domain whose single sign-on profile trusts the
        # uploaded certificate. `null` for Teams.
        sig { returns(T.nilable(String)) }
        attr_accessor :workspace_domain

        # One bot account in a login group. Passwords, certificates, and private keys are
        # never returned.
        sig do
          params(
            id: String,
            consecutive_sign_in_failures: Integer,
            created_at: Time,
            email: String,
            is_active: T::Boolean,
            last_sign_in_failed_at: T.nilable(Time),
            last_sign_in_succeeded_at: T.nilable(Time),
            last_used_at: T.nilable(Time),
            status:
              Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::OrSymbol,
            updated_at: Time,
            workspace_domain: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Login ID.
          id:,
          # Failed sign-ins since the last success or upload.
          consecutive_sign_in_failures:,
          created_at:,
          # The account's address, lowercased.
          email:,
          # Whether sessions can use the login.
          is_active:,
          # When a sign-in with the login last failed.
          last_sign_in_failed_at:,
          # When a sign-in with the login last succeeded.
          last_sign_in_succeeded_at:,
          # When a session last used the login.
          last_used_at:,
          # `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
          # one has failed since. `failing`: two or more sign-ins failed in a row; fix the
          # account and upload the login again to reset it.
          status:,
          updated_at:,
          # Google Meet only: the Workspace domain whose single sign-on profile trusts the
          # uploaded certificate. `null` for Teams.
          workspace_domain:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              consecutive_sign_in_failures: Integer,
              created_at: Time,
              email: String,
              is_active: T::Boolean,
              last_sign_in_failed_at: T.nilable(Time),
              last_sign_in_succeeded_at: T.nilable(Time),
              last_used_at: T.nilable(Time),
              status:
                Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol,
              updated_at: Time,
              workspace_domain: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
        # one has failed since. `failing`: two or more sign-ins failed in a row; fix the
        # account and upload the login again to reset it.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          UNUSED =
            T.let(
              :unused,
              Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol
            )
          READY =
            T.let(
              :ready,
              Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol
            )
          FAILING =
            T.let(
              :failing,
              Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status::TaggedSymbol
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
