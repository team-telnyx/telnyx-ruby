# frozen_string_literal: true

module Telnyx
  module Models
    module Calls
      # @see Telnyx::Resources::Calls::Actions#gather_using_ai
      class ActionGatherUsingAIParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute call_control_id
        #
        #   @return [String]
        required :call_control_id, String

        # @!attribute parameters
        #   The parameters described as a JSON Schema object that needs to be gathered by
        #   the voice assistant. See the
        #   [JSON Schema reference](https://json-schema.org/understanding-json-schema) for
        #   documentation about the format
        #
        #   @return [Hash{Symbol=>Object}]
        required :parameters, Telnyx::Internal::Type::HashOf[Telnyx::Internal::Type::Unknown]

        # @!attribute assistant
        #   Assistant configuration including choice of LLM, custom instructions, and tools.
        #
        #   @return [Telnyx::Models::AI::Assistant, nil]
        optional :assistant, -> { Telnyx::AI::Assistant }

        # @!attribute client_state
        #   Use this field to add state to every subsequent webhook. It must be a valid
        #   Base-64 encoded string.
        #
        #   @return [String, nil]
        optional :client_state, String

        # @!attribute command_id
        #   Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #   the same `command_id` for the same `call_control_id`.
        #
        #   @return [String, nil]
        optional :command_id, String

        # @!attribute gather_ended_speech
        #   Text that will be played when the gathering has finished. There is a 3,000
        #   character limit.
        #
        #   @return [String, nil]
        optional :gather_ended_speech, String

        # @!attribute greeting
        #   Text that will be played when the gathering starts, if none then nothing will be
        #   played when the gathering starts. The greeting can be text for any voice or SSML
        #   for `AWS.Polly.<voice_id>` voices. There is a 3,000 character limit.
        #
        #   @return [String, nil]
        optional :greeting, String

        # @!attribute interruption_settings
        #   Settings for handling user interruptions during assistant speech
        #
        #   @return [Telnyx::Models::Calls::InterruptionSettings, nil]
        optional :interruption_settings, -> { Telnyx::Calls::InterruptionSettings }

        # @!attribute language
        #   Language to use for speech recognition
        #
        #   @return [Symbol, Telnyx::Models::Calls::GoogleTranscriptionLanguage, nil]
        optional :language, enum: -> { Telnyx::Calls::GoogleTranscriptionLanguage }

        # @!attribute message_history
        #   The message history you want the voice assistant to be aware of, this can be
        #   useful to keep the context of the conversation, or to pass additional
        #   information to the voice assistant.
        #
        #   @return [Array<Telnyx::Models::Calls::ActionGatherUsingAIParams::MessageHistory>, nil]
        optional :message_history,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Calls::ActionGatherUsingAIParams::MessageHistory] }

        # @!attribute pronunciation_dict_id
        #   The ID of a pronunciation dictionary to use for this gather.
        #
        #   @return [String, nil]
        optional :pronunciation_dict_id, String

        # @!attribute send_message_history_updates
        #   Default is `false`. If set to `true`, the voice assistant will send updates to
        #   the message history via the `call.ai_gather.message_history_updated` callback in
        #   real time as the message history is updated.
        #
        #   @return [Boolean, nil]
        optional :send_message_history_updates, Telnyx::Internal::Type::Boolean

        # @!attribute send_partial_results
        #   Default is `false`. If set to `true`, the voice assistant will send partial
        #   results via the `call.ai_gather.partial_results` callback in real time as
        #   individual fields are gathered. If set to `false`, the voice assistant will only
        #   send the final result via the `call.ai_gather.ended` callback.
        #
        #   @return [Boolean, nil]
        optional :send_partial_results, Telnyx::Internal::Type::Boolean

        # @!attribute timeout_millis
        #   Override the time to wait for the user response (in milliseconds).
        #
        #   @return [Integer, nil]
        optional :timeout_millis, Integer

        # @!attribute transcription
        #   The settings associated with speech to text for the voice assistant. This is
        #   only relevant if the assistant uses a text-to-text language model. Any assistant
        #   using a model with native audio support (e.g. `fixie-ai/ultravox-v0_4`) will
        #   ignore this field.
        #
        #   @return [Telnyx::Models::Calls::TranscriptionConfig, nil]
        optional :transcription, -> { Telnyx::Calls::TranscriptionConfig }

        # @!attribute user_response_timeout_ms
        #   The maximum time in milliseconds to wait for user response before timing out.
        #
        #   @return [Integer, nil]
        optional :user_response_timeout_ms, Integer

        # @!attribute voice
        #   The voice to be used by the voice assistant. Currently we support ElevenLabs,
        #   Telnyx and AWS voices.
        #
        #   **Supported Providers:**
        #
        #   - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
        #     voices, which provide more realistic, human-like speech, append `-Neural` to
        #     the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
        #     [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
        #     for compatibility.
        #   - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
        #     `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
        #     `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
        #     [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
        #   - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
        #     `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
        #     ElevenLabs, you must provide your ElevenLabs API key as an integration secret
        #     under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
        #     [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
        #     for details. Check
        #     [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
        #   - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
        #   - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
        #     `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
        #     `Max`, `TTS2`.
        #   - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
        #     `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
        #     `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
        #   - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
        #     Supported model: `tts-rt-v2`. Browse the catalog via the
        #     [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
        #     Every voice speaks all supported languages; set `language` to the two-letter
        #     ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
        #     `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
        #   - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
        #     `ara`, `rex`, `sal`, `leo`.
        #   - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
        #     `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
        #     `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
        #     `ModelId` segment.
        #
        #   @return [String, nil]
        optional :voice, String

        # @!attribute voice_settings
        #   The settings associated with the voice selected
        #
        #   @return [Telnyx::Models::Calls::ElevenLabsVoiceSettings, Telnyx::Models::Calls::TelnyxVoiceSettings, Telnyx::Models::Calls::AwsVoiceSettings, Telnyx::Models::AzureVoiceSettings, Telnyx::Models::ResembleVoiceSettings, Telnyx::Models::XaiVoiceSettings, Telnyx::Models::Calls::SonioxVoiceSettings, nil]
        optional :voice_settings, union: -> { Telnyx::Calls::ActionGatherUsingAIParams::VoiceSettings }

        # @!method initialize(call_control_id:, parameters:, assistant: nil, client_state: nil, command_id: nil, gather_ended_speech: nil, greeting: nil, interruption_settings: nil, language: nil, message_history: nil, pronunciation_dict_id: nil, send_message_history_updates: nil, send_partial_results: nil, timeout_millis: nil, transcription: nil, user_response_timeout_ms: nil, voice: nil, voice_settings: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::Calls::ActionGatherUsingAIParams} for more details.
        #
        #   @param call_control_id [String]
        #
        #   @param parameters [Hash{Symbol=>Object}] The parameters described as a JSON Schema object that needs to be gathered by th
        #
        #   @param assistant [Telnyx::Models::AI::Assistant] Assistant configuration including choice of LLM, custom instructions, and tools.
        #
        #   @param client_state [String] Use this field to add state to every subsequent webhook. It must be a valid Base
        #
        #   @param command_id [String] Use this field to avoid duplicate commands. Telnyx will ignore any command with
        #
        #   @param gather_ended_speech [String] Text that will be played when the gathering has finished. There is a 3,000 chara
        #
        #   @param greeting [String] Text that will be played when the gathering starts, if none then nothing will be
        #
        #   @param interruption_settings [Telnyx::Models::Calls::InterruptionSettings] Settings for handling user interruptions during assistant speech
        #
        #   @param language [Symbol, Telnyx::Models::Calls::GoogleTranscriptionLanguage] Language to use for speech recognition
        #
        #   @param message_history [Array<Telnyx::Models::Calls::ActionGatherUsingAIParams::MessageHistory>] The message history you want the voice assistant to be aware of, this can be use
        #
        #   @param pronunciation_dict_id [String] The ID of a pronunciation dictionary to use for this gather.
        #
        #   @param send_message_history_updates [Boolean] Default is `false`. If set to `true`, the voice assistant will send updates to t
        #
        #   @param send_partial_results [Boolean] Default is `false`. If set to `true`, the voice assistant will send partial resu
        #
        #   @param timeout_millis [Integer] Override the time to wait for the user response (in milliseconds).
        #
        #   @param transcription [Telnyx::Models::Calls::TranscriptionConfig] The settings associated with speech to text for the voice assistant. This is onl
        #
        #   @param user_response_timeout_ms [Integer] The maximum time in milliseconds to wait for user response before timing out.
        #
        #   @param voice [String] The voice to be used by the voice assistant. Currently we support ElevenLabs, Te
        #
        #   @param voice_settings [Telnyx::Models::Calls::ElevenLabsVoiceSettings, Telnyx::Models::Calls::TelnyxVoiceSettings, Telnyx::Models::Calls::AwsVoiceSettings, Telnyx::Models::AzureVoiceSettings, Telnyx::Models::ResembleVoiceSettings, Telnyx::Models::XaiVoiceSettings, Telnyx::Models::Calls::SonioxVoiceSettings] The settings associated with the voice selected
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

        class MessageHistory < Telnyx::Internal::Type::BaseModel
          # @!attribute content
          #   The content of the message
          #
          #   @return [String, nil]
          optional :content, String

          # @!attribute role
          #   The role of the message sender
          #
          #   @return [Symbol, Telnyx::Models::Calls::ActionGatherUsingAIParams::MessageHistory::Role, nil]
          optional :role, enum: -> { Telnyx::Calls::ActionGatherUsingAIParams::MessageHistory::Role }

          # @!method initialize(content: nil, role: nil)
          #   @param content [String] The content of the message
          #
          #   @param role [Symbol, Telnyx::Models::Calls::ActionGatherUsingAIParams::MessageHistory::Role] The role of the message sender

          # The role of the message sender
          #
          # @see Telnyx::Models::Calls::ActionGatherUsingAIParams::MessageHistory#role
          module Role
            extend Telnyx::Internal::Type::Enum

            ASSISTANT = :assistant
            USER = :user

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The settings associated with the voice selected
        module VoiceSettings
          extend Telnyx::Internal::Type::Union

          discriminator :type

          variant :elevenlabs, -> { Telnyx::Calls::ElevenLabsVoiceSettings }

          variant :telnyx, -> { Telnyx::Calls::TelnyxVoiceSettings }

          variant :aws, -> { Telnyx::Calls::AwsVoiceSettings }

          variant :azure, -> { Telnyx::AzureVoiceSettings }

          variant :resemble, -> { Telnyx::ResembleVoiceSettings }

          variant :xai, -> { Telnyx::XaiVoiceSettings }

          variant :soniox, -> { Telnyx::Calls::SonioxVoiceSettings }

          # @!method self.variants
          #   @return [Array(Telnyx::Models::Calls::ElevenLabsVoiceSettings, Telnyx::Models::Calls::TelnyxVoiceSettings, Telnyx::Models::Calls::AwsVoiceSettings, Telnyx::Models::AzureVoiceSettings, Telnyx::Models::ResembleVoiceSettings, Telnyx::Models::XaiVoiceSettings, Telnyx::Models::Calls::SonioxVoiceSettings)]
        end
      end
    end
  end
end
