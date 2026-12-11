# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Audio#transcribe
      class AudioTranscribeResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute text
        #   The transcribed text for the audio file.
        #
        #   @return [String]
        required :text, String

        # @!attribute duration
        #   The duration of the audio file in seconds. Returned by
        #   `distil-whisper/distil-large-v2`, the `deepgram/*` models, `reson8/prerecorded`,
        #   and `fish/transcribe-2-pro` when `response_format` is `verbose_json`. Not
        #   returned by `openai/whisper-large-v3-turbo`.
        #
        #   @return [Float, nil]
        optional :duration, Float

        # @!attribute segments
        #   Segments of the transcribed text and their corresponding details. Returned by
        #   `distil-whisper/distil-large-v2`, the `deepgram/*` models, `reson8/prerecorded`,
        #   `fish/transcribe-2-pro`, and the Parakeet models with `diarize` when
        #   `response_format` is `verbose_json`; Deepgram, `reson8/prerecorded`,
        #   `fish/transcribe-2-pro`, and Parakeet segments also carry nested `words`, and
        #   `speakers` when diarized. Not returned by `openai/whisper-large-v3-turbo`.
        #
        #   @return [Array<Telnyx::Models::AI::AudioTranscribeResponse::Segment>, nil]
        optional :segments,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AI::AudioTranscribeResponse::Segment] }

        # @!attribute words
        #   Word-level timestamps and optional speaker labels. Only returned by the
        #   `deepgram/*` models when word-level output is enabled via `model_config`.
        #
        #   @return [Array<Telnyx::Models::AI::AudioTranscriptionResponseWord>, nil]
        optional :words, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::AudioTranscriptionResponseWord] }

        # @!method initialize(text:, duration: nil, segments: nil, words: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::AudioTranscribeResponse} for more details.
        #
        #   Response fields vary by model. `distil-whisper/distil-large-v2` returns `text`,
        #   `duration`, and `segments` in `verbose_json` mode.
        #   `openai/whisper-large-v3-turbo` returns `text` only. The `deepgram/*` models
        #   return `text` and, depending on `model_config`, may include `words` with
        #   per-word timestamps and speaker labels. The Parakeet models
        #   (`nvidia/parakeet-v3`, `omi-health/omi-med-stt-v1`) return `text` only; with
        #   `diarize`, in `verbose_json` mode, they also return `duration` and one segment
        #   per speaker turn with `words` and speaker labels. `reson8/prerecorded` returns
        #   `text` and, in `verbose_json` mode, `duration` and `segments` with `words`; with
        #   `diarize`, one segment per speaker turn with speaker labels.
        #   `fish/transcribe-2-pro` returns the same shape as `reson8/prerecorded`.
        #
        #   @param text [String] The transcribed text for the audio file.
        #
        #   @param duration [Float] The duration of the audio file in seconds. Returned by `distil-whisper/distil-la
        #
        #   @param segments [Array<Telnyx::Models::AI::AudioTranscribeResponse::Segment>] Segments of the transcribed text and their corresponding details. Returned by `d
        #
        #   @param words [Array<Telnyx::Models::AI::AudioTranscriptionResponseWord>] Word-level timestamps and optional speaker labels. Only returned by the `deepgra

        class Segment < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the segment.
          #
          #   @return [Float]
          required :id, Float

          # @!attribute end_
          #   End time of the segment in seconds.
          #
          #   @return [Float]
          required :end_, Float, api_name: :end

          # @!attribute start
          #   Start time of the segment in seconds.
          #
          #   @return [Float]
          required :start, Float

          # @!attribute text
          #   Text content of the segment.
          #
          #   @return [String]
          required :text, String

          # @!attribute channel
          #   Zero-indexed audio channel of this segment. Returned by the `deepgram/*` models
          #   when `multichannel` is enabled via `model_config` and the file has more than one
          #   channel. Segments from all channels are merged in one list ordered by start
          #   time.
          #
          #   @return [Integer, nil]
          optional :channel, Integer

          # @!attribute speakers
          #   Speaker indices heard in this segment. Returned by the `deepgram/*` models,
          #   `reson8/prerecorded`, `fish/transcribe-2-pro`, and the Parakeet models when
          #   `diarize` is enabled via `model_config`. With `multichannel`, speakers are
          #   numbered per channel from 0, so identify a speaker by (`channel`, speaker).
          #
          #   @return [Array<Integer>, nil]
          optional :speakers, Telnyx::Internal::Type::ArrayOf[Integer]

          # @!attribute words
          #   Word-level timing detail for this segment. Returned by the `deepgram/*` models
          #   when word-level output is enabled via `model_config`, and by
          #   `reson8/prerecorded` and `fish/transcribe-2-pro`.
          #
          #   @return [Array<Telnyx::Models::AI::AudioTranscriptionResponseWord>, nil]
          optional :words, -> { Telnyx::Internal::Type::ArrayOf[Telnyx::AI::AudioTranscriptionResponseWord] }

          # @!method initialize(id:, end_:, start:, text:, channel: nil, speakers: nil, words: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::AudioTranscribeResponse::Segment} for more details.
          #
          #   @param id [Float] Unique identifier of the segment.
          #
          #   @param end_ [Float] End time of the segment in seconds.
          #
          #   @param start [Float] Start time of the segment in seconds.
          #
          #   @param text [String] Text content of the segment.
          #
          #   @param channel [Integer] Zero-indexed audio channel of this segment. Returned by the `deepgram/*` models
          #
          #   @param speakers [Array<Integer>] Speaker indices heard in this segment. Returned by the `deepgram/*` models, `res
          #
          #   @param words [Array<Telnyx::Models::AI::AudioTranscriptionResponseWord>] Word-level timing detail for this segment. Returned by the `deepgram/*` models w
        end
      end
    end
  end
end
