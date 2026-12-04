# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AudioWatermarkDetections#create
    class AudioWatermarkDetectionCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute file
      #   The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
      #   or AIFF, up to 8 channels, 100 MB and 60 minutes per channel. Send each call leg
      #   on its own channel when you have them: a mono mix of both parties reads less
      #   reliably.
      #
      #   @return [Pathname, StringIO, IO, String, Telnyx::FilePart]
      required :file, Telnyx::Internal::Type::FileInput

      # @!method initialize(file:, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::AudioWatermarkDetectionCreateParams} for more details.
      #
      #   @param file [Pathname, StringIO, IO, String, Telnyx::FilePart] The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
