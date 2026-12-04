# frozen_string_literal: true

module Telnyx
  module Resources
    # Detect the Telnyx text-to-speech watermark in audio.
    class AudioWatermarkDetections
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::AudioWatermarkDetectionCreateParams} for more details.
      #
      # Upload an audio file and check whether it contains the watermark that Telnyx
      # text-to-speech embeds in synthesized speech. The request is synchronous: the
      # response carries the result. Every channel is read on its own, so in a call
      # recorded with one channel per leg, the result shows which leg carries Telnyx TTS
      # audio.
      #
      # Supported formats: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or
      # Opus) and AIFF, with up to 8 channels. Audio from 8 kHz to 48 kHz is read at its
      # own rate; other rates are resampled to 24 kHz first. The file can be up to 100
      # MB and 60 minutes per channel. AAC/M4A and video containers are not supported;
      # convert them first.
      #
      # The audio is held in memory for the read only and is not stored. The response
      # never contains the watermark payload or the organization the audio was
      # synthesized for.
      #
      # For audio that is still coming in, use the WebSocket endpoint
      # `wss://api.telnyx.com/v2/audio_watermark_detections/stream`.
      #
      # @overload create(file:, request_options: {})
      #
      # @param file [Pathname, StringIO, IO, String, Telnyx::FilePart] The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::AudioWatermarkDetectionCreateResponse]
      #
      # @see Telnyx::Models::AudioWatermarkDetectionCreateParams
      def create(params)
        parsed, options = Telnyx::AudioWatermarkDetectionCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "audio_watermark_detections",
          headers: {"content-type" => "multipart/form-data"},
          body: parsed,
          model: Telnyx::Models::AudioWatermarkDetectionCreateResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
