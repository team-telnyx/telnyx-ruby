# frozen_string_literal: true

module Telnyx
  module Models
    module MeetingBotLoginGroups
      class MeetingBotLogin < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Login ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute consecutive_sign_in_failures
        #   Failed sign-ins since the last success or upload.
        #
        #   @return [Integer]
        required :consecutive_sign_in_failures, Integer

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute email
        #   The account's address, lowercased.
        #
        #   @return [String]
        required :email, String

        # @!attribute is_active
        #   Whether sessions can use the login.
        #
        #   @return [Boolean]
        required :is_active, Telnyx::Internal::Type::Boolean

        # @!attribute last_sign_in_failed_at
        #   When a sign-in with the login last failed.
        #
        #   @return [Time, nil]
        required :last_sign_in_failed_at, Time, nil?: true

        # @!attribute last_sign_in_succeeded_at
        #   When a sign-in with the login last succeeded.
        #
        #   @return [Time, nil]
        required :last_sign_in_succeeded_at, Time, nil?: true

        # @!attribute last_used_at
        #   When a session last used the login.
        #
        #   @return [Time, nil]
        required :last_used_at, Time, nil?: true

        # @!attribute status
        #   `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
        #   one has failed since. `failing`: two or more sign-ins failed in a row; fix the
        #   account and upload the login again to reset it.
        #
        #   @return [Symbol, Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin::Status]
        required :status, enum: -> { Telnyx::MeetingBotLoginGroups::MeetingBotLogin::Status }

        # @!attribute updated_at
        #
        #   @return [Time]
        required :updated_at, Time

        # @!attribute workspace_domain
        #   Google Meet only: the Workspace domain whose single sign-on profile trusts the
        #   uploaded certificate. `null` for Teams.
        #
        #   @return [String, nil]
        required :workspace_domain, String, nil?: true

        # @!method initialize(id:, consecutive_sign_in_failures:, created_at:, email:, is_active:, last_sign_in_failed_at:, last_sign_in_succeeded_at:, last_used_at:, status:, updated_at:, workspace_domain:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin} for more details.
        #
        #   One bot account in a login group. Passwords, certificates, and private keys are
        #   never returned.
        #
        #   @param id [String] Login ID.
        #
        #   @param consecutive_sign_in_failures [Integer] Failed sign-ins since the last success or upload.
        #
        #   @param created_at [Time]
        #
        #   @param email [String] The account's address, lowercased.
        #
        #   @param is_active [Boolean] Whether sessions can use the login.
        #
        #   @param last_sign_in_failed_at [Time, nil] When a sign-in with the login last failed.
        #
        #   @param last_sign_in_succeeded_at [Time, nil] When a sign-in with the login last succeeded.
        #
        #   @param last_used_at [Time, nil] When a session last used the login.
        #
        #   @param status [Symbol, Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin::Status] `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
        #
        #   @param updated_at [Time]
        #
        #   @param workspace_domain [String, nil] Google Meet only: the Workspace domain whose single sign-on profile trusts the u

        # `unused`: no sign-in attempted yet. `ready`: the last sign-in succeeded, or only
        # one has failed since. `failing`: two or more sign-ins failed in a row; fix the
        # account and upload the login again to reset it.
        #
        # @see Telnyx::Models::MeetingBotLoginGroups::MeetingBotLogin#status
        module Status
          extend Telnyx::Internal::Type::Enum

          UNUSED = :unused
          READY = :ready
          FAILING = :failing

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
