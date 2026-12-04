# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AudioWatermarkDetections#create
    class AudioWatermarkDetectionCreateResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   The result of one watermark detection.
      #
      #   @return [Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data]
      required :data, -> { Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data }

      # @!method initialize(data:)
      #   @param data [Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data] The result of one watermark detection.

      # @see Telnyx::Models::AudioWatermarkDetectionCreateResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier of this detection. Detections are not stored, so it cannot be
        #   retrieved later; quote it when you contact support.
        #
        #   @return [String]
        required :id, String

        # @!attribute audio
        #   What was read.
        #
        #   @return [Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio]
        required :audio, -> { Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio }

        # @!attribute channels
        #   The result for each channel of the audio, in channel order.
        #
        #   @return [Array<Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel>]
        required :channels,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel] }

        # @!attribute confidence
        #   How much to rely on `watermark_detected`. When a watermark was detected, the
        #   confidence of the best channel; otherwise the confidence of the least certain
        #   channel.
        #
        #   - `high`: the watermark read directly; or no watermark and no sign of one in at
        #     least 20 seconds of audio, or in a channel of digital silence.
        #   - `medium`: the watermark read only after a wider search, for example after
        #     skipping unmarked stretches; or no watermark and no sign of one in less than
        #     20 seconds of audio.
        #   - `low`: no watermark could be read, but the audio shows signs of one (for
        #     example, marked audio too damaged by compression to read); or less than 2
        #     seconds of audio.
        #
        #   @return [Symbol, Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence]
        required :confidence, enum: -> { Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence }

        # @!attribute created_at
        #   ISO 8601 timestamp of the detection, in UTC with millisecond precision.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute record_type
        #   Identifies the type of the resource.
        #
        #   @return [Symbol, Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType]
        required :record_type,
                 enum: -> { Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType }

        # @!attribute watermark_detected
        #   `true` when the Telnyx TTS watermark was read on at least one channel. A `true`
        #   result is very unlikely to be wrong: the watermark carries a checksum that must
        #   match. `false` means no watermark was read; it does not prove the audio is not
        #   synthetic.
        #
        #   @return [Boolean]
        required :watermark_detected, Telnyx::Internal::Type::Boolean

        # @!method initialize(id:, audio:, channels:, confidence:, created_at:, record_type:, watermark_detected:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data} for more details.
        #
        #   The result of one watermark detection.
        #
        #   @param id [String] Unique identifier of this detection. Detections are not stored, so it cannot be
        #
        #   @param audio [Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio] What was read.
        #
        #   @param channels [Array<Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel>] The result for each channel of the audio, in channel order.
        #
        #   @param confidence [Symbol, Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence] How much to rely on `watermark_detected`. When a watermark was detected, the con
        #
        #   @param created_at [Time] ISO 8601 timestamp of the detection, in UTC with millisecond precision.
        #
        #   @param record_type [Symbol, Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType] Identifies the type of the resource.
        #
        #   @param watermark_detected [Boolean] `true` when the Telnyx TTS watermark was read on at least one channel. A `true`

        # @see Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data#audio
        class Audio < Telnyx::Internal::Type::BaseModel
          # @!attribute channels
          #   Number of channels read.
          #
          #   @return [Integer]
          required :channels, Integer

          # @!attribute duration_millis
          #   Duration of the audio, in milliseconds.
          #
          #   @return [Integer]
          required :duration_millis, Integer

          # @!attribute format_
          #   Container format of the file as detected, in lower case: for example `wav`,
          #   `mp3`, `flac`, `ogg` or `aiff`. On the WebSocket stream, the `format` query
          #   parameter.
          #
          #   @return [String]
          required :format_, String, api_name: :format

          # @!attribute sample_rate
          #   Sample rate the audio was read at, in Hz. It is the file's own rate from 8000 to
          #   48000, and 24000 for files resampled from a rate outside that range.
          #
          #   @return [Integer]
          required :sample_rate, Integer

          # @!method initialize(channels:, duration_millis:, format_:, sample_rate:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio} for more
          #   details.
          #
          #   What was read.
          #
          #   @param channels [Integer] Number of channels read.
          #
          #   @param duration_millis [Integer] Duration of the audio, in milliseconds.
          #
          #   @param format_ [String] Container format of the file as detected, in lower case: for example `wav`, `mp3
          #
          #   @param sample_rate [Integer] Sample rate the audio was read at, in Hz. It is the file's own rate from 8000 to
        end

        class Channel < Telnyx::Internal::Type::BaseModel
          # @!attribute channel
          #   Zero-based channel index.
          #
          #   @return [Integer]
          required :channel, Integer

          # @!attribute watermark_detected
          #   `true` when the watermark was read on this channel.
          #
          #   @return [Boolean]
          required :watermark_detected, Telnyx::Internal::Type::Boolean

          # @!method initialize(channel:, watermark_detected:)
          #   @param channel [Integer] Zero-based channel index.
          #
          #   @param watermark_detected [Boolean] `true` when the watermark was read on this channel.
        end

        # How much to rely on `watermark_detected`. When a watermark was detected, the
        # confidence of the best channel; otherwise the confidence of the least certain
        # channel.
        #
        # - `high`: the watermark read directly; or no watermark and no sign of one in at
        #   least 20 seconds of audio, or in a channel of digital silence.
        # - `medium`: the watermark read only after a wider search, for example after
        #   skipping unmarked stretches; or no watermark and no sign of one in less than
        #   20 seconds of audio.
        # - `low`: no watermark could be read, but the audio shows signs of one (for
        #   example, marked audio too damaged by compression to read); or less than 2
        #   seconds of audio.
        #
        # @see Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data#confidence
        module Confidence
          extend Telnyx::Internal::Type::Enum

          HIGH = :high
          MEDIUM = :medium
          LOW = :low

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Identifies the type of the resource.
        #
        # @see Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data#record_type
        module RecordType
          extend Telnyx::Internal::Type::Enum

          AUDIO_WATERMARK_DETECTION = :audio_watermark_detection

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
