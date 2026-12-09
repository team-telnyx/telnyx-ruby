# typed: strong

module Telnyx
  module Models
    class AudioWatermarkDetectionCreateResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::AudioWatermarkDetectionCreateResponse,
            Telnyx::Internal::AnyHash
          )
        end

      # The result of one watermark detection.
      sig do
        returns(Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data)
      end
      attr_reader :data

      sig do
        params(
          data:
            Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data:
            Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The result of one watermark detection.
        data:
      )
      end

      sig do
        override.returns(
          { data: Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # Unique identifier of this detection. Detections are not stored, so it cannot be
        # retrieved later; quote it when you contact support.
        sig { returns(String) }
        attr_accessor :id

        # What was read.
        sig do
          returns(
            Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio
          )
        end
        attr_reader :audio

        sig do
          params(
            audio:
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio::OrHash
          ).void
        end
        attr_writer :audio

        # The result for each channel of the audio, in channel order.
        sig do
          returns(
            T::Array[
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel
            ]
          )
        end
        attr_accessor :channels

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
        sig do
          returns(
            Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol
          )
        end
        attr_accessor :confidence

        # ISO 8601 timestamp of the detection, in UTC with millisecond precision.
        sig { returns(Time) }
        attr_accessor :created_at

        # Identifies the type of the resource.
        sig do
          returns(
            Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType::TaggedSymbol
          )
        end
        attr_accessor :record_type

        # `true` when the Telnyx TTS watermark was read on at least one channel. A `true`
        # result is very unlikely to be wrong: the watermark carries a checksum that must
        # match. `false` means no watermark was read; it does not prove the audio is not
        # synthetic.
        sig { returns(T::Boolean) }
        attr_accessor :watermark_detected

        # The result of one watermark detection.
        sig do
          params(
            id: String,
            audio:
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio::OrHash,
            channels:
              T::Array[
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel::OrHash
              ],
            confidence:
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::OrSymbol,
            created_at: Time,
            record_type:
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType::OrSymbol,
            watermark_detected: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique identifier of this detection. Detections are not stored, so it cannot be
          # retrieved later; quote it when you contact support.
          id:,
          # What was read.
          audio:,
          # The result for each channel of the audio, in channel order.
          channels:,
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
          confidence:,
          # ISO 8601 timestamp of the detection, in UTC with millisecond precision.
          created_at:,
          # Identifies the type of the resource.
          record_type:,
          # `true` when the Telnyx TTS watermark was read on at least one channel. A `true`
          # result is very unlikely to be wrong: the watermark carries a checksum that must
          # match. `false` means no watermark was read; it does not prove the audio is not
          # synthetic.
          watermark_detected:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              audio:
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio,
              channels:
                T::Array[
                  Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel
                ],
              confidence:
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol,
              created_at: Time,
              record_type:
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType::TaggedSymbol,
              watermark_detected: T::Boolean
            }
          )
        end
        def to_hash
        end

        class Audio < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Audio,
                Telnyx::Internal::AnyHash
              )
            end

          # Number of channels read.
          sig { returns(Integer) }
          attr_accessor :channels

          # Duration of the audio, in milliseconds.
          sig { returns(Integer) }
          attr_accessor :duration_millis

          # Container format of the file as detected, in lower case: for example `wav`,
          # `mp3`, `flac`, `ogg` or `aiff`. On the WebSocket stream, the `format` query
          # parameter.
          sig { returns(String) }
          attr_accessor :format_

          # Sample rate the audio was read at, in Hz. It is the file's own rate from 8000 to
          # 48000, and 24000 for files resampled from a rate outside that range.
          sig { returns(Integer) }
          attr_accessor :sample_rate

          # What was read.
          sig do
            params(
              channels: Integer,
              duration_millis: Integer,
              format_: String,
              sample_rate: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # Number of channels read.
            channels:,
            # Duration of the audio, in milliseconds.
            duration_millis:,
            # Container format of the file as detected, in lower case: for example `wav`,
            # `mp3`, `flac`, `ogg` or `aiff`. On the WebSocket stream, the `format` query
            # parameter.
            format_:,
            # Sample rate the audio was read at, in Hz. It is the file's own rate from 8000 to
            # 48000, and 24000 for files resampled from a rate outside that range.
            sample_rate:
          )
          end

          sig do
            override.returns(
              {
                channels: Integer,
                duration_millis: Integer,
                format_: String,
                sample_rate: Integer
              }
            )
          end
          def to_hash
          end
        end

        class Channel < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Channel,
                Telnyx::Internal::AnyHash
              )
            end

          # Zero-based channel index.
          sig { returns(Integer) }
          attr_accessor :channel

          # `true` when the watermark was read on this channel.
          sig { returns(T::Boolean) }
          attr_accessor :watermark_detected

          sig do
            params(channel: Integer, watermark_detected: T::Boolean).returns(
              T.attached_class
            )
          end
          def self.new(
            # Zero-based channel index.
            channel:,
            # `true` when the watermark was read on this channel.
            watermark_detected:
          )
          end

          sig do
            override.returns(
              { channel: Integer, watermark_detected: T::Boolean }
            )
          end
          def to_hash
          end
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
        module Confidence
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          HIGH =
            T.let(
              :high,
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol
            )
          MEDIUM =
            T.let(
              :medium,
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol
            )
          LOW =
            T.let(
              :low,
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::Confidence::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Identifies the type of the resource.
        module RecordType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUDIO_WATERMARK_DETECTION =
            T.let(
              :audio_watermark_detection,
              Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::AudioWatermarkDetectionCreateResponse::Data::RecordType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
