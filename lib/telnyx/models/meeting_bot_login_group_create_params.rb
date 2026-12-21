# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingBotLoginGroups#create
    class MeetingBotLoginGroupCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute name
      #   Letters, digits, spaces, and underscores, with at least one letter or digit.
      #   Unique per platform within the account.
      #
      #   @return [String]
      required :name, String

      # @!attribute platform
      #
      #   @return [Symbol, Telnyx::Models::MeetingBotLoginGroupCreateParams::Platform]
      required :platform, enum: -> { Telnyx::MeetingBotLoginGroupCreateParams::Platform }

      # @!method initialize(name:, platform:, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MeetingBotLoginGroupCreateParams} for more details.
      #
      #   @param name [String] Letters, digits, spaces, and underscores, with at least one letter or digit. Uni
      #
      #   @param platform [Symbol, Telnyx::Models::MeetingBotLoginGroupCreateParams::Platform]
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      module Platform
        extend Telnyx::Internal::Type::Enum

        GOOGLE_MEET = :google_meet
        TEAMS = :teams

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
