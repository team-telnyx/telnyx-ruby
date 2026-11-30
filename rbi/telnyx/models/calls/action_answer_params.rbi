# typed: strong

module Telnyx
  module Models
    module Calls
      class ActionAnswerParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::Calls::ActionAnswerParams, Telnyx::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :call_control_id

        # AI Assistant configuration and per-call overrides. All fields except `id` are
        # optional. Omitted assistant fields use the stored configuration. Supplied
        # `voice_settings` and `transcription` objects replace their stored objects rather
        # than merging individual settings; include every setting you want to retain.
        # `dynamic_variables` are merged, with request values taking precedence.
        sig { returns(T.nilable(Telnyx::CallAssistantRequest)) }
        attr_reader :assistant

        sig { params(assistant: Telnyx::CallAssistantRequest::OrHash).void }
        attr_writer :assistant

        # Use this field to set the Billing Group ID for the call. Must be a valid and
        # existing Billing Group ID.
        sig { returns(T.nilable(String)) }
        attr_reader :billing_group_id

        sig { params(billing_group_id: String).void }
        attr_writer :billing_group_id

        # Use this field to add state to every subsequent webhook. It must be a valid
        # Base-64 encoded string.
        sig { returns(T.nilable(String)) }
        attr_reader :client_state

        sig { params(client_state: String).void }
        attr_writer :client_state

        # Use this field to avoid duplicate commands. Telnyx will ignore any command with
        # the same `command_id` for the same `call_control_id`.
        sig { returns(T.nilable(String)) }
        attr_reader :command_id

        sig { params(command_id: String).void }
        attr_writer :command_id

        # Starts a Conversation Relay session automatically when the answered/dialed call
        # is answered. This embedded shape is supported on `answer` and `dial`. It uses
        # public field names (`url`, `dtmf_detection`, `greeting`, `voice`, `language`,
        # etc.) and maps them to the underlying Conversation Relay action. `client_state`,
        # `tts_language`, and `transcription_language` inside this object are ignored; use
        # the parent command's `client_state` and `command_id` fields instead.
        sig { returns(T.nilable(Telnyx::ConversationRelayEmbeddedConfig)) }
        attr_reader :conversation_relay_config

        sig do
          params(
            conversation_relay_config:
              Telnyx::ConversationRelayEmbeddedConfig::OrHash
          ).void
        end
        attr_writer :conversation_relay_config

        # Custom headers to be added to the SIP INVITE response.
        sig { returns(T.nilable(T::Array[Telnyx::CustomSipHeader])) }
        attr_reader :custom_headers

        sig do
          params(custom_headers: T::Array[Telnyx::CustomSipHeader::OrHash]).void
        end
        attr_writer :custom_headers

        # Enables deepfake detection on the call. When enabled, audio from the remote
        # party is streamed to a detection service that analyzes whether the voice is
        # AI-generated. Results are delivered via the `call.deepfake_detection.result`
        # webhook.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::DeepfakeDetection)
          )
        end
        attr_reader :deepfake_detection

        sig do
          params(
            deepfake_detection:
              Telnyx::Calls::ActionAnswerParams::DeepfakeDetection::OrHash
          ).void
        end
        attr_writer :deepfake_detection

        # Whether Telnyx reconnects to `stream_url` when the WebSocket connection drops
        # unexpectedly. A reconnect uses the same `stream_url`, including its query
        # string, and the same authentication token. Telnyx currently makes up to 4
        # connection attempts per disconnect, over several seconds. If the connection
        # can't be restored, Telnyx sends a `streaming.failed` webhook and the call
        # continues. When `false`, a disconnect ends the stream; if streaming had already
        # started, Telnyx sends `streaming.stopped` instead of `streaming.failed`. See
        # [Reconnects](https://developers.telnyx.com/docs/voice/programmable-voice/media-streaming#reconnects).
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :enable_reconnect

        sig { params(enable_reconnect: T::Boolean).void }
        attr_writer :enable_reconnect

        # The list of comma-separated codecs in a preferred order for the forked media to
        # be received.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionAnswerParams::PreferredCodecs::OrSymbol
            )
          )
        end
        attr_reader :preferred_codecs

        sig do
          params(
            preferred_codecs:
              Telnyx::Calls::ActionAnswerParams::PreferredCodecs::OrSymbol
          ).void
        end
        attr_writer :preferred_codecs

        # Start recording automatically after an event. Disabled by default.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::Record::OrSymbol)
          )
        end
        attr_reader :record

        sig do
          params(
            record: Telnyx::Calls::ActionAnswerParams::Record::OrSymbol
          ).void
        end
        attr_writer :record

        # Defines which channel should be recorded ('single' or 'dual') when `record` is
        # specified.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionAnswerParams::RecordChannels::OrSymbol
            )
          )
        end
        attr_reader :record_channels

        sig do
          params(
            record_channels:
              Telnyx::Calls::ActionAnswerParams::RecordChannels::OrSymbol
          ).void
        end
        attr_writer :record_channels

        # The custom recording file name to be used instead of the default `call_leg_id`.
        # Telnyx will still add a Unix timestamp suffix.
        sig { returns(T.nilable(String)) }
        attr_reader :record_custom_file_name

        sig { params(record_custom_file_name: String).void }
        attr_writer :record_custom_file_name

        # Defines the format of the recording ('wav' or 'mp3') when `record` is specified.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::RecordFormat::OrSymbol)
          )
        end
        attr_reader :record_format

        sig do
          params(
            record_format:
              Telnyx::Calls::ActionAnswerParams::RecordFormat::OrSymbol
          ).void
        end
        attr_writer :record_format

        # Defines the maximum length for the recording in seconds when `record` is
        # specified. The minimum value is 0. The maximum value is 43200. The default value
        # is 0 (infinite).
        sig { returns(T.nilable(Integer)) }
        attr_reader :record_max_length

        sig { params(record_max_length: Integer).void }
        attr_writer :record_max_length

        # Applies to the recording started with `record`. Silences spoken details of the
        # given kinds in the recording: `pci` (card number, expiry date, security code),
        # `pii` (personal details such as names, phone numbers, addresses and other
        # identifying numbers) and `phi` (health details such as medications, doses and
        # conditions). Redaction works on English speech only. Redacted recordings are
        # charged at the Deepgram speech-to-text rate.
        sig do
          returns(
            T.nilable(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordRedaction::OrSymbol
              ]
            )
          )
        end
        attr_reader :record_redaction

        sig do
          params(
            record_redaction:
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordRedaction::OrSymbol
              ]
          ).void
        end
        attr_writer :record_redaction

        # The number of seconds that Telnyx will wait for the recording to be stopped if
        # silence is detected when `record` is specified. The timer only starts when the
        # speech is detected. Please note that call transcription is used to detect
        # silence and the related charge will be applied. The minimum value is 0. The
        # default value is 0 (infinite).
        sig { returns(T.nilable(Integer)) }
        attr_reader :record_timeout_secs

        sig { params(record_timeout_secs: Integer).void }
        attr_writer :record_timeout_secs

        # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
        # If only single track is specified (`inbound`, `outbound`), `channels`
        # configuration is ignored and it will be recorded as mono (single channel).
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::RecordTrack::OrSymbol)
          )
        end
        attr_reader :record_track

        sig do
          params(
            record_track:
              Telnyx::Calls::ActionAnswerParams::RecordTrack::OrSymbol
          ).void
        end
        attr_writer :record_track

        # When set to `trim-silence`, silence will be removed from the beginning and end
        # of the recording.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::RecordTrim::OrSymbol)
          )
        end
        attr_reader :record_trim

        sig do
          params(
            record_trim: Telnyx::Calls::ActionAnswerParams::RecordTrim::OrSymbol
          ).void
        end
        attr_writer :record_trim

        # Generate silence RTP packets when no transmission available.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :send_silence_when_idle

        sig { params(send_silence_when_idle: T::Boolean).void }
        attr_writer :send_silence_when_idle

        # SIP headers to be added to the SIP INVITE response. Currently only User-to-User
        # header is supported.
        sig { returns(T.nilable(T::Array[Telnyx::SipHeader])) }
        attr_reader :sip_headers

        sig { params(sip_headers: T::Array[Telnyx::SipHeader::OrHash]).void }
        attr_writer :sip_headers

        # Use this field to modify sound effects, for example adjust the pitch.
        sig { returns(T.nilable(Telnyx::SoundModifications)) }
        attr_reader :sound_modifications

        sig do
          params(sound_modifications: Telnyx::SoundModifications::OrHash).void
        end
        attr_writer :sound_modifications

        # Indicates codec for bidirectional streaming RTP payloads. Used only with
        # stream_bidirectional_mode=rtp. Case sensitive.
        sig { returns(T.nilable(Telnyx::StreamBidirectionalCodec::OrSymbol)) }
        attr_reader :stream_bidirectional_codec

        sig do
          params(
            stream_bidirectional_codec:
              Telnyx::StreamBidirectionalCodec::OrSymbol
          ).void
        end
        attr_writer :stream_bidirectional_codec

        # Configures method of bidirectional streaming (mp3, rtp).
        sig { returns(T.nilable(Telnyx::StreamBidirectionalMode::OrSymbol)) }
        attr_reader :stream_bidirectional_mode

        sig do
          params(
            stream_bidirectional_mode: Telnyx::StreamBidirectionalMode::OrSymbol
          ).void
        end
        attr_writer :stream_bidirectional_mode

        # Specifies which call legs should receive the bidirectional stream audio.
        sig do
          returns(T.nilable(Telnyx::StreamBidirectionalTargetLegs::OrSymbol))
        end
        attr_reader :stream_bidirectional_target_legs

        sig do
          params(
            stream_bidirectional_target_legs:
              Telnyx::StreamBidirectionalTargetLegs::OrSymbol
          ).void
        end
        attr_writer :stream_bidirectional_target_legs

        # Specifies the codec to be used for the streamed audio. When set to 'default' or
        # when transcoding is not possible, the codec from the call will be used.
        sig { returns(T.nilable(Telnyx::StreamCodec::OrSymbol)) }
        attr_reader :stream_codec

        sig { params(stream_codec: Telnyx::StreamCodec::OrSymbol).void }
        attr_writer :stream_codec

        # Specifies which track should be streamed.
        sig do
          returns(
            T.nilable(Telnyx::Calls::ActionAnswerParams::StreamTrack::OrSymbol)
          )
        end
        attr_reader :stream_track

        sig do
          params(
            stream_track:
              Telnyx::Calls::ActionAnswerParams::StreamTrack::OrSymbol
          ).void
        end
        attr_writer :stream_track

        # The destination WebSocket address where the stream is going to be delivered.
        sig { returns(T.nilable(String)) }
        attr_reader :stream_url

        sig { params(stream_url: String).void }
        attr_writer :stream_url

        # Enable standalone call transcription upon call answer. The default value is
        # false. Configure this feature with `transcription_config`. To configure speech
        # recognition for an AI assistant, use `assistant.transcription` instead.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :transcription

        sig { params(transcription: T::Boolean).void }
        attr_writer :transcription

        sig { returns(T.nilable(Telnyx::Calls::TranscriptionStartRequest)) }
        attr_reader :transcription_config

        sig do
          params(
            transcription_config:
              Telnyx::Calls::TranscriptionStartRequest::OrHash
          ).void
        end
        attr_writer :transcription_config

        # A map of event types to retry policies. Each retry policy contains an array of
        # `retries_ms` specifying the delays between retry attempts in milliseconds.
        # Maximum 5 retries, total delay cannot exceed 60 seconds.
        sig do
          returns(
            T.nilable(
              T::Hash[
                Symbol,
                Telnyx::Calls::ActionAnswerParams::WebhookRetriesPolicy
              ]
            )
          )
        end
        attr_reader :webhook_retries_policies

        sig do
          params(
            webhook_retries_policies:
              T::Hash[
                Symbol,
                Telnyx::Calls::ActionAnswerParams::WebhookRetriesPolicy::OrHash
              ]
          ).void
        end
        attr_writer :webhook_retries_policies

        # Use this field to override the URL for which Telnyx will send subsequent
        # webhooks to for this call.
        sig { returns(T.nilable(String)) }
        attr_reader :webhook_url

        sig { params(webhook_url: String).void }
        attr_writer :webhook_url

        # HTTP request type used for `webhook_url`.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::OrSymbol
            )
          )
        end
        attr_reader :webhook_url_method

        sig do
          params(
            webhook_url_method:
              Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::OrSymbol
          ).void
        end
        attr_writer :webhook_url_method

        # A map of event types to arrays of webhook URLs. When an event of the specified
        # type occurs, the webhook URLs associated with that event type will be called
        # instead of `webhook_url`. Events not mapped here will use the default
        # `webhook_url`.
        sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
        attr_reader :webhook_urls

        sig { params(webhook_urls: T::Hash[Symbol, T::Array[String]]).void }
        attr_writer :webhook_urls

        # HTTP request method to invoke `webhook_urls`.
        sig do
          returns(
            T.nilable(
              Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::OrSymbol
            )
          )
        end
        attr_reader :webhook_urls_method

        sig do
          params(
            webhook_urls_method:
              Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::OrSymbol
          ).void
        end
        attr_writer :webhook_urls_method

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
          ).returns(T.attached_class)
        end
        def self.new(
          call_control_id:,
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

        sig do
          override.returns(
            {
              call_control_id: String,
              assistant: Telnyx::CallAssistantRequest,
              billing_group_id: String,
              client_state: String,
              command_id: String,
              conversation_relay_config:
                Telnyx::ConversationRelayEmbeddedConfig,
              custom_headers: T::Array[Telnyx::CustomSipHeader],
              deepfake_detection:
                Telnyx::Calls::ActionAnswerParams::DeepfakeDetection,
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
              sip_headers: T::Array[Telnyx::SipHeader],
              sound_modifications: Telnyx::SoundModifications,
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
              transcription_config: Telnyx::Calls::TranscriptionStartRequest,
              webhook_retries_policies:
                T::Hash[
                  Symbol,
                  Telnyx::Calls::ActionAnswerParams::WebhookRetriesPolicy
                ],
              webhook_url: String,
              webhook_url_method:
                Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::OrSymbol,
              webhook_urls: T::Hash[Symbol, T::Array[String]],
              webhook_urls_method:
                Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::OrSymbol,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end

        class DeepfakeDetection < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionAnswerParams::DeepfakeDetection,
                Telnyx::Internal::AnyHash
              )
            end

          # Whether deepfake detection is enabled.
          sig { returns(T::Boolean) }
          attr_accessor :enabled

          # Maximum time in seconds to wait for RTP audio before timing out. If no audio is
          # received within this window, detection stops with an error.
          sig { returns(T.nilable(Integer)) }
          attr_reader :rtp_timeout

          sig { params(rtp_timeout: Integer).void }
          attr_writer :rtp_timeout

          # Maximum time in seconds to wait for a detection result before timing out.
          sig { returns(T.nilable(Integer)) }
          attr_reader :timeout

          sig { params(timeout: Integer).void }
          attr_writer :timeout

          # Enables deepfake detection on the call. When enabled, audio from the remote
          # party is streamed to a detection service that analyzes whether the voice is
          # AI-generated. Results are delivered via the `call.deepfake_detection.result`
          # webhook.
          sig do
            params(
              enabled: T::Boolean,
              rtp_timeout: Integer,
              timeout: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether deepfake detection is enabled.
            enabled:,
            # Maximum time in seconds to wait for RTP audio before timing out. If no audio is
            # received within this window, detection stops with an error.
            rtp_timeout: nil,
            # Maximum time in seconds to wait for a detection result before timing out.
            timeout: nil
          )
          end

          sig do
            override.returns(
              { enabled: T::Boolean, rtp_timeout: Integer, timeout: Integer }
            )
          end
          def to_hash
          end
        end

        # The list of comma-separated codecs in a preferred order for the forked media to
        # be received.
        module PreferredCodecs
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::PreferredCodecs)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          G722_PCMU_PCMA_G729_OPUS_VP8_H264 =
            T.let(
              :"G722,PCMU,PCMA,G729,OPUS,VP8,H264",
              Telnyx::Calls::ActionAnswerParams::PreferredCodecs::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::PreferredCodecs::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Start recording automatically after an event. Disabled by default.
        module Record
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::Record)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RECORD_FROM_ANSWER =
            T.let(
              :"record-from-answer",
              Telnyx::Calls::ActionAnswerParams::Record::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::Calls::ActionAnswerParams::Record::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Defines which channel should be recorded ('single' or 'dual') when `record` is
        # specified.
        module RecordChannels
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::RecordChannels)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SINGLE =
            T.let(
              :single,
              Telnyx::Calls::ActionAnswerParams::RecordChannels::TaggedSymbol
            )
          DUAL =
            T.let(
              :dual,
              Telnyx::Calls::ActionAnswerParams::RecordChannels::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordChannels::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Defines the format of the recording ('wav' or 'mp3') when `record` is specified.
        module RecordFormat
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::RecordFormat)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WAV =
            T.let(
              :wav,
              Telnyx::Calls::ActionAnswerParams::RecordFormat::TaggedSymbol
            )
          MP3 =
            T.let(
              :mp3,
              Telnyx::Calls::ActionAnswerParams::RecordFormat::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordFormat::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module RecordRedaction
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::RecordRedaction)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PCI =
            T.let(
              :pci,
              Telnyx::Calls::ActionAnswerParams::RecordRedaction::TaggedSymbol
            )
          PII =
            T.let(
              :pii,
              Telnyx::Calls::ActionAnswerParams::RecordRedaction::TaggedSymbol
            )
          PHI =
            T.let(
              :phi,
              Telnyx::Calls::ActionAnswerParams::RecordRedaction::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordRedaction::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The audio track to be recorded. Can be either `both`, `inbound` or `outbound`.
        # If only single track is specified (`inbound`, `outbound`), `channels`
        # configuration is ignored and it will be recorded as mono (single channel).
        module RecordTrack
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::RecordTrack)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BOTH =
            T.let(
              :both,
              Telnyx::Calls::ActionAnswerParams::RecordTrack::TaggedSymbol
            )
          INBOUND =
            T.let(
              :inbound,
              Telnyx::Calls::ActionAnswerParams::RecordTrack::TaggedSymbol
            )
          OUTBOUND =
            T.let(
              :outbound,
              Telnyx::Calls::ActionAnswerParams::RecordTrack::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordTrack::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # When set to `trim-silence`, silence will be removed from the beginning and end
        # of the recording.
        module RecordTrim
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::RecordTrim)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TRIM_SILENCE =
            T.let(
              :"trim-silence",
              Telnyx::Calls::ActionAnswerParams::RecordTrim::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::RecordTrim::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Specifies which track should be streamed.
        module StreamTrack
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::StreamTrack)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INBOUND_TRACK =
            T.let(
              :inbound_track,
              Telnyx::Calls::ActionAnswerParams::StreamTrack::TaggedSymbol
            )
          OUTBOUND_TRACK =
            T.let(
              :outbound_track,
              Telnyx::Calls::ActionAnswerParams::StreamTrack::TaggedSymbol
            )
          BOTH_TRACKS =
            T.let(
              :both_tracks,
              Telnyx::Calls::ActionAnswerParams::StreamTrack::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::StreamTrack::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class WebhookRetriesPolicy < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Calls::ActionAnswerParams::WebhookRetriesPolicy,
                Telnyx::Internal::AnyHash
              )
            end

          # Array of delays in milliseconds between retry attempts. Total sum cannot exceed
          # 60000ms.
          sig { returns(T.nilable(T::Array[Integer])) }
          attr_reader :retries_ms

          sig { params(retries_ms: T::Array[Integer]).void }
          attr_writer :retries_ms

          sig do
            params(retries_ms: T::Array[Integer]).returns(T.attached_class)
          end
          def self.new(
            # Array of delays in milliseconds between retry attempts. Total sum cannot exceed
            # 60000ms.
            retries_ms: nil
          )
          end

          sig { override.returns({ retries_ms: T::Array[Integer] }) }
          def to_hash
          end
        end

        # HTTP request type used for `webhook_url`.
        module WebhookURLMethod
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::Calls::ActionAnswerParams::WebhookURLMethod)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          POST =
            T.let(
              :POST,
              Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::TaggedSymbol
            )
          GET =
            T.let(
              :GET,
              Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::WebhookURLMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # HTTP request method to invoke `webhook_urls`.
        module WebhookURLsMethod
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          POST =
            T.let(
              :POST,
              Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::TaggedSymbol
            )
          GET =
            T.let(
              :GET,
              Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Calls::ActionAnswerParams::WebhookURLsMethod::TaggedSymbol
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
