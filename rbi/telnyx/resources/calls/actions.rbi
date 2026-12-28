# typed: strong

module Telnyx
  module Resources
    class Calls
      # Call Control command operations
      class Actions
        # Add messages to the conversation started by an AI assistant on the call.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            messages:
              T::Array[
                T.any(
                  Telnyx::Calls::UserMessage::OrHash,
                  Telnyx::Calls::AssistantMessage::OrHash,
                  Telnyx::Calls::ToolMessage::OrHash,
                  Telnyx::Calls::SystemMessage::OrHash,
                  Telnyx::Calls::DeveloperMessage::OrHash
                )
              ],
            trigger_response: T::Boolean,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionAddAIAssistantMessagesResponse)
        end
        def add_ai_assistant_messages(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The messages to add to the conversation.
          messages: nil,
          # When `true`, the injected messages immediately trigger an assistant
          # response/turn instead of waiting for the next natural turn or idle timeout. This
          # may interrupt a user who is still speaking. How the turn starts depends on the
          # last message in `messages`: if it is a `user` message, the assistant responds to
          # that message as if the caller had said it, whether or not `trigger_response` is
          # set. Any other last role (`system`, `developer`, `assistant`, `tool`) starts a
          # turn with no new user input, as after a long silence. When `trigger_response` is
          # not set, a payload that does not end in a `user` message is context only and
          # does not start a turn. GPT Live models (`openai/gpt-live-*`) do not support a
          # forced mid-session turn: injected `system`, `developer`, and `assistant` content
          # is appended to the Live session's instructions and the model brings it into its
          # next turn on its own; an injected `tool` record is not forwarded to the Live
          # session, so it stays context only and never reaches the Live model. Any of
          # `user`, `system`, `developer`, or `assistant` is the supported way to get
          # content into the Live session.
          trigger_response: nil,
          request_options: {}
        )
        end

        # Answer an incoming call. You must issue this command before executing subsequent
        # commands on an incoming call.
        #
        # To answer with an AI assistant, include `assistant.id` and any per-call
        # overrides in the `assistant` object. Telnyx attempts to warm up the assistant
        # before answering the call, then starts the assistant automatically when the call
        # is answered. Do not also send `ai_assistant_start` for this flow. The HTTP
        # success response can arrive before the call is answered; use the `call.answered`
        # webhook to track the answer. If warm-up fails, Telnyx falls back to starting the
        # assistant after answering.
        #
        # When `assistant.id` is supplied, obtain the conversation ID from
        # `data.payload.conversation_id` in the
        # [call.conversation.created](/api-reference/callbacks/call-conversation-created)
        # webhook and correlate it using `data.payload.call_control_id`. The `answer` HTTP
        # response does not include `conversation_id`. The created event is emitted during
        # assistant startup and does not indicate that the assistant is ready to speak.
        #
        # Set the assistant voice with `assistant.voice_settings.voice` and speech-to-text
        # settings with `assistant.transcription`. You can reuse one stored assistant with
        # different per-call settings. Warm-up prepares assistant configuration and
        # dependencies; it does not wait for the greeting audio to be ready or guarantee
        # zero silence after answer. A plain `answer` followed by `ai_assistant_start`
        # performs assistant startup after the call has already been answered.
        #
        # **Expected Webhooks:**
        #
        # - `call.answered`
        # - `call.conversation.created` when the requested assistant conversation is
        #   created
        # - `call.hold` and `call.unhold` if the call is held/unheld
        # - `call.deepfake_detection.result` if `deepfake_detection` was enabled
        # - `call.deepfake_detection.error` if `deepfake_detection` was enabled and an
        #   error occurred
        # - `streaming.started`, `streaming.stopped` or `streaming.failed` if `stream_url`
        #   was set
        #
        # When the `record` parameter is set to `record-from-answer`, the response will
        # include a `recording_id` field.
        sig do
          params(
            call_control_id: String,
            assistant: Telnyx::CallAssistantRequest::OrHash,
            billing_group_id: String,
            client_state: String,
            command_id: String,
            conversation_relay_config:
              Telnyx::ConversationRelayEmbeddedConfig::OrHash,
            custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash],
            deepfake_detection:
              Telnyx::Calls::ActionAnswerParams::DeepfakeDetection::OrHash,
            enable_reconnect: T::Boolean,
            preferred_codecs:
              Telnyx::Calls::ActionAnswerParams::PreferredCodecs::OrSymbol,
            record: Telnyx::Calls::ActionAnswerParams::Record::OrSymbol,
            record_channels:
              Telnyx::Calls::ActionAnswerParams::RecordChannels::OrSymbol,
            record_custom_file_name: String,
            record_format:
              Telnyx::Calls::ActionAnswerParams::RecordFormat::OrSymbol,
            record_max_length: Integer,
            record_redaction:
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordRedaction::OrSymbol
              ],
            record_timeout_secs: Integer,
            record_track:
              Telnyx::Calls::ActionAnswerParams::RecordTrack::OrSymbol,
            record_trim:
              Telnyx::Calls::ActionAnswerParams::RecordTrim::OrSymbol,
            send_silence_when_idle: T::Boolean,
            sip_headers: T::Array[Telnyx::SipHeader::OrHash],
            sound_modifications: Telnyx::SoundModifications::OrHash,
            stream_bidirectional_codec:
              Telnyx::StreamBidirectionalCodec::OrSymbol,
            stream_bidirectional_mode:
              Telnyx::StreamBidirectionalMode::OrSymbol,
            stream_bidirectional_target_legs:
              Telnyx::StreamBidirectionalTargetLegs::OrSymbol,
            stream_codec: Telnyx::StreamCodec::OrSymbol,
            stream_track:
              Telnyx::Calls::ActionAnswerParams::StreamTrack::OrSymbol,
            stream_url: String,
            transcription: T::Boolean,
            transcription_config:
              Telnyx::Calls::TranscriptionStartRequest::OrHash,
            webhook_retries_policies:
              T::Hash[
                Symbol,
                Telnyx::Calls::ActionAnswerParams::WebhookRetriesPolicy::OrHash
              ],
            webhook_url: String,
            webhook_url_method:
              Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::OrSymbol,
            webhook_urls: T::Hash[Symbol, T::Array[String]],
            webhook_urls_method:
              Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionAnswerResponse)
        end
        def answer(
          # Unique identifier and token for controlling the call
          call_control_id,
          # AI Assistant configuration and per-call overrides. All fields except `id` are
          # optional. Omitted assistant fields use the stored configuration. Supplied
          # `voice_settings` and `transcription` objects replace their stored objects rather
          # than merging individual settings; include every setting you want to retain.
          # `dynamic_variables` are merged, with request values taking precedence.
          assistant: nil,
          # Use this field to set the Billing Group ID for the call. Must be a valid and
          # existing Billing Group ID.
          billing_group_id: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Starts a Conversation Relay session automatically when the answered/dialed call
          # is answered. This embedded shape is supported on `answer` and `dial`. It uses
          # public field names (`url`, `dtmf_detection`, `greeting`, `voice`, `language`,
          # etc.) and maps them to the underlying Conversation Relay action. `client_state`,
          # `tts_language`, and `transcription_language` inside this object are ignored; use
          # the parent command's `client_state` and `command_id` fields instead.
          conversation_relay_config: nil,
          # Custom headers to be added to the SIP INVITE response.
          custom_headers: nil,
          # Enables deepfake detection on the call. When enabled, audio from the remote
          # party is streamed to a detection service that analyzes whether the voice is
          # AI-generated. Results are delivered via the `call.deepfake_detection.result`
          # webhook.
          deepfake_detection: nil,
          # Whether Telnyx reconnects to `stream_url` when the WebSocket connection drops
          # unexpectedly. A reconnect uses the same `stream_url`, including its query
          # string, and the same authentication token. Telnyx currently makes up to 4
          # connection attempts per disconnect, over several seconds. If the connection
          # can't be restored, Telnyx sends a `streaming.failed` webhook and the call
          # continues. When `false`, a disconnect ends the stream; if streaming had already
          # started, Telnyx sends `streaming.stopped` instead of `streaming.failed`. See
          # [Reconnects](https://developers.telnyx.com/docs/voice/programmable-voice/media-streaming#reconnects).
          enable_reconnect: nil,
          # The list of comma-separated codecs in a preferred order for the forked media to
          # be received.
          preferred_codecs: nil,
          # Start recording automatically after an event. Disabled by default.
          record: nil,
          # Defines which channel should be recorded ('single' or 'dual') when `record` is
          # specified.
          record_channels: nil,
          # The custom recording file name to be used instead of the default `call_leg_id`.
          # Telnyx will still add a Unix timestamp suffix.
          record_custom_file_name: nil,
          # Defines the format of the recording ('wav' or 'mp3') when `record` is specified.
          record_format: nil,
          # Defines the maximum length for the recording in seconds when `record` is
          # specified. The minimum value is 0. The maximum value is 43200. The default value
          # is 0 (infinite).
          record_max_length: nil,
          # Applies to the recording started with `record`. Silences spoken details of the
          # given kinds in the recording: `pci` (card number, expiry date, security code),
          # `pii` (personal details such as names, phone numbers, addresses and other
          # identifying numbers) and `phi` (health details such as medications, doses and
          # conditions). Redaction works on English speech only. Redacted recordings are
          # charged at the Deepgram speech-to-text rate.
          record_redaction: nil,
          # The number of seconds that Telnyx will wait for the recording to be stopped if
          # silence is detected when `record` is specified. The timer only starts when the
          # speech is detected. Please note that call transcription is used to detect
          # silence and the related charge will be applied. The minimum value is 0. The
          # default value is 0 (infinite).
          record_timeout_secs: nil,
          # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
          # If only single track is specified (`inbound`, `outbound`), `channels`
          # configuration is ignored and it will be recorded as mono (single channel).
          record_track: nil,
          # When set to `trim-silence`, silence will be removed from the beginning and end
          # of the recording.
          record_trim: nil,
          # Generate silence RTP packets when no transmission available.
          send_silence_when_idle: nil,
          # SIP headers to be added to the SIP INVITE response. Currently only User-to-User
          # header is supported.
          sip_headers: nil,
          # Use this field to modify sound effects, for example adjust the pitch.
          sound_modifications: nil,
          # Indicates codec for bidirectional streaming RTP payloads. Used only with
          # stream_bidirectional_mode=rtp. Case sensitive.
          stream_bidirectional_codec: nil,
          # Configures method of bidirectional streaming (mp3, rtp).
          stream_bidirectional_mode: nil,
          # Specifies which call legs should receive the bidirectional stream audio.
          stream_bidirectional_target_legs: nil,
          # Specifies the codec to be used for the streamed audio. When set to 'default' or
          # when transcoding is not possible, the codec from the call will be used.
          stream_codec: nil,
          # Specifies which track should be streamed.
          stream_track: nil,
          # The destination WebSocket address where the stream is going to be delivered.
          stream_url: nil,
          # Enable standalone call transcription upon call answer. The default value is
          # false. Configure this feature with `transcription_config`. To configure speech
          # recognition for an AI assistant, use `assistant.transcription` instead.
          transcription: nil,
          transcription_config: nil,
          # A map of event types to retry policies. Each retry policy contains an array of
          # `retries_ms` specifying the delays between retry attempts in milliseconds.
          # Maximum 5 retries, total delay cannot exceed 60 seconds.
          webhook_retries_policies: nil,
          # Use this field to override the URL for which Telnyx will send subsequent
          # webhooks to for this call.
          webhook_url: nil,
          # HTTP request type used for `webhook_url`.
          webhook_url_method: nil,
          # A map of event types to arrays of webhook URLs. When an event of the specified
          # type occurs, the webhook URLs associated with that event type will be called
          # instead of `webhook_url`. Events not mapped here will use the default
          # `webhook_url`.
          webhook_urls: nil,
          # HTTP request method to invoke `webhook_urls`.
          webhook_urls_method: nil,
          request_options: {}
        )
        end

        # Bridge two call control calls.
        #
        # **Expected Webhooks:**
        #
        # - `call.bridged` for Leg A
        # - `call.bridged` for Leg B
        sig do
          params(
            call_control_id_to_bridge: String,
            call_control_id_to_bridge_with: String,
            client_state: String,
            command_id: String,
            hold_after_unbridge: T::Boolean,
            mute_dtmf: Telnyx::Calls::ActionBridgeParams::MuteDtmf::OrSymbol,
            park_after_unbridge:
              Telnyx::Calls::ActionBridgeParams::ParkAfterUnbridge::OrSymbol,
            play_ringtone: T::Boolean,
            prevent_double_bridge: T::Boolean,
            queue: String,
            record: Telnyx::Calls::ActionBridgeParams::Record::OrSymbol,
            record_channels:
              Telnyx::Calls::ActionBridgeParams::RecordChannels::OrSymbol,
            record_custom_file_name: String,
            record_format:
              Telnyx::Calls::ActionBridgeParams::RecordFormat::OrSymbol,
            record_max_length: Integer,
            record_redaction:
              T::Array[
                Telnyx::Calls::ActionBridgeParams::RecordRedaction::OrSymbol
              ],
            record_timeout_secs: Integer,
            record_track:
              Telnyx::Calls::ActionBridgeParams::RecordTrack::OrSymbol,
            record_trim:
              Telnyx::Calls::ActionBridgeParams::RecordTrim::OrSymbol,
            ringtone: Telnyx::Calls::ActionBridgeParams::Ringtone::OrSymbol,
            video_room_context: String,
            video_room_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionBridgeResponse)
        end
        def bridge(
          # Unique identifier and token for controlling the call
          call_control_id_to_bridge,
          # The Call Control ID of the call you want to bridge with, can't be used together
          # with queue parameter or video_room_id parameter.
          call_control_id_to_bridge_with: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Specifies behavior after the bridge ends. If set to `true`, the current leg will
          # be put on hold after unbridge instead of being hung up.
          hold_after_unbridge: nil,
          # When enabled, DTMF tones are not passed to the call participant. The webhooks
          # containing the DTMF information will be sent.
          mute_dtmf: nil,
          # Specifies behavior after the bridge ends (i.e. the opposite leg either hangs up
          # or is transferred). If supplied with the value `self`, the current leg will be
          # parked after unbridge. If not set, the default behavior is to hang up the leg.
          park_after_unbridge: nil,
          # Specifies whether to play a ringtone if the call you want to bridge with has not
          # yet been answered.
          play_ringtone: nil,
          # When set to `true`, it prevents bridging if the target call is already bridged
          # to another call. Disabled by default.
          prevent_double_bridge: nil,
          # The name of the queue you want to bridge with, can't be used together with
          # call_control_id parameter or video_room_id parameter. Bridging with a queue
          # means bridging with the first call in the queue. The call will always be removed
          # from the queue regardless of whether bridging succeeds. Returns an error when
          # the queue is empty.
          queue: nil,
          # Start recording automatically after an event. Disabled by default.
          record: nil,
          # Defines which channel should be recorded ('single' or 'dual') when `record` is
          # specified.
          record_channels: nil,
          # The custom recording file name to be used instead of the default `call_leg_id`.
          # Telnyx will still add a Unix timestamp suffix.
          record_custom_file_name: nil,
          # Defines the format of the recording ('wav' or 'mp3') when `record` is specified.
          record_format: nil,
          # Defines the maximum length for the recording in seconds when `record` is
          # specified. The minimum value is 0. The maximum value is 43200. The default value
          # is 0 (infinite).
          record_max_length: nil,
          # Applies to the recording started with `record`. Silences spoken details of the
          # given kinds in the recording: `pci` (card number, expiry date, security code),
          # `pii` (personal details such as names, phone numbers, addresses and other
          # identifying numbers) and `phi` (health details such as medications, doses and
          # conditions). Redaction works on English speech only. Redacted recordings are
          # charged at the Deepgram speech-to-text rate.
          record_redaction: nil,
          # The number of seconds that Telnyx will wait for the recording to be stopped if
          # silence is detected when `record` is specified. The timer only starts when the
          # speech is detected. Please note that call transcription is used to detect
          # silence and the related charge will be applied. The minimum value is 0. The
          # default value is 0 (infinite).
          record_timeout_secs: nil,
          # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
          # If only single track is specified (`inbound`, `outbound`), `channels`
          # configuration is ignored and it will be recorded as mono (single channel).
          record_track: nil,
          # When set to `trim-silence`, silence will be removed from the beginning and end
          # of the recording.
          record_trim: nil,
          # Specifies which country ringtone to play when `play_ringtone` is set to `true`.
          # If not set, the US ringtone will be played.
          ringtone: nil,
          # The additional parameter that will be passed to the video conference. It is a
          # text field and the user can decide how to use it. For example, you can set the
          # participant name or pass JSON text. It can be used only with video_room_id
          # parameter.
          video_room_context: nil,
          # The ID of the video room you want to bridge with, can't be used together with
          # call_control_id parameter or queue parameter.
          video_room_id: nil,
          request_options: {}
        )
        end

        # Places the call into a queue, where it waits until it is removed or bridged to
        # another leg. Queue behavior is configured through the request body.
        sig do
          params(
            call_control_id: String,
            queue_name: String,
            client_state: String,
            command_id: String,
            keep_after_hangup: T::Boolean,
            max_size: Integer,
            max_wait_time_secs: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionEnqueueResponse)
        end
        def enqueue(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The name of the queue the call should be put in. If a queue with a given name
          # doesn't exist yet it will be created.
          queue_name:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # If set to true, the call will remain in the queue after hangup. In this case
          # bridging to such call will fail with necessary information needed to
          # re-establish the call.
          keep_after_hangup: nil,
          # The maximum number of calls allowed in the queue at a given time. Can't be
          # modified for an existing queue.
          max_size: nil,
          # The number of seconds after which the call will be removed from the queue.
          max_wait_time_secs: nil,
          request_options: {}
        )
        end

        # Gather DTMF signals to build interactive menus.
        #
        # You can pass a list of valid digits. The `Answer` command must be issued before
        # the `gather` command.
        #
        # **Expected Webhooks:**
        #
        # - `call.dtmf.received` (you may receive many of these webhooks)
        # - `call.gather.ended`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            gather_id: String,
            initial_timeout_millis: Integer,
            inter_digit_timeout_millis: Integer,
            maximum_digits: Integer,
            minimum_digits: Integer,
            terminating_digit: String,
            timeout_millis: Integer,
            valid_digits: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionGatherResponse)
        end
        def gather(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # An id that will be sent back in the corresponding `call.gather.ended` webhook.
          # Will be randomly generated if not specified.
          gather_id: nil,
          # The number of milliseconds to wait for the first DTMF.
          initial_timeout_millis: nil,
          # The number of milliseconds to wait for input between digits.
          inter_digit_timeout_millis: nil,
          # The maximum number of digits to fetch. This parameter has a maximum value
          # of 128.
          maximum_digits: nil,
          # The minimum number of digits to fetch. This parameter has a minimum value of 1.
          minimum_digits: nil,
          # The digit used to terminate input if fewer than `maximum_digits` digits have
          # been gathered. Set to an empty string to disable the terminating digit entirely,
          # so that a digit such as `#` can be collected as input per `valid_digits`.
          terminating_digit: nil,
          # The number of milliseconds to wait to complete the request.
          timeout_millis: nil,
          # A list of all digits accepted as valid.
          valid_digits: nil,
          request_options: {}
        )
        end

        # Gather parameters defined in the request payload using a voice assistant.
        #
        # You can pass parameters described as a JSON Schema object and the voice
        # assistant will attempt to gather these informations.
        #
        # **Expected Webhooks:**
        #
        # - [`call.conversation.created`](/api-reference/callbacks/call-conversation-created)
        #   includes `conversation_id` during startup
        # - `call.ai_gather.ended`
        # - `call.conversation.ended`
        # - `call.ai_gather.partial_results` (if `send_partial_results` is set to `true`)
        # - `call.ai_gather.message_history_updated` (if `send_message_history_updates` is
        #   set to `true`)
        sig do
          params(
            call_control_id: String,
            parameters: T::Hash[Symbol, T.anything],
            assistant: Telnyx::AI::Assistant::OrHash,
            client_state: String,
            command_id: String,
            gather_ended_speech: String,
            greeting: String,
            interruption_settings: Telnyx::Calls::InterruptionSettings::OrHash,
            language: Telnyx::Calls::GoogleTranscriptionLanguage::OrSymbol,
            message_history:
              T::Array[
                Telnyx::Calls::ActionGatherUsingAIParams::MessageHistory::OrHash
              ],
            pronunciation_dict_id: String,
            send_message_history_updates: T::Boolean,
            send_partial_results: T::Boolean,
            timeout_millis: Integer,
            transcription: Telnyx::Calls::TranscriptionConfig::OrHash,
            user_response_timeout_ms: Integer,
            voice: String,
            voice_settings:
              T.any(
                Telnyx::Calls::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::AwsVoiceSettings::OrHash,
                Telnyx::AzureVoiceSettings::OrHash,
                Telnyx::ResembleVoiceSettings::OrHash,
                Telnyx::XaiVoiceSettings::OrHash,
                Telnyx::Calls::SonioxVoiceSettings::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionGatherUsingAIResponse)
        end
        def gather_using_ai(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The parameters described as a JSON Schema object that needs to be gathered by
          # the voice assistant. See the
          # [JSON Schema reference](https://json-schema.org/understanding-json-schema) for
          # documentation about the format
          parameters:,
          # Assistant configuration including choice of LLM, custom instructions, and tools.
          assistant: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Text that will be played when the gathering has finished. There is a 3,000
          # character limit.
          gather_ended_speech: nil,
          # Text that will be played when the gathering starts, if none then nothing will be
          # played when the gathering starts. The greeting can be text for any voice or SSML
          # for `AWS.Polly.<voice_id>` voices. There is a 3,000 character limit.
          greeting: nil,
          # Settings for handling user interruptions during assistant speech
          interruption_settings: nil,
          # Language to use for speech recognition
          language: nil,
          # The message history you want the voice assistant to be aware of, this can be
          # useful to keep the context of the conversation, or to pass additional
          # information to the voice assistant.
          message_history: nil,
          # The ID of a pronunciation dictionary to use for this gather.
          pronunciation_dict_id: nil,
          # Default is `false`. If set to `true`, the voice assistant will send updates to
          # the message history via the `call.ai_gather.message_history_updated` callback in
          # real time as the message history is updated.
          send_message_history_updates: nil,
          # Default is `false`. If set to `true`, the voice assistant will send partial
          # results via the `call.ai_gather.partial_results` callback in real time as
          # individual fields are gathered. If set to `false`, the voice assistant will only
          # send the final result via the `call.ai_gather.ended` callback.
          send_partial_results: nil,
          # Override the time to wait for the user response (in milliseconds).
          timeout_millis: nil,
          # The settings associated with speech to text for the voice assistant. This is
          # only relevant if the assistant uses a text-to-text language model. Any assistant
          # using a model with native audio support (e.g. `fixie-ai/ultravox-v0_4`) will
          # ignore this field.
          transcription: nil,
          # The maximum time in milliseconds to wait for user response before timing out.
          user_response_timeout_ms: nil,
          # The voice to be used by the voice assistant. Currently we support ElevenLabs,
          # Telnyx and AWS voices.
          #
          # **Supported Providers:**
          #
          # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
          #   voices, which provide more realistic, human-like speech, append `-Neural` to
          #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
          #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
          #   for compatibility.
          # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
          #   `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
          #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
          #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
          # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
          #   `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
          #   ElevenLabs, you must provide your ElevenLabs API key as an integration secret
          #   under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
          #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
          #   for details. Check
          #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
          # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
          # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
          #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
          #   `Max`, `TTS2`.
          # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
          #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
          #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
          # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
          #   Supported model: `tts-rt-v2`. Browse the catalog via the
          #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
          #   Every voice speaks all supported languages; set `language` to the two-letter
          #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
          #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
          # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
          #   `ara`, `rex`, `sal`, `leo`.
          # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
          #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
          #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
          #   `ModelId` segment.
          voice: nil,
          # The settings associated with the voice selected
          voice_settings: nil,
          request_options: {}
        )
        end

        # Play an audio file on the call until the required DTMF signals are gathered to
        # build interactive menus.
        #
        # You can pass a list of valid digits along with an 'invalid_audio_url', which
        # will be played back at the beginning of each prompt. Playback will be
        # interrupted when a DTMF signal is received. The
        # `Answer command must be issued before the `gather_using_audio` command.
        #
        # **Expected Webhooks:**
        #
        # - `call.playback.started`
        # - `call.playback.ended`
        # - `call.dtmf.received` (you may receive many of these webhooks)
        # - `call.gather.ended`
        sig do
          params(
            call_control_id: String,
            audio_url: String,
            client_state: String,
            command_id: String,
            inter_digit_timeout_millis: Integer,
            invalid_audio_url: String,
            invalid_media_name: String,
            maximum_digits: Integer,
            maximum_tries: Integer,
            media_name: String,
            minimum_digits: Integer,
            terminating_digit: String,
            timeout_millis: Integer,
            valid_digits: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionGatherUsingAudioResponse)
        end
        def gather_using_audio(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The URL of a file to be played back at the beginning of each prompt. The URL can
          # point to either a WAV or MP3 file. media_name and audio_url cannot be used
          # together in one request.
          audio_url: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The number of milliseconds to wait for input between digits.
          inter_digit_timeout_millis: nil,
          # The URL of a file to play when digits don't match the `valid_digits` parameter
          # or the number of digits is not between `min` and `max`. The URL can point to
          # either a WAV or MP3 file. invalid_media_name and invalid_audio_url cannot be
          # used together in one request.
          invalid_audio_url: nil,
          # The media_name of a file to be played back when digits don't match the
          # `valid_digits` parameter or the number of digits is not between `min` and `max`.
          # The media_name must point to a file previously uploaded to
          # api.telnyx.com/v2/media by the same user/organization. The file must either be a
          # WAV or MP3 file.
          invalid_media_name: nil,
          # The maximum number of digits to fetch. This parameter has a maximum value
          # of 128.
          maximum_digits: nil,
          # The maximum number of times the file should be played if there is no input from
          # the user on the call.
          maximum_tries: nil,
          # The media_name of a file to be played back at the beginning of each prompt. The
          # media_name must point to a file previously uploaded to api.telnyx.com/v2/media
          # by the same user/organization. The file must either be a WAV or MP3 file.
          media_name: nil,
          # The minimum number of digits to fetch. This parameter has a minimum value of 1.
          minimum_digits: nil,
          # The digit used to terminate input if fewer than `maximum_digits` digits have
          # been gathered. Set to an empty string to disable the terminating digit entirely,
          # so that a digit such as `#` can be collected as input per `valid_digits`.
          terminating_digit: nil,
          # The number of milliseconds to wait for a DTMF response after file playback ends
          # before a replaying the sound file.
          timeout_millis: nil,
          # A list of all digits accepted as valid.
          valid_digits: nil,
          request_options: {}
        )
        end

        # Convert text to speech and play it on the call until the required DTMF signals
        # are gathered to build interactive menus.
        #
        # You can pass a list of valid digits along with an 'invalid_payload', which will
        # be played back at the beginning of each prompt. Speech will be interrupted when
        # a DTMF signal is received. The `Answer` command must be issued before the
        # `gather_using_speak` command.
        #
        # **Expected Webhooks:**
        #
        # - `call.dtmf.received` (you may receive many of these webhooks)
        # - `call.gather.ended`
        sig do
          params(
            call_control_id: String,
            payload: String,
            voice: String,
            client_state: String,
            command_id: String,
            inter_digit_timeout_millis: Integer,
            invalid_payload: String,
            language:
              Telnyx::Calls::ActionGatherUsingSpeakParams::Language::OrSymbol,
            maximum_digits: Integer,
            maximum_tries: Integer,
            minimum_digits: Integer,
            payload_type:
              Telnyx::Calls::ActionGatherUsingSpeakParams::PayloadType::OrSymbol,
            service_level:
              Telnyx::Calls::ActionGatherUsingSpeakParams::ServiceLevel::OrSymbol,
            terminating_digit: String,
            timeout_millis: Integer,
            valid_digits: String,
            voice_settings:
              T.any(
                Telnyx::Calls::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::AwsVoiceSettings::OrHash,
                Telnyx::MinimaxVoiceSettings::OrHash,
                Telnyx::AzureVoiceSettings::OrHash,
                Telnyx::ResembleVoiceSettings::OrHash,
                Telnyx::InworldVoiceSettings::OrHash,
                Telnyx::XaiVoiceSettings::OrHash,
                Telnyx::Calls::SonioxVoiceSettings::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionGatherUsingSpeakResponse)
        end
        def gather_using_speak(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The text or SSML to be converted into speech. There is a 3,000 character limit.
          payload:,
          # Specifies the voice used in speech synthesis.
          #
          # - Define voices using the format `<Provider>.<Model>.<VoiceId>`. Specifying only
          #   the provider will give default values for voice_id and model_id.
          #
          #   **Supported Providers:**
          #
          # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
          #   voices, which provide more realistic, human-like speech, append `-Neural` to
          #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
          #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
          #   for compatibility.
          # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
          #   `Azure.en-US-BrianMultilingualNeural`,
          #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
          #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery). Use
          #   `voice_settings` to configure custom deployments, regions, or API keys.
          # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
          #   `ElevenLabs.eleven_multilingual_v2.21m00Tcm4TlvDq8ikWAM`). The `ModelId` part
          #   is optional. To use ElevenLabs, you must provide your ElevenLabs API key as an
          #   integration identifier secret in
          #   `"voice_settings": {"api_key_ref": "<secret_identifier>"}`. See
          #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
          #   for details. Check
          #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
          # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>` (e.g., `Telnyx.KokoroTTS.af`).
          #   Use `voice_settings` to configure voice_speed and other synthesis parameters.
          #   `Bayan` provides Arabic (multiple dialects) and English voices (e.g.,
          #   `Telnyx.Bayan.Ahmed`, `Telnyx.Bayan.Amanda`). `Sukhan` provides Urdu voices
          #   (e.g., `Telnyx.Sukhan.urdu-professor`); `voice_speed` is not supported.
          # - **Minimax:** Use `Minimax.<ModelId>.<VoiceId>` (e.g.,
          #   `Minimax.speech-02-hd.Wise_Woman`). Supported models: `speech-02-turbo`,
          #   `speech-02-hd`, `speech-2.6-turbo`, `speech-2.8-turbo`. Use `voice_settings`
          #   to configure speed, volume, pitch, and language_boost.
          # - **Resemble:** Use `Resemble.<ModelId>.<VoiceId>` (e.g.,
          #   `Resemble.Turbo.Aaron_en-US`). Supported models: `Pro`, `Turbo`, `Urdu`.
          #   `<VoiceId>` is a stock voice name or the ID of a Resemble voice clone. Use
          #   `voice_settings` to configure precision, sample_rate, and format.
          # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
          #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
          #   `Max`, `TTS2`. Use `voice_settings` to configure `delivery_mode` (`STABLE`,
          #   `BALANCED`, `CREATIVE`), supported by `TTS2` only.
          # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
          #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
          #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
          # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
          #   Supported model: `tts-rt-v2`. Browse the catalog via the
          #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
          #   Every voice speaks all supported languages; set `language` to the two-letter
          #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
          #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
          # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
          #   `ara`, `rex`, `sal`, `leo`.
          # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
          #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
          #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
          #   `ModelId` segment.
          #
          # For service_level basic, you may define the gender of the speaker (male or
          # female).
          voice:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The number of milliseconds to wait for input between digits.
          inter_digit_timeout_millis: nil,
          # The text or SSML to be converted into speech when digits don't match the
          # `valid_digits` parameter or the number of digits is not between `min` and `max`.
          # There is a 3,000 character limit.
          invalid_payload: nil,
          # The language you want spoken. This parameter is ignored when a `Polly.*` voice
          # is specified.
          language: nil,
          # The maximum number of digits to fetch. This parameter has a maximum value
          # of 128.
          maximum_digits: nil,
          # The maximum number of times that a file should be played back if there is no
          # input from the user on the call.
          maximum_tries: nil,
          # The minimum number of digits to fetch. This parameter has a minimum value of 1.
          minimum_digits: nil,
          # The type of the provided payload. The payload can either be plain text, or
          # Speech Synthesis Markup Language (SSML).
          payload_type: nil,
          # This parameter impacts speech quality, language options and payload types. When
          # using `basic`, only the `en-US` language and payload type `text` are allowed.
          service_level: nil,
          # The digit used to terminate input if fewer than `maximum_digits` digits have
          # been gathered. Set to an empty string to disable the terminating digit entirely,
          # so that a digit such as `#` can be collected as input per `valid_digits`.
          terminating_digit: nil,
          # The number of milliseconds to wait for a DTMF response after speak ends before a
          # replaying the sound file.
          timeout_millis: nil,
          # A list of all digits accepted as valid.
          valid_digits: nil,
          # The settings associated with the voice selected
          voice_settings: nil,
          request_options: {}
        )
        end

        # Hang up the call.
        #
        # **Expected Webhooks:**
        #
        # - `call.hangup`
        # - `call.recording.saved`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash],
            reason: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionHangupResponse)
        end
        def hangup(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Custom headers to be added to the SIP BYE message.
          custom_headers: nil,
          # Text for the SIP `Reason` header (RFC 3326) sent when cancelling an unanswered
          # outbound leg. The SIP CANCEL carries `Reason: SIP;cause=200;text="<reason>"`;
          # phones such as Poly and Yealink use it to suppress the missed-call entry for a
          # call answered elsewhere. Has no effect on an answered leg or an inbound leg. A
          # hangup sent before the leg's `call.initiated` webhook still hangs up the leg,
          # but without the `Reason` header. Must not contain `"`, `\`, control characters,
          # or characters outside the Basic Multilingual Plane (such as emoji); invalid
          # values are rejected with a 422.
          reason: nil,
          request_options: {}
        )
        end

        # Add a participant to an existing AI assistant conversation. Use this command to
        # bring an additional call leg into a running AI conversation.
        sig do
          params(
            call_control_id: String,
            conversation_id: String,
            participant: Telnyx::Calls::AIAssistantJoinParticipant::OrHash,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionJoinAIAssistantResponse)
        end
        def join_ai_assistant(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The ID of the AI assistant conversation to join.
          conversation_id:,
          participant:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Removes the call from the queue it is currently waiting in. The call remains
        # active and can be directed with further call commands.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionLeaveQueueResponse)
        end
        def leave_queue(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Pause recording the call. Recording can be resumed via Resume recording command.
        #
        # **Expected Webhooks:**
        #
        # There are no webhooks associated with this command.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            recording_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionPauseRecordingResponse)
        end
        def pause_recording(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Uniquely identifies the resource.
          recording_id: nil,
          request_options: {}
        )
        end

        # Collect payment details from the caller using DTMF and either charge or tokenize
        # the payment method through a configured Pay connector. Pay pauses active call
        # recordings while sensitive payment details are collected.
        #
        # When `payment_token` is supplied, the DTMF collection steps are skipped and the
        # existing token is sent to the connector.
        #
        # **Expected Webhooks:**
        #
        # - `call.payment.progress`
        # - `call.payment.completed`
        # - `call.speak.failed` (only when a prompt cannot be played)
        #
        # **Test mode card numbers:** `4111111111111111` (Visa), `5555555555554444`
        # (Mastercard), `378282246310005` (American Express), `6011111111111117`
        # (Discover), `3065930009020004` (Diners Club), `3566002020360505` (JCB),
        # `6200000000000005` (UnionPay), and `6771798021000008` (Maestro). Test-mode
        # connectors reject other card numbers before contacting the configured processor.
        # The UnionPay and Maestro numbers are accepted for processor testing, but Pay
        # currently does not emit a card type for them.
        sig do
          params(
            call_control_id: String,
            amount: Float,
            client_state: String,
            command_id: String,
            connector_name: String,
            currency: String,
            description: String,
            inter_digit_timeout_millis: Integer,
            language: String,
            max_attempts: Integer,
            metadata: T::Hash[Symbol, T.anything],
            min_postal_code_length: Integer,
            parameters: T::Hash[Symbol, T.anything],
            payment_method:
              Telnyx::Calls::ActionPayParams::PaymentMethod::OrSymbol,
            payment_token: String,
            postal_code: Telnyx::Calls::ActionPayParams::PostalCode::Variants,
            prompts: Telnyx::Calls::ActionPayParams::Prompts::OrHash,
            service_level: String,
            timeout_millis: Integer,
            transaction_type:
              Telnyx::Calls::ActionPayParams::TransactionType::OrSymbol,
            valid_card_types:
              T::Array[Telnyx::Calls::ActionPayParams::ValidCardType::OrSymbol],
            voice: String,
            voice_settings:
              Telnyx::Calls::ActionPayParams::VoiceSettings::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionPayResponse)
        end
        def pay(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Amount to charge. Required when `transaction_type` is `charge`.
          amount: nil,
          # Base64-encoded state included in subsequent webhooks.
          client_state: nil,
          # Idempotency key for the command. Telnyx ignores a duplicate command with the
          # same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Name of the Pay connector used to process the transaction.
          connector_name: nil,
          # ISO 4217 alphabetic currency code for the transaction, in upper or lower case.
          # Pay accepts every code in ISO 4217 List One, including fund codes, except codes
          # without a minor unit (precious metals, SDR, bond-market units, `XTS`, and
          # `XXX`). Pay does not check whether the payment processor supports the currency;
          # the processor rejects unsupported currencies.
          currency: nil,
          # Optional description forwarded with the payment transaction.
          description: nil,
          # Time in milliseconds to wait between consecutive DTMF digits.
          inter_digit_timeout_millis: nil,
          # Language used for payment prompts.
          language: nil,
          # Maximum number of attempts for each payment collection step.
          max_attempts: nil,
          # Metadata forwarded to the Pay connector.
          metadata: nil,
          # Minimum number of digits the caller must enter when collecting a credit-card
          # billing postal code. Applies only when `postal_code` is `true` or `"true"` and
          # no `payment_token` is supplied. The default is 1. The maximum number of digits
          # collected is the greater of 10 and this value. This does not validate the length
          # of a postal code supplied directly in `postal_code`.
          min_postal_code_length: nil,
          # Additional parameters forwarded to the Pay connector.
          parameters: nil,
          # Payment method to collect.
          payment_method: nil,
          # Existing payment token. When supplied, payment-detail collection is skipped.
          payment_token: nil,
          # Controls billing postal code collection for credit-card payments when no
          # `payment_token` is supplied. Set to `true` or the string `"true"` (the default)
          # to prompt the caller for a postal code. Set to `false` or the string `"false"`
          # to skip the postal code prompt without supplying a postal code to the payment
          # connector. Supply any other non-empty string, such as `"90210"`, to use that
          # postal code without prompting. Empty or whitespace-only strings are rejected.
          # This option does not affect ACH debit payments or payments using an existing
          # token.
          postal_code: nil,
          # Custom text-to-speech prompts keyed by payment collection step.
          prompts: nil,
          # Speech synthesis service level used for payment prompts. Pay defaults to
          # `premium`.
          service_level: nil,
          # Time in milliseconds to wait for DTMF input for each collection step.
          timeout_millis: nil,
          # Transaction to perform. If omitted, Pay infers `tokenize` when `amount` is
          # absent or zero and `charge` when `amount` is positive.
          transaction_type: nil,
          # Restricts accepted card numbers to the listed card types. When the caller enters
          # a card number that does not match one of the listed types, Pay treats the input
          # as invalid and re-prompts for the card number. Cannot be used together with
          # `payment_token`.
          valid_card_types: nil,
          # Voice used for payment prompts. Accepts `male`, `female`, or a provider voice in
          # `<Provider>.<Model>.<VoiceId>` format, for example `AWS.Polly.Joanna`,
          # `Telnyx.KokoroTTS.af`, or `ElevenLabs.eleven_flash_v2_5.<voice_id>`. ElevenLabs
          # voices, including cloned and library voices referenced by their ElevenLabs voice
          # ID, require `voice_settings.api_key_ref`. The voice is used for every prompt in
          # the Pay session, including custom `prompts`. Community TTS voices are not
          # supported for Pay prompts.
          voice: nil,
          # Provider credentials for the prompt `voice`. Pay uses only `api_key_ref` and
          # ignores every other key. Required for ElevenLabs voices.
          voice_settings: nil,
          request_options: {}
        )
        end

        # Initiate a SIP Refer on a Call Control call. You can initiate a SIP Refer at any
        # point in the duration of a call.
        #
        # **Expected Webhooks:**
        #
        # - `call.refer.started`
        # - `call.refer.completed`
        # - `call.refer.failed`
        sig do
          params(
            call_control_id: String,
            sip_address: String,
            client_state: String,
            command_id: String,
            custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash],
            sip_auth_password: String,
            sip_auth_username: String,
            sip_headers: T::Array[Telnyx::SipHeader::OrHash],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionReferResponse)
        end
        def refer(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The SIP URI to which the call will be referred to.
          sip_address:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid execution of duplicate commands. Telnyx will ignore
          # subsequent commands with the same `command_id` as one that has already been
          # executed.
          command_id: nil,
          # Custom headers to be added to the SIP INVITE.
          custom_headers: nil,
          # SIP Authentication password used for SIP challenges.
          sip_auth_password: nil,
          # SIP Authentication username used for SIP challenges.
          sip_auth_username: nil,
          # SIP headers to be added to the request. Currently only User-to-User header is
          # supported.
          sip_headers: nil,
          request_options: {}
        )
        end

        # Reject an incoming call.
        #
        # **Expected Webhooks:**
        #
        # - `call.hangup`
        sig do
          params(
            call_control_id: String,
            cause: Telnyx::Calls::ActionRejectParams::Cause::OrSymbol,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionRejectResponse)
        end
        def reject(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Cause for call rejection. The cause sets the SIP response the caller receives:
          # `USER_BUSY` sends 486 User Busy, `CALL_REJECTED` sends 603 Decline, `NOT_FOUND`
          # sends 404 Not Found, and `TEMPORARILY_UNAVAILABLE` sends 480 Temporarily
          # Unavailable.
          cause:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Resume recording the call.
        #
        # **Expected Webhooks:**
        #
        # There are no webhooks associated with this command.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            recording_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionResumeRecordingResponse)
        end
        def resume_recording(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Uniquely identifies the resource.
          recording_id: nil,
          request_options: {}
        )
        end

        # Sends DTMF tones from this leg. DTMF tones will be heard by the other end of the
        # call.
        #
        # **Expected Webhooks:**
        #
        # There are no webhooks associated with this command.
        sig do
          params(
            call_control_id: String,
            digits: String,
            client_state: String,
            command_id: String,
            duration_millis: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionSendDtmfResponse)
        end
        def send_dtmf(
          # Unique identifier and token for controlling the call
          call_control_id,
          # DTMF digits to send. Valid digits are 0-9, A-D, \*, and #. Pauses can be added
          # using w (0.5s) and W (1s).
          digits:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Specifies for how many milliseconds each digit will be played in the audio
          # stream. Ranges from 100 to 500ms
          duration_millis: nil,
          request_options: {}
        )
        end

        # Sends SIP info from this leg.
        #
        # **Expected Webhooks:**
        #
        # - `call.sip_info.received` (to be received on the target call leg)
        sig do
          params(
            call_control_id: String,
            body: String,
            content_type: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionSendSipInfoResponse)
        end
        def send_sip_info(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Content of the SIP INFO
          body:,
          # Content type of the INFO body. Must be MIME type compliant. There is a 1,400
          # bytes limit
          content_type:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Convert text to speech and play it back on the call. If multiple speak text
        # commands are issued consecutively, the audio files will be placed in a queue
        # awaiting playback.
        #
        # **Expected Webhooks:**
        #
        # - `call.speak.started`
        # - `call.speak.ended`
        sig do
          params(
            call_control_id: String,
            payload: String,
            voice: String,
            client_state: String,
            command_id: String,
            language: Telnyx::Calls::ActionSpeakParams::Language::OrSymbol,
            loop_: Telnyx::Calls::Loopcount::Variants,
            payload_type:
              Telnyx::Calls::ActionSpeakParams::PayloadType::OrSymbol,
            service_level:
              Telnyx::Calls::ActionSpeakParams::ServiceLevel::OrSymbol,
            stop: String,
            target_legs: Telnyx::Calls::ActionSpeakParams::TargetLegs::OrSymbol,
            voice_settings:
              T.any(
                Telnyx::Calls::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::AwsVoiceSettings::OrHash,
                Telnyx::MinimaxVoiceSettings::OrHash,
                Telnyx::AzureVoiceSettings::OrHash,
                Telnyx::ResembleVoiceSettings::OrHash,
                Telnyx::InworldVoiceSettings::OrHash,
                Telnyx::XaiVoiceSettings::OrHash,
                Telnyx::Calls::SonioxVoiceSettings::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionSpeakResponse)
        end
        def speak(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The text or SSML to be converted into speech. There is a 3,000 character limit.
          payload:,
          # Specifies the voice used in speech synthesis.
          #
          # - Define voices using the format `<Provider>.<Model>.<VoiceId>`. Specifying only
          #   the provider will give default values for voice_id and model_id.
          #
          #   **Supported Providers:**
          #
          # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
          #   voices, which provide more realistic, human-like speech, append `-Neural` to
          #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
          #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
          #   for compatibility.
          # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
          #   `Azure.en-US-BrianMultilingualNeural`,
          #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
          #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery). Use
          #   `voice_settings` to configure custom deployments, regions, or API keys.
          # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
          #   `ElevenLabs.eleven_multilingual_v2.21m00Tcm4TlvDq8ikWAM`). The `ModelId` part
          #   is optional. To use ElevenLabs, you must provide your ElevenLabs API key as an
          #   integration identifier secret in
          #   `"voice_settings": {"api_key_ref": "<secret_identifier>"}`. See
          #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
          #   for details. Check
          #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
          # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>` (e.g., `Telnyx.KokoroTTS.af`).
          #   Use `voice_settings` to configure voice_speed and other synthesis parameters.
          #   `Bayan` provides Arabic (multiple dialects) and English voices (e.g.,
          #   `Telnyx.Bayan.Ahmed`, `Telnyx.Bayan.Amanda`). `Sukhan` provides Urdu voices
          #   (e.g., `Telnyx.Sukhan.urdu-professor`); `voice_speed` is not supported.
          # - **Minimax:** Use `Minimax.<ModelId>.<VoiceId>` (e.g.,
          #   `Minimax.speech-02-hd.Wise_Woman`). Supported models: `speech-02-turbo`,
          #   `speech-02-hd`, `speech-2.6-turbo`, `speech-2.8-turbo`. Use `voice_settings`
          #   to configure speed, volume, pitch, and language_boost.
          # - **Resemble:** Use `Resemble.<ModelId>.<VoiceId>` (e.g.,
          #   `Resemble.Turbo.Aaron_en-US`). Supported models: `Pro`, `Turbo`, `Urdu`.
          #   `<VoiceId>` is a stock voice name or the ID of a Resemble voice clone. Use
          #   `voice_settings` to configure precision, sample_rate, and format.
          # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
          #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
          #   `Max`, `TTS2`. Use `voice_settings` to configure `delivery_mode` (`STABLE`,
          #   `BALANCED`, `CREATIVE`), supported by `TTS2` only.
          # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
          #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
          #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
          # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
          #   Supported model: `tts-rt-v2`. Browse the catalog via the
          #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
          #   Every voice speaks all supported languages; set `language` to the two-letter
          #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
          #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
          # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
          #   `ara`, `rex`, `sal`, `leo`.
          # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
          #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
          #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
          #   `ModelId` segment.
          #
          # For service_level basic, you may define the gender of the speaker (male or
          # female).
          voice:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The language you want spoken. This parameter is ignored when a `Polly.*` voice
          # is specified.
          language: nil,
          # The number of times to play the audio file. Use `infinity` to loop indefinitely.
          # Defaults to 1.
          loop_: nil,
          # The type of the provided payload. The payload can either be plain text, or
          # Speech Synthesis Markup Language (SSML).
          payload_type: nil,
          # This parameter impacts speech quality, language options and payload types. When
          # using `basic`, only the `en-US` language and payload type `text` are allowed.
          service_level: nil,
          # When specified, it stops the current audio being played. Specify `current` to
          # stop the current audio being played, and to play the next file in the queue.
          # Specify `all` to stop the current audio file being played and to also clear all
          # audio files from the queue.
          stop: nil,
          # Specifies which legs of the call should receive the spoken audio.
          target_legs: nil,
          # The settings associated with the voice selected
          voice_settings: nil,
          request_options: {}
        )
        end

        # Start an AI assistant on the call.
        #
        # **Expected Webhooks:**
        #
        # - [`call.conversation.created`](/api-reference/callbacks/call-conversation-created)
        #   includes `conversation_id` during startup
        # - `call.conversation.ended`
        # - `call.conversation_insights.generated`
        # - [`call.conversation.messages_added`](/api-reference/callbacks/call-conversation-messages-added)
        #   (if the assistant has `telephony_settings.send_conversation_message_events`
        #   enabled)
        # - `call.ai_gather.message_history_updated` (if `send_message_history_updates` is
        #   set to `true`, or the assistant has
        #   `telephony_settings.send_message_history_updates` enabled)
        sig do
          params(
            call_control_id: String,
            assistant: Telnyx::CallAssistantRequest::OrHash,
            client_state: String,
            command_id: String,
            greeting: String,
            interruption_settings: Telnyx::Calls::InterruptionSettings::OrHash,
            message_history:
              T::Array[
                T.any(
                  Telnyx::Calls::UserMessage::OrHash,
                  Telnyx::Calls::AssistantMessage::OrHash,
                  Telnyx::Calls::ToolMessage::OrHash,
                  Telnyx::Calls::SystemMessage::OrHash,
                  Telnyx::Calls::DeveloperMessage::OrHash
                )
              ],
            participants:
              T::Array[Telnyx::Calls::AIAssistantJoinParticipant::OrHash],
            send_message_history_updates: T::Boolean,
            transcription: Telnyx::Calls::TranscriptionConfig::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartAIAssistantResponse)
        end
        def start_ai_assistant(
          # Unique identifier and token for controlling the call
          call_control_id,
          # AI Assistant configuration and per-call overrides. All fields except `id` are
          # optional. Omitted assistant fields use the stored configuration. Supplied
          # `voice_settings` and `transcription` objects replace their stored objects rather
          # than merging individual settings; include every setting you want to retain.
          # `dynamic_variables` are merged, with request values taking precedence.
          assistant: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Text that will be played when the assistant starts, if none then nothing will be
          # played when the assistant starts. The greeting can be text for any voice or SSML
          # for `AWS.Polly.<voice_id>` voices. There is a 3,000 character limit.
          greeting: nil,
          # Settings for handling user interruptions during assistant speech
          interruption_settings: nil,
          # A list of messages to seed the conversation history before the assistant starts.
          # Follows the same message format as the `ai_assistant_add_messages` command.
          message_history: nil,
          # A list of participants to add to the conversation when it starts.
          participants: nil,
          # When `true`, a `call.ai_gather.message_history_updated` webhook carrying the
          # full message history is sent each time the conversation message history is
          # updated. The assistant's own `telephony_settings.send_message_history_updates`
          # overrides this value when it is set.
          send_message_history_updates: nil,
          # The settings associated with speech to text for the voice assistant. This is
          # only relevant if the assistant uses a text-to-text language model. Any assistant
          # using a model with native audio support (e.g. `fixie-ai/ultravox-v0_4`) will
          # ignore this field.
          transcription: nil,
          request_options: {}
        )
        end

        # Start a Conversation Relay session on an active call. Conversation Relay
        # connects the call audio to your WebSocket so your application can exchange
        # realtime messages with the caller while Telnyx handles speech recognition and
        # text-to-speech. Only one AI Assistant or Conversation Relay session can be
        # active on a call at a time.
        #
        # **Expected Webhooks:**
        #
        # - `call.conversation.ended` - Sent when the Conversation Relay session ends. If
        #   the customer WebSocket disconnects, the webhook payload `reason` is
        #   `customer_disconnect`.
        sig do
          params(
            call_control_id: String,
            assistant:
              Telnyx::Calls::ActionStartConversationRelayParams::Assistant::OrHash,
            client_state: String,
            command_id: String,
            conversation_relay_dtmf_detection: T::Boolean,
            conversation_relay_settings:
              Telnyx::Calls::ActionStartConversationRelayParams::ConversationRelaySettings::OrHash,
            conversation_relay_url: String,
            custom_parameters: T::Hash[Symbol, T.anything],
            dtmf_detection: T::Boolean,
            events: T::Array[String],
            greeting: String,
            interruptible:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
            interruptible_greeting:
              Telnyx::Calls::ConversationRelayInterruptible::OrSymbol,
            interruption_settings:
              Telnyx::ConversationRelayInterruptionSettings::OrHash,
            language: String,
            languages: T::Array[Telnyx::ConversationRelayLanguage::OrHash],
            provider: String,
            structured_provider: T::Hash[Symbol, T.anything],
            transcription: T::Hash[Symbol, T.anything],
            transcription_engine:
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::TranscriptionEngine::OrSymbol,
                String
              ),
            transcription_engine_config:
              Telnyx::Calls::ConversationRelayTranscriptionEngineConfig::OrHash,
            tts_provider: String,
            url: String,
            voice: String,
            voice_settings:
              T.any(
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ElevenLabsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::TelnyxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AwsVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::MinimaxVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::AzureVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::ResembleVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::InworldVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::XAIVoiceSettings::OrHash,
                Telnyx::Calls::ActionStartConversationRelayParams::VoiceSettings::SonioxVoiceSettings::OrHash
              ),
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartConversationRelayResponse)
        end
        def start_conversation_relay(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Custom parameters for the Conversation Relay session. Pass key-value data as
          # `assistant.dynamic_variables` to make it available to the relay session.
          assistant: nil,
          # Use this field to add state to subsequent webhooks. It must be a valid Base-64
          # encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Enable DTMF detection for the relay session.
          conversation_relay_dtmf_detection: nil,
          # Conversation Relay connection settings. This object can provide `url`,
          # `dtmf_detection`, `interruptible`, `interruptible_greeting`, and `languages`.
          # Top-level aliases override nested values when both are present.
          conversation_relay_settings: nil,
          # WebSocket URL for your Conversation Relay server. Must start with `ws://` or
          # `wss://`.
          conversation_relay_url: nil,
          # Custom key-value parameters forwarded to the relay session as
          # `assistant.dynamic_variables`. If `assistant.dynamic_variables` is also present,
          # these values are merged in.
          custom_parameters: nil,
          # Public alias for `conversation_relay_dtmf_detection`. If both are present, this
          # value wins.
          dtmf_detection: nil,
          # An opt-in array of outbound WebSocket message streams to subscribe to.
          # Recognized values are `speaker-events` (sends `agentSpeaking` and
          # `clientSpeaking` messages) and `tokens-played` (sends `tokensPlayed` messages
          # carrying the text just played over text-to-speech). When omitted, none of these
          # messages are sent. Unrecognized values are accepted and ignored. (The TeXML
          # `<ConversationRelay events="...">` attribute accepts the equivalent
          # space-separated string, which is normalized to this array.)
          events: nil,
          # Text played when the relay session starts.
          greeting: nil,
          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          interruptible: nil,
          # Controls when caller input can interrupt assistant speech. `any` allows speech
          # or DTMF interruptions; `none` disables interruptions; `speech` allows speech
          # only; `dtmf` allows DTMF only.
          interruptible_greeting: nil,
          # Settings for handling caller interruptions during Conversation Relay speech.
          interruption_settings: nil,
          # Default language for the relay session. This value is used for both
          # text-to-speech and speech recognition.
          language: nil,
          # Per-language TTS and transcription settings.
          languages: nil,
          # Structured voice provider. Must be supplied together with `structured_provider`.
          provider: nil,
          # Provider-specific structured voice settings. Must be supplied together with
          # `provider`; Telnyx sends the value as the nested provider configuration for
          # Conversation Relay.
          structured_provider: nil,
          # Not supported for Conversation Relay start requests. Use `transcription_engine`
          # and `transcription_engine_config` instead.
          transcription: nil,
          # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
          # `Telnyx` are supported for backward compatibility. For Conversation Relay, use
          # this field with `transcription_engine_config`; the `transcription` object is not
          # supported. Any other name is the unique name of a community-registered STT
          # engine: its key goes in `transcription_engine_config.api_key_ref` and its model,
          # if any, in `transcription_engine_config.transcription_model` — see
          # [Community STT engines](/docs/voice/stt/community-engines).
          transcription_engine: nil,
          # Engine-specific transcription settings for Conversation Relay. This accepts the
          # same provider-specific options used by the Call Transcription Start command,
          # such as `transcription_model`, without requiring the engine discriminator to be
          # repeated inside this object. With Deepgram Flux (`deepgram/flux`),
          # `interim_results`, `eot_threshold` and `eager_eot_threshold` control the interim
          # prompts and the `eagerEndOfTurn` and `turnResumed` frames sent to your WebSocket
          # server.
          transcription_engine_config: nil,
          # Text-to-speech provider. If omitted, Telnyx derives it from `voice` or
          # `provider`.
          tts_provider: nil,
          # Public alias for `conversation_relay_url`. Must start with `ws://` or `wss://`.
          # If both are present, this value wins.
          url: nil,
          # The voice to be used by the voice assistant. Currently we support ElevenLabs,
          # Telnyx and AWS voices.
          #
          # **Supported Providers:**
          #
          # - **AWS:** Use `AWS.Polly.<VoiceId>` (e.g., `AWS.Polly.Joanna`). For neural
          #   voices, which provide more realistic, human-like speech, append `-Neural` to
          #   the `VoiceId` (e.g., `AWS.Polly.Joanna-Neural`). Check the
          #   [available voices](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)
          #   for compatibility.
          # - **Azure:** Use `Azure.<VoiceId>` (e.g., `Azure.en-CA-ClaraNeural`,
          #   `Azure.en-CA-LiamNeural`, `Azure.en-US-BrianMultilingualNeural`,
          #   `Azure.en-US-Ava:DragonHDLatestNeural`). For a complete list of voices, go to
          #   [Azure Voice Gallery](https://speech.microsoft.com/portal/voicegallery).
          # - **ElevenLabs:** Use `ElevenLabs.<ModelId>.<VoiceId>` (e.g.,
          #   `ElevenLabs.BaseModel.John`). The `ModelId` part is optional. To use
          #   ElevenLabs, you must provide your ElevenLabs API key as an integration secret
          #   under `"voice_settings": {"api_key_ref": "<secret_id>"}`. See
          #   [integration secrets documentation](https://developers.telnyx.com/api/secrets-manager/integration-secrets/create-integration-secret)
          #   for details. Check
          #   [available voices](https://elevenlabs.io/docs/api-reference/get-voices).
          # - **Telnyx:** Use `Telnyx.<model_id>.<voice_id>`
          # - **Inworld:** Use `Inworld.<ModelId>.<VoiceId>` (e.g., `Inworld.Mini.Loretta`,
          #   `Inworld.Max.Oliver`, `Inworld.TTS2.Loretta`). Supported models: `Mini`,
          #   `Max`, `TTS2`.
          # - **Fish Audio:** Use `FishAudio.<ModelId>.<VoiceId>` (e.g.,
          #   `FishAudio.s2.1-pro.<reference_id>`). Supported models: `s3-pro`, `s2.1-pro`,
          #   `s2-pro`, `drama-3`. `VoiceId` is a Fish Voice-Library reference ID.
          # - **Soniox:** Use `Soniox.<ModelId>.<VoiceId>` (e.g., `Soniox.tts-rt-v2.Emma`).
          #   Supported model: `tts-rt-v2`. Browse the catalog via the
          #   [Voices API](https://developers.telnyx.com/api-reference/text-to-speech-commands/list-available-voices).
          #   Every voice speaks all supported languages; set `language` to the two-letter
          #   ISO 639-1 code of the text, for example `it`. SSML is not supported. Use
          #   `voice_settings` to configure `speed` (0.7 to 1.3) and `reduce_silence`.
          # - **xAI:** Use `xAI.<VoiceId>` (e.g., `xAI.eve`). Available voices: `eve`,
          #   `ara`, `rex`, `sal`, `leo`.
          # - **Humain:** Use `Humain.<VoiceId>` (e.g., `Humain.sara-ar`). Available voices:
          #   `sara-en`, `abdulaziz-en`, `sara-ar`, `abdulaziz-ar`, `nourah-ar`,
          #   `abdullah-ar`. Native Arabic (Saudi dialect) and English voices only — no
          #   `ModelId` segment.
          voice: nil,
          # The settings associated with the voice selected. `background_audio` sets audio
          # that loops under the relay session for its whole duration.
          voice_settings: nil,
          request_options: {}
        )
        end

        # Call forking allows you to stream the media from a call to a specific target in
        # realtime. This stream can be used to enable realtime audio analysis to support a
        # variety of use cases, including fraud detection, or the creation of AI-generated
        # audio responses. Requests must specify either the `target` attribute or the `rx`
        # and `tx` attributes.
        #
        # **Expected Webhooks:**
        #
        # - `call.fork.started`
        # - `call.fork.stopped`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            rx: String,
            stream_type:
              Telnyx::Calls::ActionStartForkingParams::StreamType::OrSymbol,
            tx: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartForkingResponse)
        end
        def start_forking(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The network target, <udp:ip_address:port>, where the call's incoming RTP media
          # packets should be forwarded.
          rx: nil,
          # Optionally specify a media type to stream. If `decrypted` selected, Telnyx will
          # decrypt incoming SIP media before forking to the target. `rx` and `tx` are
          # required fields if `decrypted` selected.
          stream_type: nil,
          # The network target, <udp:ip_address:port>, where the call's outgoing RTP media
          # packets should be forwarded.
          tx: nil,
          request_options: {}
        )
        end

        # Start noise suppression on an active call to reduce background noise.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            direction:
              Telnyx::Calls::ActionStartNoiseSuppressionParams::Direction::OrSymbol,
            noise_suppression_engine:
              Telnyx::Calls::ActionStartNoiseSuppressionParams::NoiseSuppressionEngine::OrSymbol,
            noise_suppression_engine_config:
              Telnyx::Calls::ActionStartNoiseSuppressionParams::NoiseSuppressionEngineConfig::OrHash,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartNoiseSuppressionResponse)
        end
        def start_noise_suppression(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The direction of the audio stream to be noise suppressed.
          direction: nil,
          # The engine to use for noise suppression. For backward compatibility, engines A,
          # B, C, and D are also supported, but are deprecated: A - Denoiser B -
          # DeepFilterNet C - Krisp D - AiCoustics
          noise_suppression_engine: nil,
          # Configuration parameters for noise suppression engines. Different engines
          # support different parameters.
          noise_suppression_engine_config: nil,
          request_options: {}
        )
        end

        # Play an audio file on the call. If multiple play audio commands are issued
        # consecutively, the audio files will be placed in a queue awaiting playback.
        #
        # _Notes:_
        #
        # - When `overlay` is enabled, `target_legs` is limited to `self`.
        # - A customer cannot Play Audio with `overlay=true` unless there is a Play Audio
        #   with `overlay=false` actively playing.
        #
        # **Expected Webhooks:**
        #
        # - `call.playback.started`
        # - `call.playback.ended`
        sig do
          params(
            call_control_id: String,
            audio_type:
              Telnyx::Calls::ActionStartPlaybackParams::AudioType::OrSymbol,
            audio_url: String,
            cache_audio: T::Boolean,
            client_state: String,
            command_id: String,
            loop_: Telnyx::Calls::Loopcount::Variants,
            media_name: String,
            overlay: T::Boolean,
            playback_content: String,
            stop: String,
            target_legs: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartPlaybackResponse)
        end
        def start_playback(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Specifies the type of audio provided in `audio_url` or `playback_content`.
          audio_type: nil,
          # The URL of a file to be played back on the call. The URL can point to either a
          # WAV or MP3 file. media_name and audio_url cannot be used together in one
          # request.
          audio_url: nil,
          # Caches the audio file. Useful when playing the same audio file multiple times
          # during the call.
          cache_audio: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The number of times the audio file should be played. If supplied, the value must
          # be an integer between 1 and 100, or the special string `infinity` for an endless
          # loop.
          loop_: nil,
          # The media_name of a file to be played back on the call. The media_name must
          # point to a file previously uploaded to api.telnyx.com/v2/media by the same
          # user/organization. The file must either be a WAV or MP3 file.
          media_name: nil,
          # When enabled, audio will be mixed on top of any other audio that is actively
          # being played back. Note that `overlay: true` will only work if there is another
          # audio file already being played on the call.
          overlay: nil,
          # Allows a user to provide base64 encoded mp3 or wav. Note: when using this
          # parameter, `media_url` and `media_name` in the `playback_started` and
          # `playback_ended` webhooks will be empty
          playback_content: nil,
          # When specified, it stops the current audio being played. Specify `current` to
          # stop the current audio being played, and to play the next file in the queue.
          # Specify `all` to stop the current audio file being played and to also clear all
          # audio files from the queue.
          stop: nil,
          # Specifies the leg or legs on which audio will be played. If supplied, the value
          # must be either `self`, `opposite` or `both`.
          target_legs: nil,
          request_options: {}
        )
        end

        # Start recording the call. Recording will stop on call hang-up, or can be
        # initiated via the Stop Recording command.
        #
        # **Expected Webhooks:**
        #
        # - `call.recording.saved`
        # - `call.recording.transcription.saved`
        # - `call.recording.error`
        sig do
          params(
            call_control_id: String,
            channels:
              Telnyx::Calls::ActionStartRecordingParams::Channels::OrSymbol,
            format_:
              Telnyx::Calls::ActionStartRecordingParams::Format::OrSymbol,
            client_state: String,
            command_id: String,
            custom_file_name: String,
            max_length: Integer,
            play_beep: T::Boolean,
            recording_track:
              Telnyx::Calls::ActionStartRecordingParams::RecordingTrack::OrSymbol,
            redaction:
              T::Array[
                Telnyx::Calls::ActionStartRecordingParams::Redaction::OrSymbol
              ],
            timeout_secs: Integer,
            transcription: T::Boolean,
            transcription_engine:
              Telnyx::Calls::ActionStartRecordingParams::TranscriptionEngine::OrSymbol,
            transcription_language:
              Telnyx::Calls::ActionStartRecordingParams::TranscriptionLanguage::OrSymbol,
            transcription_max_speaker_count: Integer,
            transcription_min_speaker_count: Integer,
            transcription_profanity_filter: T::Boolean,
            transcription_speaker_diarization: T::Boolean,
            trim: Telnyx::Calls::ActionStartRecordingParams::Trim::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartRecordingResponse)
        end
        def start_recording(
          # Unique identifier and token for controlling the call
          call_control_id,
          # When `dual`, final audio file will be stereo recorded with the first leg on
          # channel A, and the rest on channel B.
          channels:,
          # The audio file format used when storing the call recording. Can be either `mp3`
          # or `wav`.
          format_:,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # The custom recording file name to be used instead of the default `call_leg_id`.
          # Telnyx will still add a Unix timestamp suffix.
          custom_file_name: nil,
          # Defines the maximum length for the recording in seconds. The minimum value is 0.
          # The maximum value is 43,200. The default value is 0 (infinite)
          max_length: nil,
          # If enabled, a beep sound will be played at the start of a recording.
          play_beep: nil,
          # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
          # If only single track is specified (`inbound`, `outbound`), `channels`
          # configuration is ignored and it will be recorded as mono (single channel).
          recording_track: nil,
          # Silences spoken details of the given kinds in the recording: `pci` (card number,
          # expiry date, security code), `pii` (personal details such as names, phone
          # numbers, addresses and other identifying numbers) and `phi` (health details such
          # as medications, doses and conditions). Redaction works on English speech only.
          # Redacted recordings are charged at the Deepgram speech-to-text rate.
          #
          # Note: when redaction is enabled, transcription is forced on and requires a
          # Deepgram transcription engine with an English transcription language.
          redaction: nil,
          # The number of seconds that Telnyx will wait for the recording to be stopped if
          # silence is detected. The timer only starts when the speech is detected. Please
          # note that call transcription is used to detect silence and the related charge
          # will be applied. The minimum value is 0. The default value is 0 (infinite)
          timeout_secs: nil,
          # Enable post recording transcription. The default value is false.
          transcription: nil,
          # Engine to use for speech recognition. `A` - `Google`, `B` - `Telnyx`,
          # `deepgram/nova-3` - `Deepgram Nova-3`, `nvidia/parakeet-v3` - `NVIDIA Parakeet`.
          # Note: `deepgram/nova-3` supports only `en` and `en-{Region}` languages. When
          # `redaction` is set, leave this out or set a Deepgram engine.
          transcription_engine: nil,
          # Language code for transcription. Note: Not all languages are supported by all
          # transcription engines (google, telnyx, deepgram). See engine-specific
          # documentation for supported values.
          transcription_language: nil,
          # Defines maximum number of speakers in the conversation. Applies to `google` and
          # `nvidia/parakeet-v3` engines only. With `nvidia/parakeet-v3`, it must be from 1
          # to 8.
          transcription_max_speaker_count: nil,
          # Defines minimum number of speakers in the conversation. Applies to `google`
          # engine only.
          transcription_min_speaker_count: nil,
          # Enables profanity_filter. Applies to `google` engine only.
          transcription_profanity_filter: nil,
          # Enables speaker diarization. Applies to `google` and `nvidia/parakeet-v3`
          # engines only.
          transcription_speaker_diarization: nil,
          # When set to `trim-silence`, silence will be removed from the beginning and end
          # of the recording.
          trim: nil,
          request_options: {}
        )
        end

        # Start siprec session to configured in SIPREC connector SRS.
        #
        # **Expected Webhooks:**
        #
        # - `siprec.started`
        # - `siprec.stopped`
        # - `siprec.failed`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            connector_name: String,
            include_metadata_custom_headers:
              Telnyx::Calls::ActionStartSiprecParams::IncludeMetadataCustomHeaders::OrBoolean,
            secure: Telnyx::Calls::ActionStartSiprecParams::Secure::OrBoolean,
            session_timeout_secs: Integer,
            sip_transport:
              Telnyx::Calls::ActionStartSiprecParams::SipTransport::OrSymbol,
            siprec_track:
              Telnyx::Calls::ActionStartSiprecParams::SiprecTrack::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartSiprecResponse)
        end
        def start_siprec(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Name of configured SIPREC connector to be used.
          connector_name: nil,
          # When set, custom parameters will be added as metadata
          # (recording.session.ExtensionParameters). Otherwise, they’ll be added to sip
          # headers.
          include_metadata_custom_headers: nil,
          # Controls whether to encrypt media sent to your SRS using SRTP and TLS. When set
          # you need to configure SRS port in your connector to 5061.
          secure: nil,
          # Sets `Session-Expires` header to the INVITE. A reinvite is sent every half the
          # value set. Usefull for session keep alive. Minimum value is 90, set to 0 to
          # disable.
          session_timeout_secs: nil,
          # Specifies SIP transport protocol.
          sip_transport: nil,
          # Specifies which track should be sent on siprec session.
          siprec_track: nil,
          request_options: {}
        )
        end

        # Start streaming the media from a call to a specific WebSocket address or
        # Dialogflow connection in near-realtime. Audio will be delivered as
        # base64-encoded RTP payload (raw audio), wrapped in JSON payloads.
        #
        # Please find more details about media streaming messages specification under the
        # [link](https://developers.telnyx.com/docs/voice/programmable-voice/media-streaming).
        #
        # **Expected Webhooks:**
        #
        # - `streaming.started`
        # - `streaming.stopped`
        # - `streaming.failed`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            custom_parameters:
              T::Array[
                Telnyx::Calls::ActionStartStreamingParams::CustomParameter::OrHash
              ],
            dialogflow_config: Telnyx::DialogflowConfig::OrHash,
            enable_dialogflow: T::Boolean,
            enable_reconnect: T::Boolean,
            stream_auth_token: String,
            stream_bidirectional_codec:
              Telnyx::StreamBidirectionalCodec::OrSymbol,
            stream_bidirectional_mode:
              Telnyx::StreamBidirectionalMode::OrSymbol,
            stream_bidirectional_sampling_rate:
              Telnyx::StreamBidirectionalSamplingRate::OrInteger,
            stream_bidirectional_target_legs:
              Telnyx::StreamBidirectionalTargetLegs::OrSymbol,
            stream_codec: Telnyx::StreamCodec::OrSymbol,
            stream_track:
              Telnyx::Calls::ActionStartStreamingParams::StreamTrack::OrSymbol,
            stream_url: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartStreamingResponse)
        end
        def start_streaming(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Custom parameters to be sent as part of the WebSocket connection.
          custom_parameters: nil,
          dialogflow_config: nil,
          # Enables Dialogflow for the current call. The default value is false.
          enable_dialogflow: nil,
          # Whether Telnyx reconnects to `stream_url` when the WebSocket connection drops
          # unexpectedly. A reconnect uses the same `stream_url`, including its query
          # string, and the same authentication token. Telnyx currently makes up to 4
          # connection attempts per disconnect, over several seconds. If the connection
          # can't be restored, Telnyx sends a `streaming.failed` webhook and the call
          # continues. When `false`, a disconnect ends the stream; if streaming had already
          # started, Telnyx sends `streaming.stopped` instead of `streaming.failed`. See
          # [Reconnects](https://developers.telnyx.com/docs/voice/programmable-voice/media-streaming#reconnects).
          enable_reconnect: nil,
          # An authentication token to be sent as part of the WebSocket connection. Maximum
          # length is 4000 characters.
          stream_auth_token: nil,
          # Indicates codec for bidirectional streaming RTP payloads. Used only with
          # stream_bidirectional_mode=rtp. Case sensitive.
          stream_bidirectional_codec: nil,
          # Configures method of bidirectional streaming (mp3, rtp).
          stream_bidirectional_mode: nil,
          # Audio sampling rate.
          stream_bidirectional_sampling_rate: nil,
          # Specifies which call legs should receive the bidirectional stream audio.
          stream_bidirectional_target_legs: nil,
          # Specifies the codec to be used for the streamed audio. When set to 'default' or
          # when transcoding is not possible, the codec from the call will be used.
          stream_codec: nil,
          # Specifies which track should be streamed.
          stream_track: nil,
          # The destination WebSocket address where the stream is going to be delivered.
          stream_url: nil,
          request_options: {}
        )
        end

        # Start real-time transcription. Transcription will stop on call hang-up, or can
        # be initiated via the Transcription stop command.
        #
        # **Expected Webhooks:**
        #
        # - `call.transcription`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            transcription_engine:
              T.any(
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngine::OrSymbol,
                String
              ),
            transcription_engine_config:
              T.any(
                Telnyx::Calls::TranscriptionEngineGoogleConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineTelnyxConfig::OrHash,
                Telnyx::Calls::DeepgramNova2Config::OrHash,
                Telnyx::Calls::DeepgramNova2SpecialtyConfig::OrHash,
                Telnyx::Calls::DeepgramNova3Config::OrHash,
                Telnyx::Calls::DeepgramNova3MedicalConfig::OrHash,
                Telnyx::Calls::DeepgramFluxConfig::OrHash,
                Telnyx::Calls::DeepgramFluxMultiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAzureConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineXaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAssemblyaiConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSpeechmaticsConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineSonioxConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineParakeetConfig::OrHash,
                Telnyx::Calls::TranscriptionStartRequest::TranscriptionEngineConfig::TranscriptionEngineHumainConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineReson8Config::OrHash,
                Telnyx::Calls::TranscriptionEngineFishAudioConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineCohereConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineAConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineBConfig::OrHash,
                Telnyx::Calls::TranscriptionEngineCommunityConfig::OrHash
              ),
            transcription_tracks: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStartTranscriptionResponse)
        end
        def start_transcription(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Engine to use for speech recognition. Legacy values `A` - `Google`, `B` -
          # `Telnyx` are supported for backward compatibility. Any other name is the unique
          # name of a community-registered STT engine, called with the key in
          # `transcription_engine_config.api_key_ref` — see
          # [Community STT engines](/docs/voice/stt/community-engines).
          transcription_engine: nil,
          # Engine-specific settings. For a built-in engine, the object matching
          # `transcription_engine`. For a community engine, its settings: the required
          # `api_key_ref`, and an optional `transcription_model`, `language` and
          # `interim_results`.
          transcription_engine_config: nil,
          # Indicates which leg of the call will be transcribed. Use `inbound` for the leg
          # that requested the transcription, `outbound` for the other leg, and `both` for
          # both legs of the call. Will default to `inbound`.
          transcription_tracks: nil,
          request_options: {}
        )
        end

        # Stops the AI assistant currently engaged on the call. The call remains active
        # and can continue with other call control commands.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopAIAssistantResponse)
        end
        def stop_ai_assistant(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Stop the active Conversation Relay session on a call.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopConversationRelayResponse)
        end
        def stop_conversation_relay(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to subsequent webhooks. It must be a valid Base-64
          # encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Stop forking a call.
        #
        # **Expected Webhooks:**
        #
        # - `call.fork.stopped`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            stream_type:
              Telnyx::Calls::ActionStopForkingParams::StreamType::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopForkingResponse)
        end
        def stop_forking(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Optionally specify a `stream_type`. This should match the `stream_type` that was
          # used in `fork_start` command to properly stop the fork.
          stream_type: nil,
          request_options: {}
        )
        end

        # Stop current gather.
        #
        # **Expected Webhooks:**
        #
        # - `call.gather.ended`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopGatherResponse)
        end
        def stop_gather(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Stop noise suppression previously started on an active call.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopNoiseSuppressionResponse)
        end
        def stop_noise_suppression(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Stop audio being played on the call.
        #
        # **Expected Webhooks:**
        #
        # - `call.playback.ended` or `call.speak.ended`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            overlay: T::Boolean,
            stop: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopPlaybackResponse)
        end
        def stop_playback(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # When enabled, it stops the audio being played in the overlay queue.
          overlay: nil,
          # Use `current` to stop the current audio being played. Use `all` to stop the
          # current audio file being played and clear all audio files from the queue.
          stop: nil,
          request_options: {}
        )
        end

        # Stop recording the call.
        #
        # **Expected Webhooks:**
        #
        # - `call.recording.saved`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            recording_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopRecordingResponse)
        end
        def stop_recording(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Uniquely identifies the resource.
          recording_id: nil,
          request_options: {}
        )
        end

        # Stop SIPREC session.
        #
        # **Expected Webhooks:**
        #
        # - `siprec.stopped`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopSiprecResponse)
        end
        def stop_siprec(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Stop streaming a call to a WebSocket.
        #
        # **Expected Webhooks:**
        #
        # - `streaming.stopped`
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            stream_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopStreamingResponse)
        end
        def stop_streaming(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Identifies the stream. If the `stream_id` is not provided the command stops all
          # streams associated with a given `call_control_id`.
          stream_id: nil,
          request_options: {}
        )
        end

        # Stops real-time transcription on the call. Transcription webhooks cease once the
        # command takes effect; the call itself is unaffected.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionStopTranscriptionResponse)
        end
        def stop_transcription(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          request_options: {}
        )
        end

        # Switch the supervisor role for a bridged call. This allows switching between
        # different supervisor modes during an active call
        sig do
          params(
            call_control_id: String,
            role:
              Telnyx::Calls::ActionSwitchSupervisorRoleParams::Role::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionSwitchSupervisorRoleResponse)
        end
        def switch_supervisor_role(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The supervisor role to switch to. 'barge' allows speaking to both parties,
          # 'whisper' allows speaking to caller only, 'monitor' allows listening only.
          role:,
          request_options: {}
        )
        end

        # Transfer a call to a new destination. If the transfer is unsuccessful, a
        # `call.hangup` webhook for the other call (Leg B) will be sent indicating that
        # the transfer could not be completed. The original call will remain active and
        # may be issued additional commands, potentially transfering the call to an
        # alternate destination.
        #
        # **Expected Webhooks:**
        #
        # - `call.initiated`
        # - `call.bridged` to Leg B
        # - `call.answered` or `call.hangup`
        # - `call.machine.detection.ended` if `answering_machine_detection` was requested
        # - `call.machine.greeting.ended` if `answering_machine_detection` was requested
        #   to detect the end of machine greeting
        # - `call.machine.premium.detection.ended` if
        #   `answering_machine_detection=premium` was requested
        # - `call.machine.premium.greeting.ended` if `answering_machine_detection=premium`
        #   was requested and a beep was detected
        # - `call.machine.premium.call_screening.detected` if
        #   `answering_machine_detection=premium_ios_call_screening_detection` was
        #   requested and an Apple Call Screening tone was detected
        sig do
          params(
            call_control_id: String,
            to: String,
            answering_machine_detection:
              Telnyx::Calls::ActionTransferParams::AnsweringMachineDetection::OrSymbol,
            answering_machine_detection_config:
              Telnyx::Calls::ActionTransferParams::AnsweringMachineDetectionConfig::OrHash,
            audio_url: String,
            client_state: String,
            command_id: String,
            custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash],
            diversion: String,
            early_media: T::Boolean,
            from: String,
            from_display_name: String,
            media_encryption:
              Telnyx::Calls::ActionTransferParams::MediaEncryption::OrSymbol,
            media_name: String,
            mute_dtmf: Telnyx::Calls::ActionTransferParams::MuteDtmf::OrSymbol,
            park_after_unbridge:
              Telnyx::Calls::ActionTransferParams::ParkAfterUnbridge::OrSymbol,
            preferred_codecs: String,
            privacy: Telnyx::Calls::ActionTransferParams::Privacy::OrSymbol,
            record: Telnyx::Calls::ActionTransferParams::Record::OrSymbol,
            record_channels:
              Telnyx::Calls::ActionTransferParams::RecordChannels::OrSymbol,
            record_custom_file_name: String,
            record_format:
              Telnyx::Calls::ActionTransferParams::RecordFormat::OrSymbol,
            record_max_length: Integer,
            record_redaction:
              T::Array[
                Telnyx::Calls::ActionTransferParams::RecordRedaction::OrSymbol
              ],
            record_timeout_secs: Integer,
            record_track:
              Telnyx::Calls::ActionTransferParams::RecordTrack::OrSymbol,
            record_trim:
              Telnyx::Calls::ActionTransferParams::RecordTrim::OrSymbol,
            send_digits_on_answer: String,
            sip_auth_password: String,
            sip_auth_username: String,
            sip_headers: T::Array[Telnyx::SipHeader::OrHash],
            sip_region:
              Telnyx::Calls::ActionTransferParams::SipRegion::OrSymbol,
            sip_transport_protocol:
              Telnyx::Calls::ActionTransferParams::SipTransportProtocol::OrSymbol,
            sound_modifications: Telnyx::SoundModifications::OrHash,
            target_leg_client_state: String,
            time_limit_secs: Integer,
            timeout_secs: Integer,
            webhook_retries_policies:
              T::Hash[
                Symbol,
                Telnyx::Calls::ActionTransferParams::WebhookRetriesPolicy::OrHash
              ],
            webhook_url: String,
            webhook_url_method:
              Telnyx::Calls::ActionTransferParams::WebhookURLMethod::OrSymbol,
            webhook_urls: T::Hash[Symbol, T::Array[String]],
            webhook_urls_method:
              Telnyx::Calls::ActionTransferParams::WebhookURLsMethod::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionTransferResponse)
        end
        def transfer(
          # Unique identifier and token for controlling the call
          call_control_id,
          # The DID or SIP URI to dial out to. For SIP URI destinations, append
          # `;secure=true` or `;secure=srtp` to enable SRTP media encryption for that
          # endpoint, or `;secure=dtls` to enable DTLS media encryption for that endpoint.
          # If `media_encryption` is set to `SRTP` or `DTLS`, it takes precedence over any
          # per-endpoint `secure` URI parameter. You may also append a comma followed by
          # DTMF digits (e.g. `+18004247767,200`) to play those digits as DTMF once the
          # transfer destination answers — equivalent to setting `send_digits_on_answer`
          # separately. If both are present, the explicit `send_digits_on_answer` parameter
          # takes precedence.
          to:,
          # Enables Answering Machine Detection. When a call is answered, Telnyx runs
          # real-time detection to determine if it was picked up by a human or a machine and
          # sends an `call.machine.detection.ended` webhook with the analysis result. If
          # 'greeting_end' or 'detect_words' is used and a 'machine' is detected, you will
          # receive another 'call.machine.greeting.ended' webhook when the answering machine
          # greeting ends with a beep or silence. If `detect_beep` is used, you will only
          # receive 'call.machine.greeting.ended' if a beep is detected. If
          # `answering_machine_detection` is set to `premium_ios_call_screening_detection`,
          # Premium AMD runs with iOS Call Screening support: after an initial `machine`
          # result, Telnyx listens for the iOS call-screening prompt to end or for an Apple
          # Call Screening tone, sends `call.machine.premium.greeting.ended` with
          # `result=prompt_ended` or `call.machine.premium.call_screening.detected` with
          # `result=screening` respectively. When the Apple Call Screening tone is detected,
          # Premium AMD is restarted on the screened call and a
          # `call.machine.premium.detection.ended` webhook with the post-screening
          # classification follows.
          answering_machine_detection: nil,
          # Optional configuration parameters to modify 'answering_machine_detection'
          # performance. Only `total_analysis_time_millis` and `greeting_duration_millis`
          # parameters are applicable when `premium` is selected as
          # answering_machine_detection. `prompt_end_timeout_millis` is additionally
          # applicable when `premium_ios_call_screening_detection` is selected.
          answering_machine_detection_config: nil,
          # The URL of a file to be played back when the transfer destination answers before
          # bridging the call. The URL can point to either a WAV or MP3 file. media_name and
          # audio_url cannot be used together in one request.
          audio_url: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Custom headers to be added to the SIP INVITE.
          custom_headers: nil,
          # The `to` number of an active inbound call, in +E164 format. Telnyx checks
          # whether there is currently an active inbound call where `to` matches this
          # `diversion` value and `from` matches the `from` number supplied for this
          # request. If such a call exists, the `from` number is treated as verified (since
          # it is already on an active inbound call to you) and can be used as the caller id
          # for this outbound call.
          diversion: nil,
          # If set to false, early media will not be passed to the originating leg.
          early_media: nil,
          # The `from` number to be used as the caller id presented to the destination (`to`
          # number). The number should be in +E164 format. This attribute will default to
          # the `to` number of the original call if omitted.
          from: nil,
          # The `from_display_name` string to be used as the caller id name (SIP From
          # Display Name) presented to the destination (`to` number). The string should have
          # a maximum of 128 characters, containing only letters, numbers, spaces, and
          # -\_~!.+ special characters. If ommited, the display name will be the same as the
          # number in the `from` field.
          from_display_name: nil,
          # Defines whether media should be encrypted on the new call leg. For SIP URI
          # destinations, media encryption can also be requested per endpoint with the
          # `secure` URI parameter: `;secure=true` or `;secure=srtp` enables SRTP, and
          # `;secure=dtls` enables DTLS. This parameter, when set to `SRTP` or `DTLS`, takes
          # precedence over the per-endpoint `secure` value.
          media_encryption: nil,
          # The media_name of a file to be played back when the transfer destination answers
          # before bridging the call. The media_name must point to a file previously
          # uploaded to api.telnyx.com/v2/media by the same user/organization. The file must
          # either be a WAV or MP3 file.
          media_name: nil,
          # When enabled, DTMF tones are not passed to the call participant. The webhooks
          # containing the DTMF information will be sent.
          mute_dtmf: nil,
          # Specifies behavior after the bridge ends (i.e. the opposite leg either hangs up
          # or is transferred). If supplied with the value `self`, the current leg will be
          # parked after unbridge. If not set, the default behavior is to hang up the leg.
          park_after_unbridge: nil,
          # The list of comma-separated codecs in order of preference to be used during the
          # call. The codecs supported are `G722`, `PCMU`, `PCMA`, `G729`, `OPUS`, `VP8`,
          # `H264`, `AMR-WB`.
          preferred_codecs: nil,
          # Indicates the privacy level to be used for the call. When set to `id`, caller ID
          # information (name and number) will be hidden from the called party. When set to
          # `none` or omitted, caller ID will be shown normally.
          privacy: nil,
          # Start recording automatically after an event. Disabled by default.
          record: nil,
          # Defines which channel should be recorded ('single' or 'dual') when `record` is
          # specified.
          record_channels: nil,
          # The custom recording file name to be used instead of the default `call_leg_id`.
          # Telnyx will still add a Unix timestamp suffix.
          record_custom_file_name: nil,
          # Defines the format of the recording ('wav' or 'mp3') when `record` is specified.
          record_format: nil,
          # Defines the maximum length for the recording in seconds when `record` is
          # specified. The minimum value is 0. The maximum value is 43200. The default value
          # is 0 (infinite).
          record_max_length: nil,
          # Applies to the recording started with `record`. Silences spoken details of the
          # given kinds in the recording: `pci` (card number, expiry date, security code),
          # `pii` (personal details such as names, phone numbers, addresses and other
          # identifying numbers) and `phi` (health details such as medications, doses and
          # conditions). Redaction works on English speech only. Redacted recordings are
          # charged at the Deepgram speech-to-text rate.
          record_redaction: nil,
          # The number of seconds that Telnyx will wait for the recording to be stopped if
          # silence is detected when `record` is specified. The timer only starts when the
          # speech is detected. Please note that call transcription is used to detect
          # silence and the related charge will be applied. The minimum value is 0. The
          # default value is 0 (infinite).
          record_timeout_secs: nil,
          # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
          # If only single track is specified (`inbound`, `outbound`), `channels`
          # configuration is ignored and it will be recorded as mono (single channel).
          record_track: nil,
          # When set to `trim-silence`, silence will be removed from the beginning and end
          # of the recording.
          record_trim: nil,
          # DTMF digits to send automatically after the transfer destination answers. Useful
          # for reaching an extension behind an IVR (e.g. `"200"` to dial extension 200 once
          # the called party picks up). Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
          # `W` (1s pause), `*`, `#`. Maximum 64 characters. When omitted, no automatic DTMF
          # is sent. May also be supplied inline by appending `,<digits>` to `to` (e.g.
          # `to=+18004247767,200`); if both forms are present, this explicit field takes
          # precedence.
          send_digits_on_answer: nil,
          # SIP Authentication password used for SIP challenges.
          sip_auth_password: nil,
          # SIP Authentication username used for SIP challenges.
          sip_auth_username: nil,
          # SIP headers to be added to the SIP INVITE. Currently only User-to-User header is
          # supported.
          sip_headers: nil,
          # Defines the SIP region to be used for the call.
          sip_region: nil,
          # Defines SIP transport protocol to be used on the call.
          sip_transport_protocol: nil,
          # Use this field to modify sound effects, for example adjust the pitch.
          sound_modifications: nil,
          # Use this field to add state to every subsequent webhook for the new leg. It must
          # be a valid Base-64 encoded string.
          target_leg_client_state: nil,
          # Sets the maximum duration of a Call Control Leg in seconds. If the time limit is
          # reached, the call will hangup and a `call.hangup` webhook with a `hangup_cause`
          # of `time_limit` will be sent. For example, by setting a time limit of 120
          # seconds, a Call Leg will be automatically terminated two minutes after being
          # answered. The default time limit is 14,400 seconds (4 hours). The maximum
          # allowed call length is 43,200 seconds (12 hours).
          time_limit_secs: nil,
          # The number of seconds that Telnyx will wait for the call to be answered by the
          # destination to which it is being transferred. If the timeout is reached before
          # an answer is received, the call will hangup and a `call.hangup` webhook with a
          # `hangup_cause` of `timeout` will be sent. Minimum value is 5 seconds. Maximum
          # value is 600 seconds.
          timeout_secs: nil,
          # A map of event types to retry policies. Each retry policy contains an array of
          # `retries_ms` specifying the delays between retry attempts in milliseconds.
          # Maximum 5 retries, total delay cannot exceed 60 seconds.
          webhook_retries_policies: nil,
          # Use this field to override the URL for which Telnyx will send subsequent
          # webhooks to for this call.
          webhook_url: nil,
          # HTTP request type used for `webhook_url`.
          webhook_url_method: nil,
          # A map of event types to arrays of webhook URLs. When an event of the specified
          # type occurs, the webhook URLs associated with that event type will be called
          # instead of `webhook_url`. Events not mapped here will use the default
          # `webhook_url`.
          webhook_urls: nil,
          # HTTP request method to invoke `webhook_urls`.
          webhook_urls_method: nil,
          request_options: {}
        )
        end

        # Updates the client state associated with the call. Client state is an opaque
        # value echoed back in subsequent webhooks for the call, letting you correlate
        # events with your application's state.
        sig do
          params(
            call_control_id: String,
            client_state: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Calls::ActionUpdateClientStateResponse)
        end
        def update_client_state(
          # Unique identifier and token for controlling the call
          call_control_id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state:,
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
end
