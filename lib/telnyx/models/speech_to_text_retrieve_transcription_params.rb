# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::SpeechToText#retrieve_transcription
    class SpeechToTextRetrieveTranscriptionParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      # @!attribute input_format
      #   The format of input audio stream. Supported formats vary by engine and model;
      #   `mulaw` and `alaw` are raw telephony encodings and need `sample_rate`. See
      #   [Audio formats](https://developers.telnyx.com/docs/voice/stt/websocket-streaming/parameters/audio-formats).
      #
      #   @return [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::InputFormat]
      required :input_format, enum: -> { Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat }

      # @!attribute transcription_engine
      #   The transcription engine to use for processing the audio stream.
      #
      #   @return [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine]
      required :transcription_engine,
               enum: -> { Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine }

      # @!attribute endpointing
      #   Silence duration (in milliseconds) that triggers end-of-speech detection. When
      #   set, the engine uses this value to determine when a speaker has stopped talking.
      #   Supported by `xAI`, `Deepgram`, `Google`, `Speechmatics`
      #   (`speechmatics/standard` only; `speechmatics/linden-1` uses fixed service-side
      #   voice activity detection and ignores it), and `Soniox`. `Soniox` accepts values
      #   between 500 and 3000. Other engines may not support this parameter.
      #
      #   @return [Integer, nil]
      optional :endpointing, Integer

      # @!attribute interim_results
      #   Whether to receive interim transcription results.
      #
      #   @return [Boolean, nil]
      optional :interim_results, Telnyx::Internal::Type::Boolean

      # @!attribute keyterm
      #   A key term to boost in the transcription. The engine will be more likely to
      #   recognize this term. Can be specified multiple times for multiple terms.
      #
      #   @return [String, nil]
      optional :keyterm, String

      # @!attribute keywords
      #   Comma-separated list of keywords to boost in the transcription. The engine will
      #   prioritize recognition of these words.
      #
      #   @return [String, nil]
      optional :keywords, String

      # @!attribute language
      #   The language spoken in the audio stream. For `cohere/ar-stt`, this must be `ar`
      #   or `en` — unlike other engines, Cohere does not auto-detect the language, and
      #   rejects unsupported values including `auto`; omitting it defaults to `ar`. For
      #   `speechmatics/linden-1`, omitting it defaults to `en`; `auto`, `auto_beta`,
      #   `multi`, or a language outside its supported list is rejected when the
      #   connection is established. `speechmatics/linden-1` also accepts `en-US`,
      #   `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`, which select the spelling or
      #   script variant (`en` alone uses the default spelling).
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute model
      #   The specific model to use within the selected transcription engine.
      #
      #   @return [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::Model, nil]
      optional :model, enum: -> { Telnyx::SpeechToTextRetrieveTranscriptionParams::Model }

      # @!attribute redact
      #   Enable redaction of sensitive information (e.g., PCI data, SSN) from
      #   transcription results. Supported values depend on the transcription engine.
      #
      #   @return [String, nil]
      optional :redact, String

      # @!attribute sample_rate
      #   Audio sample rate in Hz. Required when `input_format` is a raw encoding
      #   (`linear16`, `linear32`) — those formats carry no header metadata. Ignored for
      #   container formats (`mp3`, `wav`), which self-describe their rate.
      #   `speechmatics/linden-1` accepts only `16000`.
      #
      #   @return [Integer, nil]
      optional :sample_rate, Integer

      # @!method initialize(input_format:, transcription_engine:, endpointing: nil, interim_results: nil, keyterm: nil, keywords: nil, language: nil, model: nil, redact: nil, sample_rate: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::SpeechToTextRetrieveTranscriptionParams} for more details.
      #
      #   @param input_format [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::InputFormat] The format of input audio stream. Supported formats vary by engine and model; `m
      #
      #   @param transcription_engine [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine] The transcription engine to use for processing the audio stream.
      #
      #   @param endpointing [Integer] Silence duration (in milliseconds) that triggers end-of-speech detection. When s
      #
      #   @param interim_results [Boolean] Whether to receive interim transcription results.
      #
      #   @param keyterm [String] A key term to boost in the transcription. The engine will be more likely to reco
      #
      #   @param keywords [String] Comma-separated list of keywords to boost in the transcription. The engine will
      #
      #   @param language [String] The language spoken in the audio stream. For `cohere/ar-stt`, this must be `ar`
      #
      #   @param model [Symbol, Telnyx::Models::SpeechToTextRetrieveTranscriptionParams::Model] The specific model to use within the selected transcription engine.
      #
      #   @param redact [String] Enable redaction of sensitive information (e.g., PCI data, SSN) from transcripti
      #
      #   @param sample_rate [Integer] Audio sample rate in Hz. Required when `input_format` is a raw encoding (`linear
      #
      #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

      # The format of input audio stream. Supported formats vary by engine and model;
      # `mulaw` and `alaw` are raw telephony encodings and need `sample_rate`. See
      # [Audio formats](https://developers.telnyx.com/docs/voice/stt/websocket-streaming/parameters/audio-formats).
      module InputFormat
        extend Telnyx::Internal::Type::Enum

        MP3 = :mp3
        WAV = :wav
        LINEAR16 = :linear16
        LINEAR32 = :linear32
        MULAW = :mulaw
        ALAW = :alaw

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The transcription engine to use for processing the audio stream.
      module TranscriptionEngine
        extend Telnyx::Internal::Type::Enum

        AZURE = :Azure
        DEEPGRAM = :Deepgram
        GOOGLE = :Google
        TELNYX = :Telnyx
        X_AI = :xAI
        SPEECHMATICS = :Speechmatics
        SONIOX = :Soniox
        PARAKEET = :Parakeet
        HUMAIN = :Humain
        RESON8 = :Reson8
        COHERE = :Cohere
        FISH_AUDIO = :FishAudio

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The specific model to use within the selected transcription engine.
      module Model
        extend Telnyx::Internal::Type::Enum

        FAST = :fast
        DEEPGRAM_NOVA_2 = :"deepgram/nova-2"
        DEEPGRAM_NOVA_3 = :"deepgram/nova-3"
        LATEST_LONG = :latest_long
        LATEST_SHORT = :latest_short
        COMMAND_AND_SEARCH = :command_and_search
        PHONE_CALL = :phone_call
        VIDEO = :video
        DEFAULT = :default
        MEDICAL_CONVERSATION = :medical_conversation
        MEDICAL_DICTATION = :medical_dictation
        OPENAI_WHISPER_TINY = :"openai/whisper-tiny"
        OPENAI_WHISPER_LARGE_V3_TURBO = :"openai/whisper-large-v3-turbo"
        XAI_GROK_STT = :"xai/grok-stt"
        SPEECHMATICS_STANDARD = :"speechmatics/standard"
        SPEECHMATICS_LINDEN_1 = :"speechmatics/linden-1"
        SONIOX_STT_RT_V4 = :"soniox/stt-rt-v4"
        SONIOX_STT_RT_V6 = :"soniox/stt-rt-v6"
        NVIDIA_PARAKEET_V3 = :"nvidia/parakeet-v3"
        OMI_HEALTH_OMI_MED_STT_V1 = :"omi-health/omi-med-stt-v1"
        HUMAIN_REALTIME = :"humain/realtime"
        RESON8_TURNS = :"reson8/turns"
        FISH_TRANSCRIBE_STREAM_2 = :"fish/transcribe-stream-2"
        COHERE_AR_STT = :"cohere/ar-stt"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
