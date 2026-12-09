# typed: strong

module Telnyx
  module Models
    class AudioWatermarkDetectionCreateParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::AudioWatermarkDetectionCreateParams,
            Telnyx::Internal::AnyHash
          )
        end

      # The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
      # or AIFF, up to 8 channels, 100 MB and 60 minutes per channel. Send each call leg
      # on its own channel when you have them: a mono mix of both parties reads less
      # reliably.
      sig { returns(Telnyx::Internal::FileInput) }
      attr_accessor :file

      sig do
        params(
          file: Telnyx::Internal::FileInput,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The audio file: WAV (PCM, µ-law, A-law, float), MP3, FLAC, OGG (Vorbis or Opus)
        # or AIFF, up to 8 channels, 100 MB and 60 minutes per channel. Send each call leg
        # on its own channel when you have them: a mono mix of both parties reads less
        # reliably.
        file:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            file: Telnyx::Internal::FileInput,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
