# typed: strong

module Telnyx
  module Models
    class MeetingBotLoginGroupCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::MeetingBotLoginGroupCreateParams,
            Telnyx::Internal::AnyHash
          )
        end

      # Letters, digits, spaces, and underscores, with at least one letter or digit.
      # Unique per platform within the account.
      sig { returns(String) }
      attr_accessor :name

      sig do
        returns(Telnyx::MeetingBotLoginGroupCreateParams::Platform::OrSymbol)
      end
      attr_accessor :platform

      sig do
        params(
          name: String,
          platform:
            Telnyx::MeetingBotLoginGroupCreateParams::Platform::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Letters, digits, spaces, and underscores, with at least one letter or digit.
        # Unique per platform within the account.
        name:,
        platform:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            name: String,
            platform:
              Telnyx::MeetingBotLoginGroupCreateParams::Platform::OrSymbol,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      module Platform
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::MeetingBotLoginGroupCreateParams::Platform)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        GOOGLE_MEET =
          T.let(
            :google_meet,
            Telnyx::MeetingBotLoginGroupCreateParams::Platform::TaggedSymbol
          )
        TEAMS =
          T.let(
            :teams,
            Telnyx::MeetingBotLoginGroupCreateParams::Platform::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::MeetingBotLoginGroupCreateParams::Platform::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
