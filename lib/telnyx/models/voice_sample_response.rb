# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::VoiceSamples#create
    class VoiceSampleResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   A reusable reference recording for voice cloning.
      #
      #   @return [Telnyx::Models::VoiceSampleData, nil]
      optional :data, -> { Telnyx::VoiceSampleData }

      # @!method initialize(data: nil)
      #   Response envelope for a single voice sample.
      #
      #   @param data [Telnyx::Models::VoiceSampleData] A reusable reference recording for voice cloning.
    end
  end
end
