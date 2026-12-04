# typed: strong

module Telnyx
  module Models
    class SpeechToTextRetrieveTranscriptionParams < Telnyx::Internal::Type::BaseModel
      extend Telnyx::Internal::Type::RequestParameters::Converter
      include Telnyx::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Telnyx::SpeechToTextRetrieveTranscriptionParams,
            Telnyx::Internal::AnyHash
          )
        end

      # The format of input audio stream. Supported formats vary by engine and model;
      # `mulaw` and `alaw` are raw telephony encodings and need `sample_rate`. See
      # [Audio formats](https://developers.telnyx.com/docs/voice/stt/websocket-streaming/parameters/audio-formats).
      sig do
        returns(
          Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::OrSymbol
        )
      end
      attr_accessor :input_format

      # The transcription engine to use for processing the audio stream.
      sig do
        returns(
          Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::OrSymbol
        )
      end
      attr_accessor :transcription_engine

      # Silence duration (in milliseconds) that triggers end-of-speech detection. When
      # set, the engine uses this value to determine when a speaker has stopped talking.
      # Supported by `xAI`, `Deepgram`, `Google`, `Speechmatics`
      # (`speechmatics/standard` only; `speechmatics/linden-1` uses fixed service-side
      # voice activity detection and ignores it), and `Soniox`. `Soniox` accepts values
      # between 500 and 3000. Other engines may not support this parameter.
      sig { returns(T.nilable(Integer)) }
      attr_reader :endpointing

      sig { params(endpointing: Integer).void }
      attr_writer :endpointing

      # Whether to receive interim transcription results.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :interim_results

      sig { params(interim_results: T::Boolean).void }
      attr_writer :interim_results

      # A key term to boost in the transcription. The engine will be more likely to
      # recognize this term. Can be specified multiple times for multiple terms.
      sig { returns(T.nilable(String)) }
      attr_reader :keyterm

      sig { params(keyterm: String).void }
      attr_writer :keyterm

      # Comma-separated list of keywords to boost in the transcription. The engine will
      # prioritize recognition of these words.
      sig { returns(T.nilable(String)) }
      attr_reader :keywords

      sig { params(keywords: String).void }
      attr_writer :keywords

      # The language spoken in the audio stream. For `cohere/ar-stt`, this must be `ar`
      # or `en` — unlike other engines, Cohere does not auto-detect the language, and
      # rejects unsupported values including `auto`; omitting it defaults to `ar`. For
      # `speechmatics/linden-1`, omitting it defaults to `en`; `auto`, `auto_beta`,
      # `multi`, or a language outside its supported list is rejected when the
      # connection is established. `speechmatics/linden-1` also accepts `en-US`,
      # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`, which select the spelling or
      # script variant (`en` alone uses the default spelling).
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # The specific model to use within the selected transcription engine.
      sig do
        returns(
          T.nilable(
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::OrSymbol
          )
        )
      end
      attr_reader :model

      sig do
        params(
          model:
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::OrSymbol
        ).void
      end
      attr_writer :model

      # Enable redaction of sensitive information (e.g., PCI data, SSN) from
      # transcription results. Supported values depend on the transcription engine.
      sig { returns(T.nilable(String)) }
      attr_reader :redact

      sig { params(redact: String).void }
      attr_writer :redact

      # Audio sample rate in Hz. Required when `input_format` is a raw encoding
      # (`linear16`, `linear32`) — those formats carry no header metadata. Ignored for
      # container formats (`mp3`, `wav`), which self-describe their rate.
      # `speechmatics/linden-1` accepts only `16000`.
      sig { returns(T.nilable(Integer)) }
      attr_reader :sample_rate

      sig { params(sample_rate: Integer).void }
      attr_writer :sample_rate

      sig do
        params(
          input_format:
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::OrSymbol,
          transcription_engine:
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::OrSymbol,
          endpointing: Integer,
          interim_results: T::Boolean,
          keyterm: String,
          keywords: String,
          language: String,
          model:
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::OrSymbol,
          redact: String,
          sample_rate: Integer,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The format of input audio stream. Supported formats vary by engine and model;
        # `mulaw` and `alaw` are raw telephony encodings and need `sample_rate`. See
        # [Audio formats](https://developers.telnyx.com/docs/voice/stt/websocket-streaming/parameters/audio-formats).
        input_format:,
        # The transcription engine to use for processing the audio stream.
        transcription_engine:,
        # Silence duration (in milliseconds) that triggers end-of-speech detection. When
        # set, the engine uses this value to determine when a speaker has stopped talking.
        # Supported by `xAI`, `Deepgram`, `Google`, `Speechmatics`
        # (`speechmatics/standard` only; `speechmatics/linden-1` uses fixed service-side
        # voice activity detection and ignores it), and `Soniox`. `Soniox` accepts values
        # between 500 and 3000. Other engines may not support this parameter.
        endpointing: nil,
        # Whether to receive interim transcription results.
        interim_results: nil,
        # A key term to boost in the transcription. The engine will be more likely to
        # recognize this term. Can be specified multiple times for multiple terms.
        keyterm: nil,
        # Comma-separated list of keywords to boost in the transcription. The engine will
        # prioritize recognition of these words.
        keywords: nil,
        # The language spoken in the audio stream. For `cohere/ar-stt`, this must be `ar`
        # or `en` — unlike other engines, Cohere does not auto-detect the language, and
        # rejects unsupported values including `auto`; omitting it defaults to `ar`. For
        # `speechmatics/linden-1`, omitting it defaults to `en`; `auto`, `auto_beta`,
        # `multi`, or a language outside its supported list is rejected when the
        # connection is established. `speechmatics/linden-1` also accepts `en-US`,
        # `en-GB`, `en-AU`, `cmn-Hans`, and `cmn-Hant`, which select the spelling or
        # script variant (`en` alone uses the default spelling).
        language: nil,
        # The specific model to use within the selected transcription engine.
        model: nil,
        # Enable redaction of sensitive information (e.g., PCI data, SSN) from
        # transcription results. Supported values depend on the transcription engine.
        redact: nil,
        # Audio sample rate in Hz. Required when `input_format` is a raw encoding
        # (`linear16`, `linear32`) — those formats carry no header metadata. Ignored for
        # container formats (`mp3`, `wav`), which self-describe their rate.
        # `speechmatics/linden-1` accepts only `16000`.
        sample_rate: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            input_format:
              Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::OrSymbol,
            transcription_engine:
              Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::OrSymbol,
            endpointing: Integer,
            interim_results: T::Boolean,
            keyterm: String,
            keywords: String,
            language: String,
            model:
              Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::OrSymbol,
            redact: String,
            sample_rate: Integer,
            request_options: Telnyx::RequestOptions
          }
        )
      end
      def to_hash
      end

      # The format of input audio stream. Supported formats vary by engine and model;
      # `mulaw` and `alaw` are raw telephony encodings and need `sample_rate`. See
      # [Audio formats](https://developers.telnyx.com/docs/voice/stt/websocket-streaming/parameters/audio-formats).
      module InputFormat
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MP3 =
          T.let(
            :mp3,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )
        WAV =
          T.let(
            :wav,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )
        LINEAR16 =
          T.let(
            :linear16,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )
        LINEAR32 =
          T.let(
            :linear32,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )
        MULAW =
          T.let(
            :mulaw,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )
        ALAW =
          T.let(
            :alaw,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::SpeechToTextRetrieveTranscriptionParams::InputFormat::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The transcription engine to use for processing the audio stream.
      module TranscriptionEngine
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AZURE =
          T.let(
            :Azure,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        DEEPGRAM =
          T.let(
            :Deepgram,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        GOOGLE =
          T.let(
            :Google,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        TELNYX =
          T.let(
            :Telnyx,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        X_AI =
          T.let(
            :xAI,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        SPEECHMATICS =
          T.let(
            :Speechmatics,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        SONIOX =
          T.let(
            :Soniox,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        PARAKEET =
          T.let(
            :Parakeet,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        HUMAIN =
          T.let(
            :Humain,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        RESON8 =
          T.let(
            :Reson8,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        COHERE =
          T.let(
            :Cohere,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )
        FISH_AUDIO =
          T.let(
            :FishAudio,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::SpeechToTextRetrieveTranscriptionParams::TranscriptionEngine::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The specific model to use within the selected transcription engine.
      module Model
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Telnyx::SpeechToTextRetrieveTranscriptionParams::Model
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FAST =
          T.let(
            :fast,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        DEEPGRAM_NOVA_2 =
          T.let(
            :"deepgram/nova-2",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        DEEPGRAM_NOVA_3 =
          T.let(
            :"deepgram/nova-3",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        LATEST_LONG =
          T.let(
            :latest_long,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        LATEST_SHORT =
          T.let(
            :latest_short,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        COMMAND_AND_SEARCH =
          T.let(
            :command_and_search,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        PHONE_CALL =
          T.let(
            :phone_call,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        VIDEO =
          T.let(
            :video,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        DEFAULT =
          T.let(
            :default,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        MEDICAL_CONVERSATION =
          T.let(
            :medical_conversation,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        MEDICAL_DICTATION =
          T.let(
            :medical_dictation,
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        OPENAI_WHISPER_TINY =
          T.let(
            :"openai/whisper-tiny",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        OPENAI_WHISPER_LARGE_V3_TURBO =
          T.let(
            :"openai/whisper-large-v3-turbo",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        XAI_GROK_STT =
          T.let(
            :"xai/grok-stt",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        SPEECHMATICS_STANDARD =
          T.let(
            :"speechmatics/standard",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        SPEECHMATICS_LINDEN_1 =
          T.let(
            :"speechmatics/linden-1",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        SONIOX_STT_RT_V4 =
          T.let(
            :"soniox/stt-rt-v4",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        SONIOX_STT_RT_V6 =
          T.let(
            :"soniox/stt-rt-v6",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        NVIDIA_PARAKEET_V3 =
          T.let(
            :"nvidia/parakeet-v3",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        OMI_HEALTH_OMI_MED_STT_V1 =
          T.let(
            :"omi-health/omi-med-stt-v1",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        HUMAIN_REALTIME =
          T.let(
            :"humain/realtime",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        RESON8_TURNS =
          T.let(
            :"reson8/turns",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        FISH_TRANSCRIBE_STREAM_2 =
          T.let(
            :"fish/transcribe-stream-2",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )
        COHERE_AR_STT =
          T.let(
            :"cohere/ar-stt",
            Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::SpeechToTextRetrieveTranscriptionParams::Model::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
