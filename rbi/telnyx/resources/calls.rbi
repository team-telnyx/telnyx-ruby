# typed: strong

module Telnyx
  module Resources
    class Calls
      # Call Control command operations
      sig { returns(Telnyx::Resources::Calls::Actions) }
      attr_reader :actions

      # Dial a number or SIP URI from a given connection. A successful response will
      # include a `call_leg_id` which can be used to correlate the command with
      # subsequent webhooks.
      #
      # Emergency calls are not supported.
      #
      # To place the call with an AI assistant from the start, include `assistant.id`
      # and any per-call overrides in the `assistant` object; Telnyx attempts to warm up
      # the assistant before placing the call and starts it automatically when the
      # called party answers.
      #
      # **Expected Webhooks:**
      #
      # - `call.initiated`
      # - `call.answered` or `call.hangup`
      # - `call.conversation.created` when the requested assistant conversation is
      #   created, or `call.conversation.start_failed` when it could not be started
      #   after the called party answered
      # - `call.hold` and `call.unhold` if the call is held/unheld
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
          connection_id: String,
          from: String,
          to: Telnyx::CallDialParams::To::Variants,
          answering_machine_detection:
            Telnyx::CallDialParams::AnsweringMachineDetection::OrSymbol,
          answering_machine_detection_config:
            Telnyx::CallDialParams::AnsweringMachineDetectionConfig::OrHash,
          assistant: Telnyx::CallAssistantRequest::OrHash,
          audio_url: String,
          billing_group_id: String,
          bridge_intent: T::Boolean,
          bridge_on_answer: T::Boolean,
          client_state: String,
          command_id: String,
          conference_config: Telnyx::CallDialParams::ConferenceConfig::OrHash,
          conversation_relay_config:
            Telnyx::ConversationRelayEmbeddedConfig::OrHash,
          custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash],
          deepfake_detection: Telnyx::CallDialParams::DeepfakeDetection::OrHash,
          dialogflow_config: Telnyx::DialogflowConfig::OrHash,
          diversion: String,
          enable_dialogflow: T::Boolean,
          enable_reconnect: T::Boolean,
          from_display_name: String,
          link_to: String,
          media_encryption: Telnyx::CallDialParams::MediaEncryption::OrSymbol,
          media_name: String,
          park_after_unbridge:
            Telnyx::CallDialParams::ParkAfterUnbridge::OrSymbol,
          preferred_codecs: String,
          prevent_double_bridge: T::Boolean,
          privacy: Telnyx::CallDialParams::Privacy::OrSymbol,
          record: Telnyx::CallDialParams::Record::OrSymbol,
          record_channels: Telnyx::CallDialParams::RecordChannels::OrSymbol,
          record_custom_file_name: String,
          record_format: Telnyx::CallDialParams::RecordFormat::OrSymbol,
          record_max_length: Integer,
          record_redaction:
            T::Array[Telnyx::CallDialParams::RecordRedaction::OrSymbol],
          record_timeout_secs: Integer,
          record_track: Telnyx::CallDialParams::RecordTrack::OrSymbol,
          record_trim: Telnyx::CallDialParams::RecordTrim::OrSymbol,
          retry_on_timeout: T::Boolean,
          route_to_mobile: T::Boolean,
          send_digits_on_answer: String,
          send_silence_when_idle: T::Boolean,
          sip_auth_password: String,
          sip_auth_username: String,
          sip_headers: T::Array[Telnyx::SipHeader::OrHash],
          sip_region: Telnyx::CallDialParams::SipRegion::OrSymbol,
          sip_transport_protocol:
            Telnyx::CallDialParams::SipTransportProtocol::OrSymbol,
          sound_modifications: Telnyx::SoundModifications::OrHash,
          stream_auth_token: String,
          stream_bidirectional_codec:
            Telnyx::StreamBidirectionalCodec::OrSymbol,
          stream_bidirectional_mode: Telnyx::StreamBidirectionalMode::OrSymbol,
          stream_bidirectional_sampling_rate:
            Telnyx::StreamBidirectionalSamplingRate::OrInteger,
          stream_bidirectional_target_legs:
            Telnyx::StreamBidirectionalTargetLegs::OrSymbol,
          stream_codec: Telnyx::StreamCodec::OrSymbol,
          stream_establish_before_call_originate: T::Boolean,
          stream_track: Telnyx::CallDialParams::StreamTrack::OrSymbol,
          stream_url: String,
          supervise_call_control_id: String,
          supervisor_role: Telnyx::CallDialParams::SupervisorRole::OrSymbol,
          time_limit_secs: Integer,
          timeout_secs: Integer,
          transcription: T::Boolean,
          transcription_config:
            Telnyx::Calls::TranscriptionStartRequest::OrHash,
          webhook_retries_policies:
            T::Hash[
              Symbol,
              Telnyx::CallDialParams::WebhookRetriesPolicy::OrHash
            ],
          webhook_url: String,
          webhook_url_method:
            Telnyx::CallDialParams::WebhookURLMethod::OrSymbol,
          webhook_urls: T::Hash[Symbol, T::Array[String]],
          webhook_urls_method:
            Telnyx::CallDialParams::WebhookURLsMethod::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::CallDialResponse)
      end
      def dial(
        # The ID of the Call Control App (formerly ID of the connection) to be used when
        # dialing the destination.
        connection_id:,
        # The `from` number to be used as the caller id presented to the destination (`to`
        # number). The number should be in +E164 format.
        from:,
        # The DID or SIP URI to dial out to. Multiple DID or SIP URIs can be provided
        # using an array of strings. For SIP URI destinations, append `;secure=true` or
        # `;secure=srtp` to enable SRTP media encryption for that endpoint, or
        # `;secure=dtls` to enable DTLS media encryption for that endpoint. If
        # `media_encryption` is set to `SRTP` or `DTLS`, it takes precedence over any
        # per-endpoint `secure` URI parameter. For a single string destination, you may
        # append a comma followed by DTMF digits (e.g. `+18004247767,200`) to play those
        # digits as DTMF once the called party answers — equivalent to setting
        # `send_digits_on_answer` separately. If both are present, the explicit
        # `send_digits_on_answer` parameter takes precedence. This shorthand is not
        # supported when `to` is an array.
        to:,
        # Enables Answering Machine Detection. Telnyx offers Premium and Standard
        # detections. With Premium detection, when a call is answered, Telnyx runs
        # real-time detection and sends a `call.machine.premium.detection.ended` webhook
        # with one of the following results: `human_residence`, `human_business`,
        # `machine`, `silence` or `fax_detected`. If we detect a beep, we also send a
        # `call.machine.premium.greeting.ended` webhook with the result of
        # `beep_detected`. If we detect a beep before
        # `call.machine.premium.detection.ended` we only send
        # `call.machine.premium.greeting.ended`, and if we detect a beep after
        # `call.machine.premium.detection.ended`, we send both webhooks. With Standard
        # detection, when a call is answered, Telnyx runs real-time detection to determine
        # if it was picked up by a human or a machine and sends an
        # `call.machine.detection.ended` webhook with the analysis result. If
        # `greeting_end` or `detect_words` is used and a `machine` is detected, you will
        # receive another `call.machine.greeting.ended` webhook when the answering machine
        # greeting ends with a beep or silence. If `detect_beep` is used, you will only
        # receive `call.machine.greeting.ended` if a beep is detected. If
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
        # AI Assistant configuration and per-call overrides. All fields except `id` are
        # optional. Omitted assistant fields use the stored configuration. Supplied
        # `voice_settings` and `transcription` objects replace their stored objects rather
        # than merging individual settings; include every setting you want to retain.
        # `dynamic_variables` are merged, with request values taking precedence.
        assistant: nil,
        # The URL of a file to be played back to the callee when the call is answered. The
        # URL can point to either a WAV or MP3 file. media_name and audio_url cannot be
        # used together in one request.
        audio_url: nil,
        # Use this field to set the Billing Group ID for the call. Must be a valid and
        # existing Billing Group ID.
        billing_group_id: nil,
        # Indicates the intent to bridge this call with the call specified in link_to.
        # When bridge_intent is true, link_to becomes required and the from number will be
        # overwritten by the from number from the linked call.
        bridge_intent: nil,
        # Whether to automatically bridge answered call to the call specified in link_to.
        # When bridge_on_answer is true, link_to becomes required.
        bridge_on_answer: nil,
        # Use this field to add state to every subsequent webhook. It must be a valid
        # Base-64 encoded string.
        client_state: nil,
        # Use this field to avoid duplicate commands. Telnyx will ignore others Dial
        # commands with the same `command_id`.
        command_id: nil,
        # Optional configuration parameters to dial new participant into a conference.
        conference_config: nil,
        # Starts a Conversation Relay session automatically when the answered/dialed call
        # is answered. This embedded shape is supported on `answer` and `dial`. It uses
        # public field names (`url`, `dtmf_detection`, `greeting`, `voice`, `language`,
        # etc.) and maps them to the underlying Conversation Relay action. `client_state`,
        # `tts_language`, and `transcription_language` inside this object are ignored; use
        # the parent command's `client_state` and `command_id` fields instead.
        conversation_relay_config: nil,
        # Custom headers to be added to the SIP INVITE.
        custom_headers: nil,
        # Enables deepfake detection on the call. When enabled, audio from the remote
        # party is streamed to a detection service that analyzes whether the voice is
        # AI-generated. Results are delivered via the `call.deepfake_detection.result`
        # webhook.
        deepfake_detection: nil,
        dialogflow_config: nil,
        # The `to` number of an active inbound call, in +E164 format. Telnyx checks
        # whether there is currently an active inbound call where `to` matches this
        # `diversion` value and `from` matches the `from` number supplied for this
        # request. If such a call exists, the `from` number is treated as verified (since
        # it is already on an active inbound call to you) and can be used as the caller id
        # for this outbound call.
        diversion: nil,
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
        # The `from_display_name` string to be used as the caller id name (SIP From
        # Display Name) presented to the destination (`to` number). The string should have
        # a maximum of 128 characters, containing only letters, numbers, spaces, and
        # -\_~!.+ special characters. If ommited, the display name will be the same as the
        # number in the `from` field.
        from_display_name: nil,
        # Use another call's control id for sharing the same call session id
        link_to: nil,
        # Defines whether media should be encrypted on the call. For SIP URI destinations,
        # media encryption can also be requested per endpoint with the `secure` URI
        # parameter: `;secure=true` or `;secure=srtp` enables SRTP, and `;secure=dtls`
        # enables DTLS. This parameter, when set to `SRTP` or `DTLS`, takes precedence
        # over the per-endpoint `secure` value.
        media_encryption: nil,
        # The media_name of a file to be played back to the callee when the call is
        # answered. The media_name must point to a file previously uploaded to
        # api.telnyx.com/v2/media by the same user/organization. The file must either be a
        # WAV or MP3 file.
        media_name: nil,
        # If supplied with the value `self`, the current leg will be parked after
        # unbridge. If not set, the default behavior is to hang up the leg. When
        # park_after_unbridge is set, link_to becomes required.
        park_after_unbridge: nil,
        # The list of comma-separated codecs in a preferred order for the forked media to
        # be received.
        preferred_codecs: nil,
        # Prevents bridging and hangs up the call if the target is already bridged.
        # Disabled by default.
        prevent_double_bridge: nil,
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
        # Whether to keep trying the remaining routing paths (e.g. alternate
        # providers/gateways) for the same destination after `timeout_secs` is reached for
        # the current attempt. When set to `false`, reaching `timeout_secs` aborts the
        # entire dial attempt and the `call.hangup` webhook reports a `hangup_cause` of
        # `no_answer` instead of `timeout`.
        retry_on_timeout: nil,
        # When set to true, routes the call directly to the mobile device associated with
        # the destination Telnyx Mobile number, bypassing Inbound Calls Interception
        # configured in the Telnyx Portal under Mobile Numbers → select the number → Voice
        # → Call Interception. Use this when transferring an intercepted call to the
        # mobile device to prevent the call from being intercepted again. Defaults to
        # false.
        route_to_mobile: nil,
        # DTMF digits to send automatically after the called party answers. Useful for
        # reaching an extension behind an IVR (e.g. `"200"` to dial extension 200 once the
        # called party picks up). Allowed characters: `0-9`, `A-D`, `w` (0.5s pause), `W`
        # (1s pause), `*`, `#`. Maximum 64 characters. When omitted, no automatic DTMF is
        # sent. May also be supplied inline by appending `,<digits>` to `to` (e.g.
        # `to=+18004247767,200`); if both forms are present, this explicit field takes
        # precedence.
        send_digits_on_answer: nil,
        # Generate silence RTP packets when no transmission available.
        send_silence_when_idle: nil,
        # SIP Authentication password used for SIP challenges.
        sip_auth_password: nil,
        # SIP Authentication username used for SIP challenges.
        sip_auth_username: nil,
        # SIP headers to be added to the SIP INVITE request. Currently only User-to-User
        # header is supported.
        sip_headers: nil,
        # Defines the SIP region to be used for the call.
        sip_region: nil,
        # Defines SIP transport protocol to be used on the call.
        sip_transport_protocol: nil,
        # Use this field to modify sound effects, for example adjust the pitch.
        sound_modifications: nil,
        # An authentication token to be sent as part of the WebSocket connection when
        # using streaming. Maximum length is 4000 characters.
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
        # Establish websocket connection before dialing the destination. This is useful
        # for cases where the websocket connection takes a long time to establish.
        stream_establish_before_call_originate: nil,
        # Specifies which track should be streamed.
        stream_track: nil,
        # The destination WebSocket address where the stream is going to be delivered.
        stream_url: nil,
        # The call leg which will be supervised by the new call.
        supervise_call_control_id: nil,
        # The role of the supervisor call. 'barge' means that supervisor call hears and is
        # being heard by both ends of the call (caller & callee). 'whisper' means that
        # only supervised_call_control_id hears supervisor but supervisor can hear
        # everything. 'monitor' means that nobody can hear supervisor call, but supervisor
        # can hear everything on the call.
        supervisor_role: nil,
        # Sets the maximum duration of a Call Control Leg in seconds. If the time limit is
        # reached, the call will hangup and a `call.hangup` webhook with a `hangup_cause`
        # of `time_limit` will be sent. For example, by setting a time limit of 120
        # seconds, a Call Leg will be automatically terminated two minutes after being
        # answered. The default time limit is 14,400 seconds (4 hours). The maximum
        # allowed call length is 43,200 seconds (12 hours).
        time_limit_secs: nil,
        # The number of seconds that Telnyx will wait for the call to be answered by the
        # destination to which it is being called. If the timeout is reached before an
        # answer is received, the call will hangup and a `call.hangup` webhook with a
        # `hangup_cause` of `timeout` will be sent. Minimum value is 5 seconds. Maximum
        # value is 600 seconds.
        timeout_secs: nil,
        # Enable transcription upon call answer. The default value is false.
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
        # instead of the default webhook URL. Events not mapped here will use the default
        # webhook URL.
        webhook_urls: nil,
        # HTTP request method to invoke `webhook_urls`.
        webhook_urls_method: nil,
        request_options: {}
      )
      end

      # Returns the status of a call (data is available 10 minutes after call ended).
      sig do
        params(
          call_control_id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::CallRetrieveStatusResponse)
      end
      def retrieve_status(
        # Unique identifier and token for controlling the call
        call_control_id,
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
