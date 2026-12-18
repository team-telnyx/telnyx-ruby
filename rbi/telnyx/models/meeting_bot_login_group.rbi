# typed: strong

module Telnyx
  module Models
    class MeetingBotLoginGroup < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::MeetingBotLoginGroup, Telnyx::Internal::AnyHash)
        end

      # Login group ID: `blg_` followed by 16 letters or digits.
      sig { returns(String) }
      attr_accessor :id

      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(T::Array[Telnyx::MeetingBotLoginGroups::MeetingBotLogin]) }
      attr_accessor :logins

      # Group name, unique per platform within the account.
      sig { returns(String) }
      attr_accessor :name

      # The meeting platform the group's accounts sign in to.
      sig { returns(Telnyx::MeetingBotLoginGroup::Platform::TaggedSymbol) }
      attr_accessor :platform

      sig do
        params(
          id: String,
          created_at: Time,
          logins:
            T::Array[Telnyx::MeetingBotLoginGroups::MeetingBotLogin::OrHash],
          name: String,
          platform: Telnyx::MeetingBotLoginGroup::Platform::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # Login group ID: `blg_` followed by 16 letters or digits.
        id:,
        created_at:,
        logins:,
        # Group name, unique per platform within the account.
        name:,
        # The meeting platform the group's accounts sign in to.
        platform:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            logins: T::Array[Telnyx::MeetingBotLoginGroups::MeetingBotLogin],
            name: String,
            platform: Telnyx::MeetingBotLoginGroup::Platform::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The meeting platform the group's accounts sign in to.
      module Platform
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Telnyx::MeetingBotLoginGroup::Platform) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        GOOGLE_MEET =
          T.let(
            :google_meet,
            Telnyx::MeetingBotLoginGroup::Platform::TaggedSymbol
          )
        TEAMS =
          T.let(:teams, Telnyx::MeetingBotLoginGroup::Platform::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Telnyx::MeetingBotLoginGroup::Platform::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
