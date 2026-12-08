# typed: strong

module Telnyx
  module Resources
    # Detect the Telnyx text-to-speech watermark in audio.
    class AudioWatermarkDetections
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
      sig do
        params(
          file: Telnyx::Internal::FileInput,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::AudioWatermarkDetectionCreateResponse)
      end
      def create(
        # The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
        # or AIFF, up to 8 channels, 100 MB and 60 minutes per channel. Send each call leg
        # on its own channel when you have them: a mono mix of both parties reads less
        # reliably.
        file:,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
