# typed: strong

module Telnyx
  module Resources
    class SpeechToText
      # Retrieve the canonical list of supported speech-to-text providers, models,
      # accepted language codes, and the service types each model supports.
      #
      # Service types:
      #
      # - `streaming` — standalone WebSocket transcription via
      #   `/speech-to-text/transcription`.
      # - `file_based` — file-based transcription via `/ai/audio/transcriptions`.
      # - `in_call` — live call transcription via Call Control `transcription_start`.
      # - `ai_assistant` — STT configured on a Call Control AI Assistant via
      #   voice-assistant `TranscriptionConfig` (covers both live-streaming and
      #   non-streaming/batch models).
      #
      # Use this endpoint to discover which (provider, model) combinations are available
      # for the surface you need, and which language codes each accepts. `auto` in a
      # `languages` array indicates the provider performs language detection.
      #
      # The list also includes the
      # [community STT engines](/docs/voice/stt/community-engines) your organization can
      # use: your own engines, including drafts, and every engine another organization
      # has published. They are marked `community: true`, with one entry per model:
      # `provider` is the engine's name and `model` is `<engine>/<model>`. Community
      # engines are offered on `streaming`, `in_call` and `ai_assistant`, not
      # `file_based`.
      sig do
        params(
          provider:
            T.any(
              Telnyx::SpeechToTextListProvidersParams::Provider::OrSymbol,
              String
            ),
          service_type: Telnyx::SttServiceType::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::SpeechToTextListProvidersResponse)
      end
      def list_providers(
        # Filter to entries for a specific STT provider: a built-in provider, or the name
        # of a community STT engine your organization can use. The built-in values mirror
        # the providers advertised across the speech-to-text spec (including `google` and
        # `telnyx`, which are accepted as WebSocket transcription engines). A provider
        # that has no models currently registered for any service type, or a name that
        # matches no engine you can use, returns an empty `data` array rather than an
        # error.
        provider: nil,
        # Filter to entries that support the given service type. For backward
        # compatibility with the values that briefly shipped before the product-aligned
        # rename, the legacy aliases `file_transcription`, `in_call_transcription`, and
        # `ai_assistant_transcription` are silently accepted and normalized to
        # `file_based`, `in_call`, and `ai_assistant` respectively. The response always
        # emits the canonical (post-rename) values.
        service_type: nil,
        request_options: {}
      )
      end

      # Open a WebSocket connection to stream audio and receive transcriptions in
      # real-time. Authentication is provided via the standard
      # `Authorization: Bearer <API_KEY>` header.
      #
      # Supported engines: `Azure`, `Deepgram`, `Google`, `Telnyx`, `xAI`,
      # `Speechmatics`, `Soniox`, `Parakeet`, `Humain`, `Reson8`, `Cohere`, `FishAudio`.
      #
      # **Connection flow:**
      #
      # 1. Open WebSocket with query parameters specifying engine, input format, and
      #    language.
      # 2. Send binary audio frames (mp3, wav, linear16, linear32, mulaw, or alaw
      #    format, per `input_format`).
      # 3. Receive JSON transcript frames with `transcript`, `is_final`, and
      #    `confidence` fields.
      # 4. Close connection when done.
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
        ).void
      end
      def retrieve_transcription(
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

      # @api private
      sig { params(client: Telnyx::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
