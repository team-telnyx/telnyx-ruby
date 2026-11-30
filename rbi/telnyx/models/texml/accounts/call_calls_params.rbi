# typed: strong

module Telnyx
  module Models
    module Texml
      module Accounts
        class CallCallsParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Texml::Accounts::CallCallsParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :account_sid

          sig do
            returns(
              T.any(
                Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL,
                Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml,
                Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault
              )
            )
          end
          attr_accessor :body

          sig do
            params(
              account_sid: String,
              body:
                T.any(
                  Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::OrHash,
                  Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::OrHash,
                  Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::OrHash
                ),
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(account_sid:, body:, request_options: {})
          end

          sig do
            override.returns(
              {
                account_sid: String,
                body:
                  T.any(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault
                  ),
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          module Body
            extend Telnyx::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL,
                  Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml,
                  Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault
                )
              end

            class WithURL < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The URL from which Telnyx will retrieve the TeXML call instructions.
              sig { returns(String) }
              attr_accessor :url

              # The ID of the TeXML Application that will handle the call, for example
              # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
              # compatibility, but the value is the numeric ID of one of your TeXML Applications
              # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
              # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
              # the XML Request URL configured on this application.
              sig { returns(T.nilable(String)) }
              attr_reader :application_sid

              sig { params(application_sid: String).void }
              attr_writer :application_sid

              # Select whether to perform answering machine detection in the background. By
              # default execution is blocked until Answering Machine Detection is completed.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :async_amd

              sig { params(async_amd: T::Boolean).void }
              attr_writer :async_amd

              # URL destination for Telnyx to send AMD callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :async_amd_status_callback

              sig { params(async_amd_status_callback: String).void }
              attr_writer :async_amd_status_callback

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :async_amd_status_callback_method

              sig do
                params(
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :async_amd_status_callback_method

              # To be used as the caller id name (SIP From Display Name) presented to the
              # destination (`To` number). The string should have a maximum of 128 characters,
              # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
              # ommited, the display name will be the same as the number in the `From` field.
              sig { returns(T.nilable(String)) }
              attr_reader :caller_id

              sig { params(caller_id: String).void }
              attr_writer :caller_id

              # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
              # `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_detect_message_end

              sig do
                params(cancel_playback_on_detect_message_end: T::Boolean).void
              end
              attr_writer :cancel_playback_on_detect_message_end

              # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_machine_detection

              sig do
                params(cancel_playback_on_machine_detection: T::Boolean).void
              end
              attr_writer :cancel_playback_on_machine_detection

              # Custom HTTP headers to be sent with the call. Each header should be an object
              # with 'name' and 'value' properties.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::CustomHeader
                    ]
                  )
                )
              end
              attr_reader :custom_headers

              sig do
                params(
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::CustomHeader::OrHash
                    ]
                ).void
              end
              attr_writer :custom_headers

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection

              sig do
                params(
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection_callback_method

              sig do
                params(
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection_callback_method

              # URL destination for Telnyx to send deepfake detection callback events to for the
              # call.
              sig { returns(T.nilable(String)) }
              attr_reader :deepfake_detection_callback_url

              sig { params(deepfake_detection_callback_url: String).void }
              attr_writer :deepfake_detection_callback_url

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::OrSymbol
                  )
                )
              end
              attr_reader :detection_mode

              sig do
                params(
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::OrSymbol
                ).void
              end
              attr_writer :detection_mode

              # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
              # `Url` is not responding.
              sig { returns(T.nilable(String)) }
              attr_reader :fallback_url

              sig { params(fallback_url: String).void }
              attr_writer :fallback_url

              # The phone number of the party that initiated the call. Phone numbers are
              # formatted with a `+` and country code.
              sig { returns(T.nilable(String)) }
              attr_reader :from

              sig { params(from: String).void }
              attr_writer :from

              # Enables Answering Machine Detection.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection

              sig do
                params(
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::OrSymbol
                ).void
              end
              attr_writer :machine_detection

              # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_max_frequency

              sig { params(machine_detection_beep_max_frequency: Integer).void }
              attr_writer :machine_detection_beep_max_frequency

              # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
              # it above 480 excludes North American ringback (440 + 480 Hz), which can
              # otherwise be reported as a beep when the `freq_only` profile is in use. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_frequency

              sig { params(machine_detection_beep_min_frequency: Integer).void }
              attr_writer :machine_detection_beep_min_frequency

              # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
              # rejects brief tones such as call-progress blips. Only used when MachineDetection
              # is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_tone_duration

              sig do
                params(machine_detection_beep_min_tone_duration: Integer).void
              end
              attr_writer :machine_detection_beep_min_tone_duration

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection_beep_profile

              sig do
                params(
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::OrSymbol
                ).void
              end
              attr_writer :machine_detection_beep_profile

              # When enabled, a candidate beep must pass an additional spectral check before it
              # is reported. Only used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_confirmation

              sig do
                params(
                  machine_detection_beep_spectral_confirmation: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_confirmation

              # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
              # Raising it rejects mixed tones such as ringback, which combines two frequencies.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Float)) }
              attr_reader :machine_detection_beep_spectral_min_purity

              sig do
                params(machine_detection_beep_spectral_min_purity: Float).void
              end
              attr_writer :machine_detection_beep_spectral_min_purity

              # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_reject_fax_cng

              sig do
                params(
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_reject_fax_cng

              # Length of the spectral confirmation window, in milliseconds. Only used when
              # MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_spectral_window

              sig do
                params(machine_detection_beep_spectral_window: Integer).void
              end
              attr_writer :machine_detection_beep_spectral_window

              # Silence duration threshold after a call screening prompt before ending prompt
              # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_prompt_end_timeout

              sig { params(machine_detection_prompt_end_timeout: Integer).void }
              attr_writer :machine_detection_prompt_end_timeout

              # If initial silence duration is greater than this value, consider it a machine.
              # Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_silence_timeout

              sig { params(machine_detection_silence_timeout: Integer).void }
              attr_writer :machine_detection_silence_timeout

              # Silence duration threshold after a greeting message or voice for it be
              # considered human. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_end_threshold

              sig do
                params(machine_detection_speech_end_threshold: Integer).void
              end
              attr_writer :machine_detection_speech_end_threshold

              # Maximum threshold of a human greeting. If greeting longer than this value,
              # considered machine. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_threshold

              sig { params(machine_detection_speech_threshold: Integer).void }
              attr_writer :machine_detection_speech_threshold

              # Maximum timeout threshold in milliseconds for overall detection.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_timeout

              sig { params(machine_detection_timeout: Integer).void }
              attr_writer :machine_detection_timeout

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::OrSymbol
                  )
                )
              end
              attr_reader :media_encryption

              sig do
                params(
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::OrSymbol
                ).void
              end
              attr_writer :media_encryption

              # The list of comma-separated codecs to be offered on a call.
              sig { returns(T.nilable(String)) }
              attr_reader :preferred_codecs

              sig { params(preferred_codecs: String).void }
              attr_writer :preferred_codecs

              # Whether to record the entire participant's call leg. Defaults to `false`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :record

              sig { params(record: T::Boolean).void }
              attr_writer :record

              # The number of channels in the final recording. Defaults to `mono`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::OrSymbol
                  )
                )
              end
              attr_reader :recording_channels

              sig do
                params(
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::OrSymbol
                ).void
              end
              attr_writer :recording_channels

              # Silences spoken details of the given kinds in the recording: one or more of
              # `pci` (card number, expiry date, security code), `pii` (personal details such as
              # names, phone numbers, addresses and other identifying numbers) and `phi` (health
              # details such as medications, doses and conditions), separated by commas, for
              # example `pci,pii`. Redaction works on English speech only. Redacted recordings
              # are charged at the Deepgram speech-to-text rate.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_redaction

              sig { params(recording_redaction: String).void }
              attr_writer :recording_redaction

              # The URL the recording callbacks will be sent to.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback

              sig { params(recording_status_callback: String).void }
              attr_writer :recording_status_callback

              # The changes to the recording's state that should generate a call to
              # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
              # Separate multiple values with a space. Defaults to `completed`.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback_event

              sig { params(recording_status_callback_event: String).void }
              attr_writer :recording_status_callback_event

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :recording_status_callback_method

              sig do
                params(
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :recording_status_callback_method

              # The number of seconds that Telnyx will wait for the recording to be stopped if
              # silence is detected. The timer only starts when the speech is detected. Please
              # note that the transcription is used to detect silence and the related charge
              # will be applied. The minimum value is 0. The default value is 0 (infinite)
              sig { returns(T.nilable(Integer)) }
              attr_reader :recording_timeout

              sig { params(recording_timeout: Integer).void }
              attr_writer :recording_timeout

              # The audio track to record for the call. The default is `both`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::OrSymbol
                  )
                )
              end
              attr_reader :recording_track

              sig do
                params(
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::OrSymbol
                ).void
              end
              attr_writer :recording_track

              # DTMF digits to send automatically after the called party answers, e.g. to reach
              # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
              # `W` (1s pause), `*`, `#`. Maximum 64 characters.
              sig { returns(T.nilable(String)) }
              attr_reader :send_digits

              sig { params(send_digits: String).void }
              attr_writer :send_digits

              # Whether to send RecordingUrl in webhooks.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :send_recording_url

              sig { params(send_recording_url: T::Boolean).void }
              attr_writer :send_recording_url

              # The password to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_password

              sig { params(sip_auth_password: String).void }
              attr_writer :sip_auth_password

              # The username to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_username

              sig { params(sip_auth_username: String).void }
              attr_writer :sip_auth_username

              # Defines the SIP region to be used for the call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::OrSymbol
                  )
                )
              end
              attr_reader :sip_region

              sig do
                params(
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::OrSymbol
                ).void
              end
              attr_writer :sip_region

              # URL destination for Telnyx to send status callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback

              sig { params(status_callback: String).void }
              attr_writer :status_callback

              # The call events for which Telnyx should send a webhook. Multiple events can be
              # defined when separated by a space.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback_event

              sig { params(status_callback_event: String).void }
              attr_writer :status_callback_event

              # HTTP request type used for `StatusCallback`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :status_callback_method

              sig do
                params(
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :status_callback_method

              # An authentication token for the WebSocket server. It is sent as the
              # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
              # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
              # length is 4000 characters. Requires `StreamUrl`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_auth_token

              sig { params(stream_auth_token: String).void }
              attr_writer :stream_auth_token

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_codec

              sig do
                params(
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_codec

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_mode

              sig do
                params(
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_mode

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::OrInteger
                  )
                )
              end
              attr_reader :stream_bidirectional_sampling_rate

              sig do
                params(
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::OrInteger
                ).void
              end
              attr_writer :stream_bidirectional_sampling_rate

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_codec

              sig do
                params(
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::OrSymbol
                ).void
              end
              attr_writer :stream_codec

              # Establishes the WebSocket connection before the destination is dialed, so no
              # audio is missed while the connection is set up. If the WebSocket connection
              # can't be established, the call is not placed and the request fails with a `422`
              # error. `StreamUrl` is required when this is `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :stream_establish_before_call_originate

              sig do
                params(stream_establish_before_call_originate: T::Boolean).void
              end
              attr_writer :stream_establish_before_call_originate

              # Specifies which track should be streamed. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::OrSymbol
                  )
                )
              end
              attr_reader :stream_track

              sig do
                params(
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::OrSymbol
                ).void
              end
              attr_writer :stream_track

              # The destination WebSocket address where the call's media stream is delivered,
              # for example `wss://www.example.com/websocket`. When set, a media stream is
              # started on the outbound call. Required when any other `Stream*` parameter is
              # set. Can't be combined with `SuperviseCallSid`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_url

              sig { params(stream_url: String).void }
              attr_writer :stream_url

              # The call control ID of the existing call to supervise. When provided, the
              # created leg will be added to the specified call in supervising mode. Status
              # callbacks and action callbacks will NOT be sent for the supervising leg.
              sig { returns(T.nilable(String)) }
              attr_reader :supervise_call_sid

              sig { params(supervise_call_sid: String).void }
              attr_writer :supervise_call_sid

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::OrSymbol
                  )
                )
              end
              attr_reader :supervising_role

              sig do
                params(
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::OrSymbol
                ).void
              end
              attr_writer :supervising_role

              sig { returns(T.nilable(String)) }
              attr_accessor :texml

              # The maximum duration of the call in seconds. The minimum value is 30 and the
              # maximum value is 14400 (4 hours). Default is 14400 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :time_limit

              sig { params(time_limit: Integer).void }
              attr_writer :time_limit

              # The number of seconds to wait for the called party to answer the call before the
              # call is canceled. The minimum value is 5 and the maximum value is 120. Default
              # is 30 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :timeout

              sig { params(timeout: Integer).void }
              attr_writer :timeout

              # The phone number of the called party. Phone numbers are formatted with a `+` and
              # country code.
              sig { returns(T.nilable(String)) }
              attr_reader :to

              sig { params(to: String).void }
              attr_writer :to

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::OrSymbol
                  )
                )
              end
              attr_reader :trim

              sig do
                params(
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::OrSymbol
                ).void
              end
              attr_writer :trim

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::OrSymbol
                  )
                )
              end
              attr_reader :url_method

              sig do
                params(
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::OrSymbol
                ).void
              end
              attr_writer :url_method

              sig do
                params(
                  url: String,
                  application_sid: String,
                  async_amd: T::Boolean,
                  async_amd_status_callback: String,
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::OrSymbol,
                  caller_id: String,
                  cancel_playback_on_detect_message_end: T::Boolean,
                  cancel_playback_on_machine_detection: T::Boolean,
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::CustomHeader::OrHash
                    ],
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::OrSymbol,
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::OrSymbol,
                  deepfake_detection_callback_url: String,
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::OrSymbol,
                  fallback_url: String,
                  from: String,
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::OrSymbol,
                  machine_detection_beep_max_frequency: Integer,
                  machine_detection_beep_min_frequency: Integer,
                  machine_detection_beep_min_tone_duration: Integer,
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::OrSymbol,
                  machine_detection_beep_spectral_confirmation: T::Boolean,
                  machine_detection_beep_spectral_min_purity: Float,
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                  machine_detection_beep_spectral_window: Integer,
                  machine_detection_prompt_end_timeout: Integer,
                  machine_detection_silence_timeout: Integer,
                  machine_detection_speech_end_threshold: Integer,
                  machine_detection_speech_threshold: Integer,
                  machine_detection_timeout: Integer,
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::OrSymbol,
                  preferred_codecs: String,
                  record: T::Boolean,
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::OrSymbol,
                  recording_redaction: String,
                  recording_status_callback: String,
                  recording_status_callback_event: String,
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::OrSymbol,
                  recording_timeout: Integer,
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::OrSymbol,
                  send_digits: String,
                  send_recording_url: T::Boolean,
                  sip_auth_password: String,
                  sip_auth_username: String,
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::OrSymbol,
                  status_callback: String,
                  status_callback_event: String,
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::OrSymbol,
                  stream_auth_token: String,
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::OrSymbol,
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::OrSymbol,
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::OrInteger,
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::OrSymbol,
                  stream_establish_before_call_originate: T::Boolean,
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::OrSymbol,
                  stream_url: String,
                  supervise_call_sid: String,
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::OrSymbol,
                  texml: T.nilable(String),
                  time_limit: Integer,
                  timeout: Integer,
                  to: String,
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::OrSymbol,
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The URL from which Telnyx will retrieve the TeXML call instructions.
                url:,
                # The ID of the TeXML Application that will handle the call, for example
                # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
                # compatibility, but the value is the numeric ID of one of your TeXML Applications
                # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
                # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
                # the XML Request URL configured on this application.
                application_sid: nil,
                # Select whether to perform answering machine detection in the background. By
                # default execution is blocked until Answering Machine Detection is completed.
                async_amd: nil,
                # URL destination for Telnyx to send AMD callback events to for the call.
                async_amd_status_callback: nil,
                # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
                # inherited from TeXML Application setting.
                async_amd_status_callback_method: nil,
                # To be used as the caller id name (SIP From Display Name) presented to the
                # destination (`To` number). The string should have a maximum of 128 characters,
                # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
                # ommited, the display name will be the same as the number in the `From` field.
                caller_id: nil,
                # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
                # `true`.
                cancel_playback_on_detect_message_end: nil,
                # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
                cancel_playback_on_machine_detection: nil,
                # Custom HTTP headers to be sent with the call. Each header should be an object
                # with 'name' and 'value' properties.
                custom_headers: nil,
                # Enables Deepfake Detection on the dialed call. When enabled, audio from the
                # remote party is analyzed to determine whether the voice is AI-generated. Results
                # are delivered asynchronously via a callback.
                deepfake_detection: nil,
                # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
                deepfake_detection_callback_method: nil,
                # URL destination for Telnyx to send deepfake detection callback events to for the
                # call.
                deepfake_detection_callback_url: nil,
                # Allows you to choose between Regular, Premium, and PremiumCallScreening
                # detections. See
                # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
                detection_mode: nil,
                # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
                # `Url` is not responding.
                fallback_url: nil,
                # The phone number of the party that initiated the call. Phone numbers are
                # formatted with a `+` and country code.
                from: nil,
                # Enables Answering Machine Detection.
                machine_detection: nil,
                # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_max_frequency: nil,
                # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
                # it above 480 excludes North American ringback (440 + 480 Hz), which can
                # otherwise be reported as a beep when the `freq_only` profile is in use. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_min_frequency: nil,
                # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
                # rejects brief tones such as call-progress blips. Only used when MachineDetection
                # is enabled.
                machine_detection_beep_min_tone_duration: nil,
                # Selects which detectors must validate a beep. `both` requires the amplitude and
                # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
                # beeps whose volume is too unsteady for the default profile. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_profile: nil,
                # When enabled, a candidate beep must pass an additional spectral check before it
                # is reported. Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_confirmation: nil,
                # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
                # Raising it rejects mixed tones such as ringback, which combines two frequencies.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_min_purity: nil,
                # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_spectral_reject_fax_cng: nil,
                # Length of the spectral confirmation window, in milliseconds. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_spectral_window: nil,
                # Silence duration threshold after a call screening prompt before ending prompt
                # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
                machine_detection_prompt_end_timeout: nil,
                # If initial silence duration is greater than this value, consider it a machine.
                # Ignored when `premium` detection is used.
                machine_detection_silence_timeout: nil,
                # Silence duration threshold after a greeting message or voice for it be
                # considered human. Ignored when `premium` detection is used.
                machine_detection_speech_end_threshold: nil,
                # Maximum threshold of a human greeting. If greeting longer than this value,
                # considered machine. Ignored when `premium` detection is used.
                machine_detection_speech_threshold: nil,
                # Maximum timeout threshold in milliseconds for overall detection.
                machine_detection_timeout: nil,
                # Defines whether media should be encrypted on the call. When set to `SRTP`, the
                # call will use Secure Real-time Transport Protocol for media encryption. When set
                # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
                # destinations.
                media_encryption: nil,
                # The list of comma-separated codecs to be offered on a call.
                preferred_codecs: nil,
                # Whether to record the entire participant's call leg. Defaults to `false`.
                record: nil,
                # The number of channels in the final recording. Defaults to `mono`.
                recording_channels: nil,
                # Silences spoken details of the given kinds in the recording: one or more of
                # `pci` (card number, expiry date, security code), `pii` (personal details such as
                # names, phone numbers, addresses and other identifying numbers) and `phi` (health
                # details such as medications, doses and conditions), separated by commas, for
                # example `pci,pii`. Redaction works on English speech only. Redacted recordings
                # are charged at the Deepgram speech-to-text rate.
                recording_redaction: nil,
                # The URL the recording callbacks will be sent to.
                recording_status_callback: nil,
                # The changes to the recording's state that should generate a call to
                # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
                # Separate multiple values with a space. Defaults to `completed`.
                recording_status_callback_event: nil,
                # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
                recording_status_callback_method: nil,
                # The number of seconds that Telnyx will wait for the recording to be stopped if
                # silence is detected. The timer only starts when the speech is detected. Please
                # note that the transcription is used to detect silence and the related charge
                # will be applied. The minimum value is 0. The default value is 0 (infinite)
                recording_timeout: nil,
                # The audio track to record for the call. The default is `both`.
                recording_track: nil,
                # DTMF digits to send automatically after the called party answers, e.g. to reach
                # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
                # `W` (1s pause), `*`, `#`. Maximum 64 characters.
                send_digits: nil,
                # Whether to send RecordingUrl in webhooks.
                send_recording_url: nil,
                # The password to use for SIP authentication.
                sip_auth_password: nil,
                # The username to use for SIP authentication.
                sip_auth_username: nil,
                # Defines the SIP region to be used for the call.
                sip_region: nil,
                # URL destination for Telnyx to send status callback events to for the call.
                status_callback: nil,
                # The call events for which Telnyx should send a webhook. Multiple events can be
                # defined when separated by a space.
                status_callback_event: nil,
                # HTTP request type used for `StatusCallback`.
                status_callback_method: nil,
                # An authentication token for the WebSocket server. It is sent as the
                # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
                # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
                # length is 4000 characters. Requires `StreamUrl`.
                stream_auth_token: nil,
                # Indicates the codec for bidirectional streaming RTP payloads. Used only with
                # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
                stream_bidirectional_codec: nil,
                # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
                # `StreamUrl`.
                stream_bidirectional_mode: nil,
                # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
                stream_bidirectional_sampling_rate: nil,
                # Specifies the codec to be used for the streamed audio. When set to `default` or
                # when transcoding is not possible, the codec from the call will be used. Requires
                # `StreamUrl`.
                stream_codec: nil,
                # Establishes the WebSocket connection before the destination is dialed, so no
                # audio is missed while the connection is set up. If the WebSocket connection
                # can't be established, the call is not placed and the request fails with a `422`
                # error. `StreamUrl` is required when this is `true`.
                stream_establish_before_call_originate: nil,
                # Specifies which track should be streamed. Requires `StreamUrl`.
                stream_track: nil,
                # The destination WebSocket address where the call's media stream is delivered,
                # for example `wss://www.example.com/websocket`. When set, a media stream is
                # started on the outbound call. Required when any other `Stream*` parameter is
                # set. Can't be combined with `SuperviseCallSid`.
                stream_url: nil,
                # The call control ID of the existing call to supervise. When provided, the
                # created leg will be added to the specified call in supervising mode. Status
                # callbacks and action callbacks will NOT be sent for the supervising leg.
                supervise_call_sid: nil,
                # The supervising role for the new leg. Determines the audio behavior: barge (hear
                # both sides), whisper (only hear supervisor), monitor (hear both sides but
                # supervisor muted). Default: barge
                supervising_role: nil,
                texml: nil,
                # The maximum duration of the call in seconds. The minimum value is 30 and the
                # maximum value is 14400 (4 hours). Default is 14400 seconds.
                time_limit: nil,
                # The number of seconds to wait for the called party to answer the call before the
                # call is canceled. The minimum value is 5 and the maximum value is 120. Default
                # is 30 seconds.
                timeout: nil,
                # The phone number of the called party. Phone numbers are formatted with a `+` and
                # country code.
                to: nil,
                # Whether to trim any leading and trailing silence from the recording. Defaults to
                # `trim-silence`.
                trim: nil,
                # HTTP request type used for `Url`. The default value is inherited from TeXML
                # Application setting.
                url_method: nil
              )
              end

              sig do
                override.returns(
                  {
                    url: String,
                    application_sid: String,
                    async_amd: T::Boolean,
                    async_amd_status_callback: String,
                    async_amd_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::OrSymbol,
                    caller_id: String,
                    cancel_playback_on_detect_message_end: T::Boolean,
                    cancel_playback_on_machine_detection: T::Boolean,
                    custom_headers:
                      T::Array[
                        Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::CustomHeader
                      ],
                    deepfake_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::OrSymbol,
                    deepfake_detection_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::OrSymbol,
                    deepfake_detection_callback_url: String,
                    detection_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::OrSymbol,
                    fallback_url: String,
                    from: String,
                    machine_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::OrSymbol,
                    machine_detection_beep_max_frequency: Integer,
                    machine_detection_beep_min_frequency: Integer,
                    machine_detection_beep_min_tone_duration: Integer,
                    machine_detection_beep_profile:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::OrSymbol,
                    machine_detection_beep_spectral_confirmation: T::Boolean,
                    machine_detection_beep_spectral_min_purity: Float,
                    machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                    machine_detection_beep_spectral_window: Integer,
                    machine_detection_prompt_end_timeout: Integer,
                    machine_detection_silence_timeout: Integer,
                    machine_detection_speech_end_threshold: Integer,
                    machine_detection_speech_threshold: Integer,
                    machine_detection_timeout: Integer,
                    media_encryption:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::OrSymbol,
                    preferred_codecs: String,
                    record: T::Boolean,
                    recording_channels:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::OrSymbol,
                    recording_redaction: String,
                    recording_status_callback: String,
                    recording_status_callback_event: String,
                    recording_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::OrSymbol,
                    recording_timeout: Integer,
                    recording_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::OrSymbol,
                    send_digits: String,
                    send_recording_url: T::Boolean,
                    sip_auth_password: String,
                    sip_auth_username: String,
                    sip_region:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::OrSymbol,
                    status_callback: String,
                    status_callback_event: String,
                    status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::OrSymbol,
                    stream_auth_token: String,
                    stream_bidirectional_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::OrSymbol,
                    stream_bidirectional_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::OrSymbol,
                    stream_bidirectional_sampling_rate:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::OrInteger,
                    stream_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::OrSymbol,
                    stream_establish_before_call_originate: T::Boolean,
                    stream_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::OrSymbol,
                    stream_url: String,
                    supervise_call_sid: String,
                    supervising_role:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::OrSymbol,
                    texml: T.nilable(String),
                    time_limit: Integer,
                    timeout: Integer,
                    to: String,
                    trim:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::OrSymbol,
                    url_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              module AsyncAmdStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::AsyncAmdStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class CustomHeader < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::CustomHeader,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The name of the custom header
                sig { returns(String) }
                attr_accessor :name

                # The value of the custom header
                sig { returns(String) }
                attr_accessor :value

                sig do
                  params(name: String, value: String).returns(T.attached_class)
                end
                def self.new(
                  # The name of the custom header
                  name:,
                  # The value of the custom header
                  value:
                )
                end

                sig { override.returns({ name: String, value: String }) }
                def to_hash
                end
              end

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              module DeepfakeDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              module DeepfakeDetectionCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DeepfakeDetectionCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              module DetectionMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PREMIUM =
                  T.let(
                    :Premium,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::TaggedSymbol
                  )
                REGULAR =
                  T.let(
                    :Regular,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::TaggedSymbol
                  )
                PREMIUM_CALL_SCREENING =
                  T.let(
                    :PremiumCallScreening,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::DetectionMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Enables Answering Machine Detection.
              module MachineDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::TaggedSymbol
                  )
                DISABLE =
                  T.let(
                    :Disable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::TaggedSymbol
                  )
                DETECT_MESSAGE_END =
                  T.let(
                    :DetectMessageEnd,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              module MachineDetectionBeepProfile
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::TaggedSymbol
                  )
                FREQ_ONLY =
                  T.let(
                    :freq_only,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MachineDetectionBeepProfile::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              module MediaEncryption
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DISABLED =
                  T.let(
                    :disabled,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::TaggedSymbol
                  )
                SRTP =
                  T.let(
                    :SRTP,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::TaggedSymbol
                  )
                DTLS =
                  T.let(
                    :DTLS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::MediaEncryption::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The number of channels in the final recording. Defaults to `mono`.
              module RecordingChannels
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONO =
                  T.let(
                    :mono,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::TaggedSymbol
                  )
                DUAL =
                  T.let(
                    :dual,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingChannels::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              module RecordingStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The audio track to record for the call. The default is `both`.
              module RecordingTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND =
                  T.let(
                    :inbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::TaggedSymbol
                  )
                OUTBOUND =
                  T.let(
                    :outbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::TaggedSymbol
                  )
                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::RecordingTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines the SIP region to be used for the call.
              module SipRegion
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                US =
                  T.let(
                    :US,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                  )
                EUROPE =
                  T.let(
                    :Europe,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                  )
                CANADA =
                  T.let(
                    :Canada,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                  )
                AUSTRALIA =
                  T.let(
                    :Australia,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                  )
                MIDDLE_EAST =
                  T.let(
                    :"Middle East",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SipRegion::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `StatusCallback`.
              module StatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              module StreamBidirectionalCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              module StreamBidirectionalMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MP3 =
                  T.let(
                    :mp3,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::TaggedSymbol
                  )
                RTP =
                  T.let(
                    :rtp,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              module StreamBidirectionalSamplingRate
                extend Telnyx::Internal::Type::Enum

                TaggedInteger =
                  T.type_alias do
                    T.all(
                      Integer,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate
                    )
                  end
                OrInteger = T.type_alias { Integer }

                STREAM_BIDIRECTIONAL_SAMPLING_RATE_8000 =
                  T.let(
                    8000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_16000 =
                  T.let(
                    16_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_22050 =
                  T.let(
                    22_050,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_24000 =
                  T.let(
                    24_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_48000 =
                  T.let(
                    48_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamBidirectionalSamplingRate::TaggedInteger
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              module StreamCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )
                DEFAULT =
                  T.let(
                    :default,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies which track should be streamed. Requires `StreamUrl`.
              module StreamTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND_TRACK =
                  T.let(
                    :inbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::TaggedSymbol
                  )
                OUTBOUND_TRACK =
                  T.let(
                    :outbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::TaggedSymbol
                  )
                BOTH_TRACKS =
                  T.let(
                    :both_tracks,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::StreamTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              module SupervisingRole
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BARGE =
                  T.let(
                    :barge,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::TaggedSymbol
                  )
                WHISPER =
                  T.let(
                    :whisper,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::TaggedSymbol
                  )
                MONITOR =
                  T.let(
                    :monitor,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::SupervisingRole::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              module Trim
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TRIM_SILENCE =
                  T.let(
                    :"trim-silence",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::TaggedSymbol
                  )
                DO_NOT_TRIM =
                  T.let(
                    :"do-not-trim",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::Trim::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              module URLMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithURL::URLMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class WithTeXml < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml,
                    Telnyx::Internal::AnyHash
                  )
                end

              # TeXML to be used as instructions for the call. If provided, the call will
              # execute these instructions instead of fetching from the Url.
              sig { returns(String) }
              attr_accessor :texml

              # The ID of the TeXML Application that will handle the call, for example
              # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
              # compatibility, but the value is the numeric ID of one of your TeXML Applications
              # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
              # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
              # the XML Request URL configured on this application.
              sig { returns(T.nilable(String)) }
              attr_reader :application_sid

              sig { params(application_sid: String).void }
              attr_writer :application_sid

              # Select whether to perform answering machine detection in the background. By
              # default execution is blocked until Answering Machine Detection is completed.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :async_amd

              sig { params(async_amd: T::Boolean).void }
              attr_writer :async_amd

              # URL destination for Telnyx to send AMD callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :async_amd_status_callback

              sig { params(async_amd_status_callback: String).void }
              attr_writer :async_amd_status_callback

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :async_amd_status_callback_method

              sig do
                params(
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :async_amd_status_callback_method

              # To be used as the caller id name (SIP From Display Name) presented to the
              # destination (`To` number). The string should have a maximum of 128 characters,
              # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
              # ommited, the display name will be the same as the number in the `From` field.
              sig { returns(T.nilable(String)) }
              attr_reader :caller_id

              sig { params(caller_id: String).void }
              attr_writer :caller_id

              # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
              # `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_detect_message_end

              sig do
                params(cancel_playback_on_detect_message_end: T::Boolean).void
              end
              attr_writer :cancel_playback_on_detect_message_end

              # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_machine_detection

              sig do
                params(cancel_playback_on_machine_detection: T::Boolean).void
              end
              attr_writer :cancel_playback_on_machine_detection

              # Custom HTTP headers to be sent with the call. Each header should be an object
              # with 'name' and 'value' properties.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::CustomHeader
                    ]
                  )
                )
              end
              attr_reader :custom_headers

              sig do
                params(
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::CustomHeader::OrHash
                    ]
                ).void
              end
              attr_writer :custom_headers

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection

              sig do
                params(
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection_callback_method

              sig do
                params(
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection_callback_method

              # URL destination for Telnyx to send deepfake detection callback events to for the
              # call.
              sig { returns(T.nilable(String)) }
              attr_reader :deepfake_detection_callback_url

              sig { params(deepfake_detection_callback_url: String).void }
              attr_writer :deepfake_detection_callback_url

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::OrSymbol
                  )
                )
              end
              attr_reader :detection_mode

              sig do
                params(
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::OrSymbol
                ).void
              end
              attr_writer :detection_mode

              # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
              # `Url` is not responding.
              sig { returns(T.nilable(String)) }
              attr_reader :fallback_url

              sig { params(fallback_url: String).void }
              attr_writer :fallback_url

              # The phone number of the party that initiated the call. Phone numbers are
              # formatted with a `+` and country code.
              sig { returns(T.nilable(String)) }
              attr_reader :from

              sig { params(from: String).void }
              attr_writer :from

              # Enables Answering Machine Detection.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection

              sig do
                params(
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::OrSymbol
                ).void
              end
              attr_writer :machine_detection

              # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_max_frequency

              sig { params(machine_detection_beep_max_frequency: Integer).void }
              attr_writer :machine_detection_beep_max_frequency

              # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
              # it above 480 excludes North American ringback (440 + 480 Hz), which can
              # otherwise be reported as a beep when the `freq_only` profile is in use. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_frequency

              sig { params(machine_detection_beep_min_frequency: Integer).void }
              attr_writer :machine_detection_beep_min_frequency

              # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
              # rejects brief tones such as call-progress blips. Only used when MachineDetection
              # is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_tone_duration

              sig do
                params(machine_detection_beep_min_tone_duration: Integer).void
              end
              attr_writer :machine_detection_beep_min_tone_duration

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection_beep_profile

              sig do
                params(
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::OrSymbol
                ).void
              end
              attr_writer :machine_detection_beep_profile

              # When enabled, a candidate beep must pass an additional spectral check before it
              # is reported. Only used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_confirmation

              sig do
                params(
                  machine_detection_beep_spectral_confirmation: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_confirmation

              # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
              # Raising it rejects mixed tones such as ringback, which combines two frequencies.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Float)) }
              attr_reader :machine_detection_beep_spectral_min_purity

              sig do
                params(machine_detection_beep_spectral_min_purity: Float).void
              end
              attr_writer :machine_detection_beep_spectral_min_purity

              # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_reject_fax_cng

              sig do
                params(
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_reject_fax_cng

              # Length of the spectral confirmation window, in milliseconds. Only used when
              # MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_spectral_window

              sig do
                params(machine_detection_beep_spectral_window: Integer).void
              end
              attr_writer :machine_detection_beep_spectral_window

              # Silence duration threshold after a call screening prompt before ending prompt
              # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_prompt_end_timeout

              sig { params(machine_detection_prompt_end_timeout: Integer).void }
              attr_writer :machine_detection_prompt_end_timeout

              # If initial silence duration is greater than this value, consider it a machine.
              # Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_silence_timeout

              sig { params(machine_detection_silence_timeout: Integer).void }
              attr_writer :machine_detection_silence_timeout

              # Silence duration threshold after a greeting message or voice for it be
              # considered human. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_end_threshold

              sig do
                params(machine_detection_speech_end_threshold: Integer).void
              end
              attr_writer :machine_detection_speech_end_threshold

              # Maximum threshold of a human greeting. If greeting longer than this value,
              # considered machine. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_threshold

              sig { params(machine_detection_speech_threshold: Integer).void }
              attr_writer :machine_detection_speech_threshold

              # Maximum timeout threshold in milliseconds for overall detection.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_timeout

              sig { params(machine_detection_timeout: Integer).void }
              attr_writer :machine_detection_timeout

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::OrSymbol
                  )
                )
              end
              attr_reader :media_encryption

              sig do
                params(
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::OrSymbol
                ).void
              end
              attr_writer :media_encryption

              # The list of comma-separated codecs to be offered on a call.
              sig { returns(T.nilable(String)) }
              attr_reader :preferred_codecs

              sig { params(preferred_codecs: String).void }
              attr_writer :preferred_codecs

              # Whether to record the entire participant's call leg. Defaults to `false`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :record

              sig { params(record: T::Boolean).void }
              attr_writer :record

              # The number of channels in the final recording. Defaults to `mono`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::OrSymbol
                  )
                )
              end
              attr_reader :recording_channels

              sig do
                params(
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::OrSymbol
                ).void
              end
              attr_writer :recording_channels

              # Silences spoken details of the given kinds in the recording: one or more of
              # `pci` (card number, expiry date, security code), `pii` (personal details such as
              # names, phone numbers, addresses and other identifying numbers) and `phi` (health
              # details such as medications, doses and conditions), separated by commas, for
              # example `pci,pii`. Redaction works on English speech only. Redacted recordings
              # are charged at the Deepgram speech-to-text rate.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_redaction

              sig { params(recording_redaction: String).void }
              attr_writer :recording_redaction

              # The URL the recording callbacks will be sent to.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback

              sig { params(recording_status_callback: String).void }
              attr_writer :recording_status_callback

              # The changes to the recording's state that should generate a call to
              # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
              # Separate multiple values with a space. Defaults to `completed`.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback_event

              sig { params(recording_status_callback_event: String).void }
              attr_writer :recording_status_callback_event

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :recording_status_callback_method

              sig do
                params(
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :recording_status_callback_method

              # The number of seconds that Telnyx will wait for the recording to be stopped if
              # silence is detected. The timer only starts when the speech is detected. Please
              # note that the transcription is used to detect silence and the related charge
              # will be applied. The minimum value is 0. The default value is 0 (infinite)
              sig { returns(T.nilable(Integer)) }
              attr_reader :recording_timeout

              sig { params(recording_timeout: Integer).void }
              attr_writer :recording_timeout

              # The audio track to record for the call. The default is `both`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::OrSymbol
                  )
                )
              end
              attr_reader :recording_track

              sig do
                params(
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::OrSymbol
                ).void
              end
              attr_writer :recording_track

              # DTMF digits to send automatically after the called party answers, e.g. to reach
              # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
              # `W` (1s pause), `*`, `#`. Maximum 64 characters.
              sig { returns(T.nilable(String)) }
              attr_reader :send_digits

              sig { params(send_digits: String).void }
              attr_writer :send_digits

              # Whether to send RecordingUrl in webhooks.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :send_recording_url

              sig { params(send_recording_url: T::Boolean).void }
              attr_writer :send_recording_url

              # The password to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_password

              sig { params(sip_auth_password: String).void }
              attr_writer :sip_auth_password

              # The username to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_username

              sig { params(sip_auth_username: String).void }
              attr_writer :sip_auth_username

              # Defines the SIP region to be used for the call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::OrSymbol
                  )
                )
              end
              attr_reader :sip_region

              sig do
                params(
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::OrSymbol
                ).void
              end
              attr_writer :sip_region

              # URL destination for Telnyx to send status callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback

              sig { params(status_callback: String).void }
              attr_writer :status_callback

              # The call events for which Telnyx should send a webhook. Multiple events can be
              # defined when separated by a space.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback_event

              sig { params(status_callback_event: String).void }
              attr_writer :status_callback_event

              # HTTP request type used for `StatusCallback`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :status_callback_method

              sig do
                params(
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :status_callback_method

              # An authentication token for the WebSocket server. It is sent as the
              # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
              # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
              # length is 4000 characters. Requires `StreamUrl`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_auth_token

              sig { params(stream_auth_token: String).void }
              attr_writer :stream_auth_token

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_codec

              sig do
                params(
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_codec

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_mode

              sig do
                params(
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_mode

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::OrInteger
                  )
                )
              end
              attr_reader :stream_bidirectional_sampling_rate

              sig do
                params(
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::OrInteger
                ).void
              end
              attr_writer :stream_bidirectional_sampling_rate

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_codec

              sig do
                params(
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::OrSymbol
                ).void
              end
              attr_writer :stream_codec

              # Establishes the WebSocket connection before the destination is dialed, so no
              # audio is missed while the connection is set up. If the WebSocket connection
              # can't be established, the call is not placed and the request fails with a `422`
              # error. `StreamUrl` is required when this is `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :stream_establish_before_call_originate

              sig do
                params(stream_establish_before_call_originate: T::Boolean).void
              end
              attr_writer :stream_establish_before_call_originate

              # Specifies which track should be streamed. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::OrSymbol
                  )
                )
              end
              attr_reader :stream_track

              sig do
                params(
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::OrSymbol
                ).void
              end
              attr_writer :stream_track

              # The destination WebSocket address where the call's media stream is delivered,
              # for example `wss://www.example.com/websocket`. When set, a media stream is
              # started on the outbound call. Required when any other `Stream*` parameter is
              # set. Can't be combined with `SuperviseCallSid`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_url

              sig { params(stream_url: String).void }
              attr_writer :stream_url

              # The call control ID of the existing call to supervise. When provided, the
              # created leg will be added to the specified call in supervising mode. Status
              # callbacks and action callbacks will NOT be sent for the supervising leg.
              sig { returns(T.nilable(String)) }
              attr_reader :supervise_call_sid

              sig { params(supervise_call_sid: String).void }
              attr_writer :supervise_call_sid

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::OrSymbol
                  )
                )
              end
              attr_reader :supervising_role

              sig do
                params(
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::OrSymbol
                ).void
              end
              attr_writer :supervising_role

              # The maximum duration of the call in seconds. The minimum value is 30 and the
              # maximum value is 14400 (4 hours). Default is 14400 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :time_limit

              sig { params(time_limit: Integer).void }
              attr_writer :time_limit

              # The number of seconds to wait for the called party to answer the call before the
              # call is canceled. The minimum value is 5 and the maximum value is 120. Default
              # is 30 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :timeout

              sig { params(timeout: Integer).void }
              attr_writer :timeout

              # The phone number of the called party. Phone numbers are formatted with a `+` and
              # country code.
              sig { returns(T.nilable(String)) }
              attr_reader :to

              sig { params(to: String).void }
              attr_writer :to

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::OrSymbol
                  )
                )
              end
              attr_reader :trim

              sig do
                params(
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::OrSymbol
                ).void
              end
              attr_writer :trim

              sig { returns(T.nilable(String)) }
              attr_accessor :url

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::OrSymbol
                  )
                )
              end
              attr_reader :url_method

              sig do
                params(
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::OrSymbol
                ).void
              end
              attr_writer :url_method

              sig do
                params(
                  texml: String,
                  application_sid: String,
                  async_amd: T::Boolean,
                  async_amd_status_callback: String,
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::OrSymbol,
                  caller_id: String,
                  cancel_playback_on_detect_message_end: T::Boolean,
                  cancel_playback_on_machine_detection: T::Boolean,
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::CustomHeader::OrHash
                    ],
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::OrSymbol,
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::OrSymbol,
                  deepfake_detection_callback_url: String,
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::OrSymbol,
                  fallback_url: String,
                  from: String,
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::OrSymbol,
                  machine_detection_beep_max_frequency: Integer,
                  machine_detection_beep_min_frequency: Integer,
                  machine_detection_beep_min_tone_duration: Integer,
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::OrSymbol,
                  machine_detection_beep_spectral_confirmation: T::Boolean,
                  machine_detection_beep_spectral_min_purity: Float,
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                  machine_detection_beep_spectral_window: Integer,
                  machine_detection_prompt_end_timeout: Integer,
                  machine_detection_silence_timeout: Integer,
                  machine_detection_speech_end_threshold: Integer,
                  machine_detection_speech_threshold: Integer,
                  machine_detection_timeout: Integer,
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::OrSymbol,
                  preferred_codecs: String,
                  record: T::Boolean,
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::OrSymbol,
                  recording_redaction: String,
                  recording_status_callback: String,
                  recording_status_callback_event: String,
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::OrSymbol,
                  recording_timeout: Integer,
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::OrSymbol,
                  send_digits: String,
                  send_recording_url: T::Boolean,
                  sip_auth_password: String,
                  sip_auth_username: String,
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::OrSymbol,
                  status_callback: String,
                  status_callback_event: String,
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::OrSymbol,
                  stream_auth_token: String,
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::OrSymbol,
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::OrSymbol,
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::OrInteger,
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::OrSymbol,
                  stream_establish_before_call_originate: T::Boolean,
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::OrSymbol,
                  stream_url: String,
                  supervise_call_sid: String,
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::OrSymbol,
                  time_limit: Integer,
                  timeout: Integer,
                  to: String,
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::OrSymbol,
                  url: T.nilable(String),
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # TeXML to be used as instructions for the call. If provided, the call will
                # execute these instructions instead of fetching from the Url.
                texml:,
                # The ID of the TeXML Application that will handle the call, for example
                # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
                # compatibility, but the value is the numeric ID of one of your TeXML Applications
                # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
                # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
                # the XML Request URL configured on this application.
                application_sid: nil,
                # Select whether to perform answering machine detection in the background. By
                # default execution is blocked until Answering Machine Detection is completed.
                async_amd: nil,
                # URL destination for Telnyx to send AMD callback events to for the call.
                async_amd_status_callback: nil,
                # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
                # inherited from TeXML Application setting.
                async_amd_status_callback_method: nil,
                # To be used as the caller id name (SIP From Display Name) presented to the
                # destination (`To` number). The string should have a maximum of 128 characters,
                # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
                # ommited, the display name will be the same as the number in the `From` field.
                caller_id: nil,
                # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
                # `true`.
                cancel_playback_on_detect_message_end: nil,
                # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
                cancel_playback_on_machine_detection: nil,
                # Custom HTTP headers to be sent with the call. Each header should be an object
                # with 'name' and 'value' properties.
                custom_headers: nil,
                # Enables Deepfake Detection on the dialed call. When enabled, audio from the
                # remote party is analyzed to determine whether the voice is AI-generated. Results
                # are delivered asynchronously via a callback.
                deepfake_detection: nil,
                # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
                deepfake_detection_callback_method: nil,
                # URL destination for Telnyx to send deepfake detection callback events to for the
                # call.
                deepfake_detection_callback_url: nil,
                # Allows you to choose between Regular, Premium, and PremiumCallScreening
                # detections. See
                # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
                detection_mode: nil,
                # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
                # `Url` is not responding.
                fallback_url: nil,
                # The phone number of the party that initiated the call. Phone numbers are
                # formatted with a `+` and country code.
                from: nil,
                # Enables Answering Machine Detection.
                machine_detection: nil,
                # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_max_frequency: nil,
                # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
                # it above 480 excludes North American ringback (440 + 480 Hz), which can
                # otherwise be reported as a beep when the `freq_only` profile is in use. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_min_frequency: nil,
                # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
                # rejects brief tones such as call-progress blips. Only used when MachineDetection
                # is enabled.
                machine_detection_beep_min_tone_duration: nil,
                # Selects which detectors must validate a beep. `both` requires the amplitude and
                # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
                # beeps whose volume is too unsteady for the default profile. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_profile: nil,
                # When enabled, a candidate beep must pass an additional spectral check before it
                # is reported. Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_confirmation: nil,
                # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
                # Raising it rejects mixed tones such as ringback, which combines two frequencies.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_min_purity: nil,
                # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_spectral_reject_fax_cng: nil,
                # Length of the spectral confirmation window, in milliseconds. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_spectral_window: nil,
                # Silence duration threshold after a call screening prompt before ending prompt
                # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
                machine_detection_prompt_end_timeout: nil,
                # If initial silence duration is greater than this value, consider it a machine.
                # Ignored when `premium` detection is used.
                machine_detection_silence_timeout: nil,
                # Silence duration threshold after a greeting message or voice for it be
                # considered human. Ignored when `premium` detection is used.
                machine_detection_speech_end_threshold: nil,
                # Maximum threshold of a human greeting. If greeting longer than this value,
                # considered machine. Ignored when `premium` detection is used.
                machine_detection_speech_threshold: nil,
                # Maximum timeout threshold in milliseconds for overall detection.
                machine_detection_timeout: nil,
                # Defines whether media should be encrypted on the call. When set to `SRTP`, the
                # call will use Secure Real-time Transport Protocol for media encryption. When set
                # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
                # destinations.
                media_encryption: nil,
                # The list of comma-separated codecs to be offered on a call.
                preferred_codecs: nil,
                # Whether to record the entire participant's call leg. Defaults to `false`.
                record: nil,
                # The number of channels in the final recording. Defaults to `mono`.
                recording_channels: nil,
                # Silences spoken details of the given kinds in the recording: one or more of
                # `pci` (card number, expiry date, security code), `pii` (personal details such as
                # names, phone numbers, addresses and other identifying numbers) and `phi` (health
                # details such as medications, doses and conditions), separated by commas, for
                # example `pci,pii`. Redaction works on English speech only. Redacted recordings
                # are charged at the Deepgram speech-to-text rate.
                recording_redaction: nil,
                # The URL the recording callbacks will be sent to.
                recording_status_callback: nil,
                # The changes to the recording's state that should generate a call to
                # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
                # Separate multiple values with a space. Defaults to `completed`.
                recording_status_callback_event: nil,
                # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
                recording_status_callback_method: nil,
                # The number of seconds that Telnyx will wait for the recording to be stopped if
                # silence is detected. The timer only starts when the speech is detected. Please
                # note that the transcription is used to detect silence and the related charge
                # will be applied. The minimum value is 0. The default value is 0 (infinite)
                recording_timeout: nil,
                # The audio track to record for the call. The default is `both`.
                recording_track: nil,
                # DTMF digits to send automatically after the called party answers, e.g. to reach
                # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
                # `W` (1s pause), `*`, `#`. Maximum 64 characters.
                send_digits: nil,
                # Whether to send RecordingUrl in webhooks.
                send_recording_url: nil,
                # The password to use for SIP authentication.
                sip_auth_password: nil,
                # The username to use for SIP authentication.
                sip_auth_username: nil,
                # Defines the SIP region to be used for the call.
                sip_region: nil,
                # URL destination for Telnyx to send status callback events to for the call.
                status_callback: nil,
                # The call events for which Telnyx should send a webhook. Multiple events can be
                # defined when separated by a space.
                status_callback_event: nil,
                # HTTP request type used for `StatusCallback`.
                status_callback_method: nil,
                # An authentication token for the WebSocket server. It is sent as the
                # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
                # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
                # length is 4000 characters. Requires `StreamUrl`.
                stream_auth_token: nil,
                # Indicates the codec for bidirectional streaming RTP payloads. Used only with
                # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
                stream_bidirectional_codec: nil,
                # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
                # `StreamUrl`.
                stream_bidirectional_mode: nil,
                # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
                stream_bidirectional_sampling_rate: nil,
                # Specifies the codec to be used for the streamed audio. When set to `default` or
                # when transcoding is not possible, the codec from the call will be used. Requires
                # `StreamUrl`.
                stream_codec: nil,
                # Establishes the WebSocket connection before the destination is dialed, so no
                # audio is missed while the connection is set up. If the WebSocket connection
                # can't be established, the call is not placed and the request fails with a `422`
                # error. `StreamUrl` is required when this is `true`.
                stream_establish_before_call_originate: nil,
                # Specifies which track should be streamed. Requires `StreamUrl`.
                stream_track: nil,
                # The destination WebSocket address where the call's media stream is delivered,
                # for example `wss://www.example.com/websocket`. When set, a media stream is
                # started on the outbound call. Required when any other `Stream*` parameter is
                # set. Can't be combined with `SuperviseCallSid`.
                stream_url: nil,
                # The call control ID of the existing call to supervise. When provided, the
                # created leg will be added to the specified call in supervising mode. Status
                # callbacks and action callbacks will NOT be sent for the supervising leg.
                supervise_call_sid: nil,
                # The supervising role for the new leg. Determines the audio behavior: barge (hear
                # both sides), whisper (only hear supervisor), monitor (hear both sides but
                # supervisor muted). Default: barge
                supervising_role: nil,
                # The maximum duration of the call in seconds. The minimum value is 30 and the
                # maximum value is 14400 (4 hours). Default is 14400 seconds.
                time_limit: nil,
                # The number of seconds to wait for the called party to answer the call before the
                # call is canceled. The minimum value is 5 and the maximum value is 120. Default
                # is 30 seconds.
                timeout: nil,
                # The phone number of the called party. Phone numbers are formatted with a `+` and
                # country code.
                to: nil,
                # Whether to trim any leading and trailing silence from the recording. Defaults to
                # `trim-silence`.
                trim: nil,
                url: nil,
                # HTTP request type used for `Url`. The default value is inherited from TeXML
                # Application setting.
                url_method: nil
              )
              end

              sig do
                override.returns(
                  {
                    texml: String,
                    application_sid: String,
                    async_amd: T::Boolean,
                    async_amd_status_callback: String,
                    async_amd_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::OrSymbol,
                    caller_id: String,
                    cancel_playback_on_detect_message_end: T::Boolean,
                    cancel_playback_on_machine_detection: T::Boolean,
                    custom_headers:
                      T::Array[
                        Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::CustomHeader
                      ],
                    deepfake_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::OrSymbol,
                    deepfake_detection_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::OrSymbol,
                    deepfake_detection_callback_url: String,
                    detection_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::OrSymbol,
                    fallback_url: String,
                    from: String,
                    machine_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::OrSymbol,
                    machine_detection_beep_max_frequency: Integer,
                    machine_detection_beep_min_frequency: Integer,
                    machine_detection_beep_min_tone_duration: Integer,
                    machine_detection_beep_profile:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::OrSymbol,
                    machine_detection_beep_spectral_confirmation: T::Boolean,
                    machine_detection_beep_spectral_min_purity: Float,
                    machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                    machine_detection_beep_spectral_window: Integer,
                    machine_detection_prompt_end_timeout: Integer,
                    machine_detection_silence_timeout: Integer,
                    machine_detection_speech_end_threshold: Integer,
                    machine_detection_speech_threshold: Integer,
                    machine_detection_timeout: Integer,
                    media_encryption:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::OrSymbol,
                    preferred_codecs: String,
                    record: T::Boolean,
                    recording_channels:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::OrSymbol,
                    recording_redaction: String,
                    recording_status_callback: String,
                    recording_status_callback_event: String,
                    recording_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::OrSymbol,
                    recording_timeout: Integer,
                    recording_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::OrSymbol,
                    send_digits: String,
                    send_recording_url: T::Boolean,
                    sip_auth_password: String,
                    sip_auth_username: String,
                    sip_region:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::OrSymbol,
                    status_callback: String,
                    status_callback_event: String,
                    status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::OrSymbol,
                    stream_auth_token: String,
                    stream_bidirectional_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::OrSymbol,
                    stream_bidirectional_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::OrSymbol,
                    stream_bidirectional_sampling_rate:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::OrInteger,
                    stream_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::OrSymbol,
                    stream_establish_before_call_originate: T::Boolean,
                    stream_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::OrSymbol,
                    stream_url: String,
                    supervise_call_sid: String,
                    supervising_role:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::OrSymbol,
                    time_limit: Integer,
                    timeout: Integer,
                    to: String,
                    trim:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::OrSymbol,
                    url: T.nilable(String),
                    url_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              module AsyncAmdStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::AsyncAmdStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class CustomHeader < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::CustomHeader,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The name of the custom header
                sig { returns(String) }
                attr_accessor :name

                # The value of the custom header
                sig { returns(String) }
                attr_accessor :value

                sig do
                  params(name: String, value: String).returns(T.attached_class)
                end
                def self.new(
                  # The name of the custom header
                  name:,
                  # The value of the custom header
                  value:
                )
                end

                sig { override.returns({ name: String, value: String }) }
                def to_hash
                end
              end

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              module DeepfakeDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              module DeepfakeDetectionCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DeepfakeDetectionCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              module DetectionMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PREMIUM =
                  T.let(
                    :Premium,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::TaggedSymbol
                  )
                REGULAR =
                  T.let(
                    :Regular,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::TaggedSymbol
                  )
                PREMIUM_CALL_SCREENING =
                  T.let(
                    :PremiumCallScreening,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::DetectionMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Enables Answering Machine Detection.
              module MachineDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::TaggedSymbol
                  )
                DISABLE =
                  T.let(
                    :Disable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::TaggedSymbol
                  )
                DETECT_MESSAGE_END =
                  T.let(
                    :DetectMessageEnd,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              module MachineDetectionBeepProfile
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::TaggedSymbol
                  )
                FREQ_ONLY =
                  T.let(
                    :freq_only,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MachineDetectionBeepProfile::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              module MediaEncryption
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DISABLED =
                  T.let(
                    :disabled,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::TaggedSymbol
                  )
                SRTP =
                  T.let(
                    :SRTP,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::TaggedSymbol
                  )
                DTLS =
                  T.let(
                    :DTLS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::MediaEncryption::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The number of channels in the final recording. Defaults to `mono`.
              module RecordingChannels
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONO =
                  T.let(
                    :mono,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::TaggedSymbol
                  )
                DUAL =
                  T.let(
                    :dual,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingChannels::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              module RecordingStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The audio track to record for the call. The default is `both`.
              module RecordingTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND =
                  T.let(
                    :inbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::TaggedSymbol
                  )
                OUTBOUND =
                  T.let(
                    :outbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::TaggedSymbol
                  )
                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::RecordingTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines the SIP region to be used for the call.
              module SipRegion
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                US =
                  T.let(
                    :US,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                  )
                EUROPE =
                  T.let(
                    :Europe,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                  )
                CANADA =
                  T.let(
                    :Canada,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                  )
                AUSTRALIA =
                  T.let(
                    :Australia,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                  )
                MIDDLE_EAST =
                  T.let(
                    :"Middle East",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SipRegion::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `StatusCallback`.
              module StatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              module StreamBidirectionalCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              module StreamBidirectionalMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MP3 =
                  T.let(
                    :mp3,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::TaggedSymbol
                  )
                RTP =
                  T.let(
                    :rtp,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              module StreamBidirectionalSamplingRate
                extend Telnyx::Internal::Type::Enum

                TaggedInteger =
                  T.type_alias do
                    T.all(
                      Integer,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate
                    )
                  end
                OrInteger = T.type_alias { Integer }

                STREAM_BIDIRECTIONAL_SAMPLING_RATE_8000 =
                  T.let(
                    8000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_16000 =
                  T.let(
                    16_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_22050 =
                  T.let(
                    22_050,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_24000 =
                  T.let(
                    24_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_48000 =
                  T.let(
                    48_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamBidirectionalSamplingRate::TaggedInteger
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              module StreamCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )
                DEFAULT =
                  T.let(
                    :default,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies which track should be streamed. Requires `StreamUrl`.
              module StreamTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND_TRACK =
                  T.let(
                    :inbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::TaggedSymbol
                  )
                OUTBOUND_TRACK =
                  T.let(
                    :outbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::TaggedSymbol
                  )
                BOTH_TRACKS =
                  T.let(
                    :both_tracks,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::StreamTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              module SupervisingRole
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BARGE =
                  T.let(
                    :barge,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::TaggedSymbol
                  )
                WHISPER =
                  T.let(
                    :whisper,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::TaggedSymbol
                  )
                MONITOR =
                  T.let(
                    :monitor,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::SupervisingRole::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              module Trim
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TRIM_SILENCE =
                  T.let(
                    :"trim-silence",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::TaggedSymbol
                  )
                DO_NOT_TRIM =
                  T.let(
                    :"do-not-trim",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::Trim::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              module URLMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::WithTeXml::URLMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class ApplicationDefault < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The ID of the TeXML Application that will handle the call, for example
              # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
              # compatibility, but the value is the numeric ID of one of your TeXML Applications
              # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
              # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
              # the XML Request URL configured on this application.
              sig { returns(T.nilable(String)) }
              attr_reader :application_sid

              sig { params(application_sid: String).void }
              attr_writer :application_sid

              # Select whether to perform answering machine detection in the background. By
              # default execution is blocked until Answering Machine Detection is completed.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :async_amd

              sig { params(async_amd: T::Boolean).void }
              attr_writer :async_amd

              # URL destination for Telnyx to send AMD callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :async_amd_status_callback

              sig { params(async_amd_status_callback: String).void }
              attr_writer :async_amd_status_callback

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :async_amd_status_callback_method

              sig do
                params(
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :async_amd_status_callback_method

              # To be used as the caller id name (SIP From Display Name) presented to the
              # destination (`To` number). The string should have a maximum of 128 characters,
              # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
              # ommited, the display name will be the same as the number in the `From` field.
              sig { returns(T.nilable(String)) }
              attr_reader :caller_id

              sig { params(caller_id: String).void }
              attr_writer :caller_id

              # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
              # `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_detect_message_end

              sig do
                params(cancel_playback_on_detect_message_end: T::Boolean).void
              end
              attr_writer :cancel_playback_on_detect_message_end

              # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :cancel_playback_on_machine_detection

              sig do
                params(cancel_playback_on_machine_detection: T::Boolean).void
              end
              attr_writer :cancel_playback_on_machine_detection

              # Custom HTTP headers to be sent with the call. Each header should be an object
              # with 'name' and 'value' properties.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::CustomHeader
                    ]
                  )
                )
              end
              attr_reader :custom_headers

              sig do
                params(
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::CustomHeader::OrHash
                    ]
                ).void
              end
              attr_writer :custom_headers

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection

              sig do
                params(
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :deepfake_detection_callback_method

              sig do
                params(
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :deepfake_detection_callback_method

              # URL destination for Telnyx to send deepfake detection callback events to for the
              # call.
              sig { returns(T.nilable(String)) }
              attr_reader :deepfake_detection_callback_url

              sig { params(deepfake_detection_callback_url: String).void }
              attr_writer :deepfake_detection_callback_url

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::OrSymbol
                  )
                )
              end
              attr_reader :detection_mode

              sig do
                params(
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::OrSymbol
                ).void
              end
              attr_writer :detection_mode

              # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
              # `Url` is not responding.
              sig { returns(T.nilable(String)) }
              attr_reader :fallback_url

              sig { params(fallback_url: String).void }
              attr_writer :fallback_url

              # The phone number of the party that initiated the call. Phone numbers are
              # formatted with a `+` and country code.
              sig { returns(T.nilable(String)) }
              attr_reader :from

              sig { params(from: String).void }
              attr_writer :from

              # Enables Answering Machine Detection.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection

              sig do
                params(
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::OrSymbol
                ).void
              end
              attr_writer :machine_detection

              # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_max_frequency

              sig { params(machine_detection_beep_max_frequency: Integer).void }
              attr_writer :machine_detection_beep_max_frequency

              # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
              # it above 480 excludes North American ringback (440 + 480 Hz), which can
              # otherwise be reported as a beep when the `freq_only` profile is in use. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_frequency

              sig { params(machine_detection_beep_min_frequency: Integer).void }
              attr_writer :machine_detection_beep_min_frequency

              # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
              # rejects brief tones such as call-progress blips. Only used when MachineDetection
              # is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_min_tone_duration

              sig do
                params(machine_detection_beep_min_tone_duration: Integer).void
              end
              attr_writer :machine_detection_beep_min_tone_duration

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::OrSymbol
                  )
                )
              end
              attr_reader :machine_detection_beep_profile

              sig do
                params(
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::OrSymbol
                ).void
              end
              attr_writer :machine_detection_beep_profile

              # When enabled, a candidate beep must pass an additional spectral check before it
              # is reported. Only used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_confirmation

              sig do
                params(
                  machine_detection_beep_spectral_confirmation: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_confirmation

              # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
              # Raising it rejects mixed tones such as ringback, which combines two frequencies.
              # Only used when MachineDetection is enabled.
              sig { returns(T.nilable(Float)) }
              attr_reader :machine_detection_beep_spectral_min_purity

              sig do
                params(machine_detection_beep_spectral_min_purity: Float).void
              end
              attr_writer :machine_detection_beep_spectral_min_purity

              # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
              # used when MachineDetection is enabled.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :machine_detection_beep_spectral_reject_fax_cng

              sig do
                params(
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean
                ).void
              end
              attr_writer :machine_detection_beep_spectral_reject_fax_cng

              # Length of the spectral confirmation window, in milliseconds. Only used when
              # MachineDetection is enabled.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_beep_spectral_window

              sig do
                params(machine_detection_beep_spectral_window: Integer).void
              end
              attr_writer :machine_detection_beep_spectral_window

              # Silence duration threshold after a call screening prompt before ending prompt
              # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_prompt_end_timeout

              sig { params(machine_detection_prompt_end_timeout: Integer).void }
              attr_writer :machine_detection_prompt_end_timeout

              # If initial silence duration is greater than this value, consider it a machine.
              # Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_silence_timeout

              sig { params(machine_detection_silence_timeout: Integer).void }
              attr_writer :machine_detection_silence_timeout

              # Silence duration threshold after a greeting message or voice for it be
              # considered human. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_end_threshold

              sig do
                params(machine_detection_speech_end_threshold: Integer).void
              end
              attr_writer :machine_detection_speech_end_threshold

              # Maximum threshold of a human greeting. If greeting longer than this value,
              # considered machine. Ignored when `premium` detection is used.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_speech_threshold

              sig { params(machine_detection_speech_threshold: Integer).void }
              attr_writer :machine_detection_speech_threshold

              # Maximum timeout threshold in milliseconds for overall detection.
              sig { returns(T.nilable(Integer)) }
              attr_reader :machine_detection_timeout

              sig { params(machine_detection_timeout: Integer).void }
              attr_writer :machine_detection_timeout

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::OrSymbol
                  )
                )
              end
              attr_reader :media_encryption

              sig do
                params(
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::OrSymbol
                ).void
              end
              attr_writer :media_encryption

              # The list of comma-separated codecs to be offered on a call.
              sig { returns(T.nilable(String)) }
              attr_reader :preferred_codecs

              sig { params(preferred_codecs: String).void }
              attr_writer :preferred_codecs

              # Whether to record the entire participant's call leg. Defaults to `false`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :record

              sig { params(record: T::Boolean).void }
              attr_writer :record

              # The number of channels in the final recording. Defaults to `mono`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::OrSymbol
                  )
                )
              end
              attr_reader :recording_channels

              sig do
                params(
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::OrSymbol
                ).void
              end
              attr_writer :recording_channels

              # Silences spoken details of the given kinds in the recording: one or more of
              # `pci` (card number, expiry date, security code), `pii` (personal details such as
              # names, phone numbers, addresses and other identifying numbers) and `phi` (health
              # details such as medications, doses and conditions), separated by commas, for
              # example `pci,pii`. Redaction works on English speech only. Redacted recordings
              # are charged at the Deepgram speech-to-text rate.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_redaction

              sig { params(recording_redaction: String).void }
              attr_writer :recording_redaction

              # The URL the recording callbacks will be sent to.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback

              sig { params(recording_status_callback: String).void }
              attr_writer :recording_status_callback

              # The changes to the recording's state that should generate a call to
              # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
              # Separate multiple values with a space. Defaults to `completed`.
              sig { returns(T.nilable(String)) }
              attr_reader :recording_status_callback_event

              sig { params(recording_status_callback_event: String).void }
              attr_writer :recording_status_callback_event

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :recording_status_callback_method

              sig do
                params(
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :recording_status_callback_method

              # The number of seconds that Telnyx will wait for the recording to be stopped if
              # silence is detected. The timer only starts when the speech is detected. Please
              # note that the transcription is used to detect silence and the related charge
              # will be applied. The minimum value is 0. The default value is 0 (infinite)
              sig { returns(T.nilable(Integer)) }
              attr_reader :recording_timeout

              sig { params(recording_timeout: Integer).void }
              attr_writer :recording_timeout

              # The audio track to record for the call. The default is `both`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::OrSymbol
                  )
                )
              end
              attr_reader :recording_track

              sig do
                params(
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::OrSymbol
                ).void
              end
              attr_writer :recording_track

              # DTMF digits to send automatically after the called party answers, e.g. to reach
              # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
              # `W` (1s pause), `*`, `#`. Maximum 64 characters.
              sig { returns(T.nilable(String)) }
              attr_reader :send_digits

              sig { params(send_digits: String).void }
              attr_writer :send_digits

              # Whether to send RecordingUrl in webhooks.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :send_recording_url

              sig { params(send_recording_url: T::Boolean).void }
              attr_writer :send_recording_url

              # The password to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_password

              sig { params(sip_auth_password: String).void }
              attr_writer :sip_auth_password

              # The username to use for SIP authentication.
              sig { returns(T.nilable(String)) }
              attr_reader :sip_auth_username

              sig { params(sip_auth_username: String).void }
              attr_writer :sip_auth_username

              # Defines the SIP region to be used for the call.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::OrSymbol
                  )
                )
              end
              attr_reader :sip_region

              sig do
                params(
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::OrSymbol
                ).void
              end
              attr_writer :sip_region

              # URL destination for Telnyx to send status callback events to for the call.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback

              sig { params(status_callback: String).void }
              attr_writer :status_callback

              # The call events for which Telnyx should send a webhook. Multiple events can be
              # defined when separated by a space.
              sig { returns(T.nilable(String)) }
              attr_reader :status_callback_event

              sig { params(status_callback_event: String).void }
              attr_writer :status_callback_event

              # HTTP request type used for `StatusCallback`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::OrSymbol
                  )
                )
              end
              attr_reader :status_callback_method

              sig do
                params(
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::OrSymbol
                ).void
              end
              attr_writer :status_callback_method

              # An authentication token for the WebSocket server. It is sent as the
              # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
              # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
              # length is 4000 characters. Requires `StreamUrl`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_auth_token

              sig { params(stream_auth_token: String).void }
              attr_writer :stream_auth_token

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_codec

              sig do
                params(
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_codec

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::OrSymbol
                  )
                )
              end
              attr_reader :stream_bidirectional_mode

              sig do
                params(
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::OrSymbol
                ).void
              end
              attr_writer :stream_bidirectional_mode

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::OrInteger
                  )
                )
              end
              attr_reader :stream_bidirectional_sampling_rate

              sig do
                params(
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::OrInteger
                ).void
              end
              attr_writer :stream_bidirectional_sampling_rate

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::OrSymbol
                  )
                )
              end
              attr_reader :stream_codec

              sig do
                params(
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::OrSymbol
                ).void
              end
              attr_writer :stream_codec

              # Establishes the WebSocket connection before the destination is dialed, so no
              # audio is missed while the connection is set up. If the WebSocket connection
              # can't be established, the call is not placed and the request fails with a `422`
              # error. `StreamUrl` is required when this is `true`.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :stream_establish_before_call_originate

              sig do
                params(stream_establish_before_call_originate: T::Boolean).void
              end
              attr_writer :stream_establish_before_call_originate

              # Specifies which track should be streamed. Requires `StreamUrl`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::OrSymbol
                  )
                )
              end
              attr_reader :stream_track

              sig do
                params(
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::OrSymbol
                ).void
              end
              attr_writer :stream_track

              # The destination WebSocket address where the call's media stream is delivered,
              # for example `wss://www.example.com/websocket`. When set, a media stream is
              # started on the outbound call. Required when any other `Stream*` parameter is
              # set. Can't be combined with `SuperviseCallSid`.
              sig { returns(T.nilable(String)) }
              attr_reader :stream_url

              sig { params(stream_url: String).void }
              attr_writer :stream_url

              # The call control ID of the existing call to supervise. When provided, the
              # created leg will be added to the specified call in supervising mode. Status
              # callbacks and action callbacks will NOT be sent for the supervising leg.
              sig { returns(T.nilable(String)) }
              attr_reader :supervise_call_sid

              sig { params(supervise_call_sid: String).void }
              attr_writer :supervise_call_sid

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::OrSymbol
                  )
                )
              end
              attr_reader :supervising_role

              sig do
                params(
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::OrSymbol
                ).void
              end
              attr_writer :supervising_role

              sig { returns(T.nilable(String)) }
              attr_accessor :texml

              # The maximum duration of the call in seconds. The minimum value is 30 and the
              # maximum value is 14400 (4 hours). Default is 14400 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :time_limit

              sig { params(time_limit: Integer).void }
              attr_writer :time_limit

              # The number of seconds to wait for the called party to answer the call before the
              # call is canceled. The minimum value is 5 and the maximum value is 120. Default
              # is 30 seconds.
              sig { returns(T.nilable(Integer)) }
              attr_reader :timeout

              sig { params(timeout: Integer).void }
              attr_writer :timeout

              # The phone number of the called party. Phone numbers are formatted with a `+` and
              # country code.
              sig { returns(T.nilable(String)) }
              attr_reader :to

              sig { params(to: String).void }
              attr_writer :to

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::OrSymbol
                  )
                )
              end
              attr_reader :trim

              sig do
                params(
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::OrSymbol
                ).void
              end
              attr_writer :trim

              sig { returns(T.nilable(String)) }
              attr_accessor :url

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              sig do
                returns(
                  T.nilable(
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::OrSymbol
                  )
                )
              end
              attr_reader :url_method

              sig do
                params(
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::OrSymbol
                ).void
              end
              attr_writer :url_method

              sig do
                params(
                  application_sid: String,
                  async_amd: T::Boolean,
                  async_amd_status_callback: String,
                  async_amd_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::OrSymbol,
                  caller_id: String,
                  cancel_playback_on_detect_message_end: T::Boolean,
                  cancel_playback_on_machine_detection: T::Boolean,
                  custom_headers:
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::CustomHeader::OrHash
                    ],
                  deepfake_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::OrSymbol,
                  deepfake_detection_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::OrSymbol,
                  deepfake_detection_callback_url: String,
                  detection_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::OrSymbol,
                  fallback_url: String,
                  from: String,
                  machine_detection:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::OrSymbol,
                  machine_detection_beep_max_frequency: Integer,
                  machine_detection_beep_min_frequency: Integer,
                  machine_detection_beep_min_tone_duration: Integer,
                  machine_detection_beep_profile:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::OrSymbol,
                  machine_detection_beep_spectral_confirmation: T::Boolean,
                  machine_detection_beep_spectral_min_purity: Float,
                  machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                  machine_detection_beep_spectral_window: Integer,
                  machine_detection_prompt_end_timeout: Integer,
                  machine_detection_silence_timeout: Integer,
                  machine_detection_speech_end_threshold: Integer,
                  machine_detection_speech_threshold: Integer,
                  machine_detection_timeout: Integer,
                  media_encryption:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::OrSymbol,
                  preferred_codecs: String,
                  record: T::Boolean,
                  recording_channels:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::OrSymbol,
                  recording_redaction: String,
                  recording_status_callback: String,
                  recording_status_callback_event: String,
                  recording_status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::OrSymbol,
                  recording_timeout: Integer,
                  recording_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::OrSymbol,
                  send_digits: String,
                  send_recording_url: T::Boolean,
                  sip_auth_password: String,
                  sip_auth_username: String,
                  sip_region:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::OrSymbol,
                  status_callback: String,
                  status_callback_event: String,
                  status_callback_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::OrSymbol,
                  stream_auth_token: String,
                  stream_bidirectional_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::OrSymbol,
                  stream_bidirectional_mode:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::OrSymbol,
                  stream_bidirectional_sampling_rate:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::OrInteger,
                  stream_codec:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::OrSymbol,
                  stream_establish_before_call_originate: T::Boolean,
                  stream_track:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::OrSymbol,
                  stream_url: String,
                  supervise_call_sid: String,
                  supervising_role:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::OrSymbol,
                  texml: T.nilable(String),
                  time_limit: Integer,
                  timeout: Integer,
                  to: String,
                  trim:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::OrSymbol,
                  url: T.nilable(String),
                  url_method:
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The ID of the TeXML Application that will handle the call, for example
                # `1293384261075731499`. The `ApplicationSid` name is kept for Twilio API
                # compatibility, but the value is the numeric ID of one of your TeXML Applications
                # (see the TeXML Applications API or the Mission Control Portal), not a Twilio
                # `AP...` SID. If `Url` and `Texml` are omitted, Telnyx fetches instructions from
                # the XML Request URL configured on this application.
                application_sid: nil,
                # Select whether to perform answering machine detection in the background. By
                # default execution is blocked until Answering Machine Detection is completed.
                async_amd: nil,
                # URL destination for Telnyx to send AMD callback events to for the call.
                async_amd_status_callback: nil,
                # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
                # inherited from TeXML Application setting.
                async_amd_status_callback_method: nil,
                # To be used as the caller id name (SIP From Display Name) presented to the
                # destination (`To` number). The string should have a maximum of 128 characters,
                # containing only letters, numbers, spaces, and `-_~!.+` special characters. If
                # ommited, the display name will be the same as the number in the `From` field.
                caller_id: nil,
                # Whether to cancel ongoing playback on `greeting ended` detection. Defaults to
                # `true`.
                cancel_playback_on_detect_message_end: nil,
                # Whether to cancel ongoing playback on `machine` detection. Defaults to `true`.
                cancel_playback_on_machine_detection: nil,
                # Custom HTTP headers to be sent with the call. Each header should be an object
                # with 'name' and 'value' properties.
                custom_headers: nil,
                # Enables Deepfake Detection on the dialed call. When enabled, audio from the
                # remote party is analyzed to determine whether the voice is AI-generated. Results
                # are delivered asynchronously via a callback.
                deepfake_detection: nil,
                # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
                deepfake_detection_callback_method: nil,
                # URL destination for Telnyx to send deepfake detection callback events to for the
                # call.
                deepfake_detection_callback_url: nil,
                # Allows you to choose between Regular, Premium, and PremiumCallScreening
                # detections. See
                # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
                detection_mode: nil,
                # A failover URL for which Telnyx will retrieve the TeXML call instructions if the
                # `Url` is not responding.
                fallback_url: nil,
                # The phone number of the party that initiated the call. Phone numbers are
                # formatted with a `+` and country code.
                from: nil,
                # Enables Answering Machine Detection.
                machine_detection: nil,
                # Highest frequency, in Hz, that a tone can reach and still be treated as a beep.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_max_frequency: nil,
                # Lowest frequency, in Hz, that a tone must reach to be treated as a beep. Raising
                # it above 480 excludes North American ringback (440 + 480 Hz), which can
                # otherwise be reported as a beep when the `freq_only` profile is in use. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_min_frequency: nil,
                # Shortest tone, in milliseconds, that can be treated as a beep. Raising it
                # rejects brief tones such as call-progress blips. Only used when MachineDetection
                # is enabled.
                machine_detection_beep_min_tone_duration: nil,
                # Selects which detectors must validate a beep. `both` requires the amplitude and
                # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
                # beeps whose volume is too unsteady for the default profile. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_profile: nil,
                # When enabled, a candidate beep must pass an additional spectral check before it
                # is reported. Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_confirmation: nil,
                # Minimum spectral purity, from 0 to 1, for a tone to be treated as a beep.
                # Raising it rejects mixed tones such as ringback, which combines two frequencies.
                # Only used when MachineDetection is enabled.
                machine_detection_beep_spectral_min_purity: nil,
                # When enabled, the fax CNG tone is rejected rather than reported as a beep. Only
                # used when MachineDetection is enabled.
                machine_detection_beep_spectral_reject_fax_cng: nil,
                # Length of the spectral confirmation window, in milliseconds. Only used when
                # MachineDetection is enabled.
                machine_detection_beep_spectral_window: nil,
                # Silence duration threshold after a call screening prompt before ending prompt
                # detection, in milliseconds. Used when `DetectionMode` is `PremiumCallScreening`.
                machine_detection_prompt_end_timeout: nil,
                # If initial silence duration is greater than this value, consider it a machine.
                # Ignored when `premium` detection is used.
                machine_detection_silence_timeout: nil,
                # Silence duration threshold after a greeting message or voice for it be
                # considered human. Ignored when `premium` detection is used.
                machine_detection_speech_end_threshold: nil,
                # Maximum threshold of a human greeting. If greeting longer than this value,
                # considered machine. Ignored when `premium` detection is used.
                machine_detection_speech_threshold: nil,
                # Maximum timeout threshold in milliseconds for overall detection.
                machine_detection_timeout: nil,
                # Defines whether media should be encrypted on the call. When set to `SRTP`, the
                # call will use Secure Real-time Transport Protocol for media encryption. When set
                # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
                # destinations.
                media_encryption: nil,
                # The list of comma-separated codecs to be offered on a call.
                preferred_codecs: nil,
                # Whether to record the entire participant's call leg. Defaults to `false`.
                record: nil,
                # The number of channels in the final recording. Defaults to `mono`.
                recording_channels: nil,
                # Silences spoken details of the given kinds in the recording: one or more of
                # `pci` (card number, expiry date, security code), `pii` (personal details such as
                # names, phone numbers, addresses and other identifying numbers) and `phi` (health
                # details such as medications, doses and conditions), separated by commas, for
                # example `pci,pii`. Redaction works on English speech only. Redacted recordings
                # are charged at the Deepgram speech-to-text rate.
                recording_redaction: nil,
                # The URL the recording callbacks will be sent to.
                recording_status_callback: nil,
                # The changes to the recording's state that should generate a call to
                # `RecoridngStatusCallback`. Can be: `in-progress`, `completed` and `absent`.
                # Separate multiple values with a space. Defaults to `completed`.
                recording_status_callback_event: nil,
                # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
                recording_status_callback_method: nil,
                # The number of seconds that Telnyx will wait for the recording to be stopped if
                # silence is detected. The timer only starts when the speech is detected. Please
                # note that the transcription is used to detect silence and the related charge
                # will be applied. The minimum value is 0. The default value is 0 (infinite)
                recording_timeout: nil,
                # The audio track to record for the call. The default is `both`.
                recording_track: nil,
                # DTMF digits to send automatically after the called party answers, e.g. to reach
                # an extension behind an IVR. Allowed characters: `0-9`, `A-D`, `w` (0.5s pause),
                # `W` (1s pause), `*`, `#`. Maximum 64 characters.
                send_digits: nil,
                # Whether to send RecordingUrl in webhooks.
                send_recording_url: nil,
                # The password to use for SIP authentication.
                sip_auth_password: nil,
                # The username to use for SIP authentication.
                sip_auth_username: nil,
                # Defines the SIP region to be used for the call.
                sip_region: nil,
                # URL destination for Telnyx to send status callback events to for the call.
                status_callback: nil,
                # The call events for which Telnyx should send a webhook. Multiple events can be
                # defined when separated by a space.
                status_callback_event: nil,
                # HTTP request type used for `StatusCallback`.
                status_callback_method: nil,
                # An authentication token for the WebSocket server. It is sent as the
                # `x-telnyx-streaming-auth-token` header of the WebSocket handshake and repeated
                # as `connected.x-telnyx-streaming-auth-token` in the `connected` event. Maximum
                # length is 4000 characters. Requires `StreamUrl`.
                stream_auth_token: nil,
                # Indicates the codec for bidirectional streaming RTP payloads. Used only with
                # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
                stream_bidirectional_codec: nil,
                # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
                # `StreamUrl`.
                stream_bidirectional_mode: nil,
                # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
                stream_bidirectional_sampling_rate: nil,
                # Specifies the codec to be used for the streamed audio. When set to `default` or
                # when transcoding is not possible, the codec from the call will be used. Requires
                # `StreamUrl`.
                stream_codec: nil,
                # Establishes the WebSocket connection before the destination is dialed, so no
                # audio is missed while the connection is set up. If the WebSocket connection
                # can't be established, the call is not placed and the request fails with a `422`
                # error. `StreamUrl` is required when this is `true`.
                stream_establish_before_call_originate: nil,
                # Specifies which track should be streamed. Requires `StreamUrl`.
                stream_track: nil,
                # The destination WebSocket address where the call's media stream is delivered,
                # for example `wss://www.example.com/websocket`. When set, a media stream is
                # started on the outbound call. Required when any other `Stream*` parameter is
                # set. Can't be combined with `SuperviseCallSid`.
                stream_url: nil,
                # The call control ID of the existing call to supervise. When provided, the
                # created leg will be added to the specified call in supervising mode. Status
                # callbacks and action callbacks will NOT be sent for the supervising leg.
                supervise_call_sid: nil,
                # The supervising role for the new leg. Determines the audio behavior: barge (hear
                # both sides), whisper (only hear supervisor), monitor (hear both sides but
                # supervisor muted). Default: barge
                supervising_role: nil,
                texml: nil,
                # The maximum duration of the call in seconds. The minimum value is 30 and the
                # maximum value is 14400 (4 hours). Default is 14400 seconds.
                time_limit: nil,
                # The number of seconds to wait for the called party to answer the call before the
                # call is canceled. The minimum value is 5 and the maximum value is 120. Default
                # is 30 seconds.
                timeout: nil,
                # The phone number of the called party. Phone numbers are formatted with a `+` and
                # country code.
                to: nil,
                # Whether to trim any leading and trailing silence from the recording. Defaults to
                # `trim-silence`.
                trim: nil,
                url: nil,
                # HTTP request type used for `Url`. The default value is inherited from TeXML
                # Application setting.
                url_method: nil
              )
              end

              sig do
                override.returns(
                  {
                    application_sid: String,
                    async_amd: T::Boolean,
                    async_amd_status_callback: String,
                    async_amd_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::OrSymbol,
                    caller_id: String,
                    cancel_playback_on_detect_message_end: T::Boolean,
                    cancel_playback_on_machine_detection: T::Boolean,
                    custom_headers:
                      T::Array[
                        Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::CustomHeader
                      ],
                    deepfake_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::OrSymbol,
                    deepfake_detection_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::OrSymbol,
                    deepfake_detection_callback_url: String,
                    detection_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::OrSymbol,
                    fallback_url: String,
                    from: String,
                    machine_detection:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::OrSymbol,
                    machine_detection_beep_max_frequency: Integer,
                    machine_detection_beep_min_frequency: Integer,
                    machine_detection_beep_min_tone_duration: Integer,
                    machine_detection_beep_profile:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::OrSymbol,
                    machine_detection_beep_spectral_confirmation: T::Boolean,
                    machine_detection_beep_spectral_min_purity: Float,
                    machine_detection_beep_spectral_reject_fax_cng: T::Boolean,
                    machine_detection_beep_spectral_window: Integer,
                    machine_detection_prompt_end_timeout: Integer,
                    machine_detection_silence_timeout: Integer,
                    machine_detection_speech_end_threshold: Integer,
                    machine_detection_speech_threshold: Integer,
                    machine_detection_timeout: Integer,
                    media_encryption:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::OrSymbol,
                    preferred_codecs: String,
                    record: T::Boolean,
                    recording_channels:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::OrSymbol,
                    recording_redaction: String,
                    recording_status_callback: String,
                    recording_status_callback_event: String,
                    recording_status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::OrSymbol,
                    recording_timeout: Integer,
                    recording_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::OrSymbol,
                    send_digits: String,
                    send_recording_url: T::Boolean,
                    sip_auth_password: String,
                    sip_auth_username: String,
                    sip_region:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::OrSymbol,
                    status_callback: String,
                    status_callback_event: String,
                    status_callback_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::OrSymbol,
                    stream_auth_token: String,
                    stream_bidirectional_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::OrSymbol,
                    stream_bidirectional_mode:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::OrSymbol,
                    stream_bidirectional_sampling_rate:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::OrInteger,
                    stream_codec:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::OrSymbol,
                    stream_establish_before_call_originate: T::Boolean,
                    stream_track:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::OrSymbol,
                    stream_url: String,
                    supervise_call_sid: String,
                    supervising_role:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::OrSymbol,
                    texml: T.nilable(String),
                    time_limit: Integer,
                    timeout: Integer,
                    to: String,
                    trim:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::OrSymbol,
                    url: T.nilable(String),
                    url_method:
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # HTTP request type used for `AsyncAmdStatusCallback`. The default value is
              # inherited from TeXML Application setting.
              module AsyncAmdStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::AsyncAmdStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class CustomHeader < Telnyx::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::CustomHeader,
                      Telnyx::Internal::AnyHash
                    )
                  end

                # The name of the custom header
                sig { returns(String) }
                attr_accessor :name

                # The value of the custom header
                sig { returns(String) }
                attr_accessor :value

                sig do
                  params(name: String, value: String).returns(T.attached_class)
                end
                def self.new(
                  # The name of the custom header
                  name:,
                  # The value of the custom header
                  value:
                )
                end

                sig { override.returns({ name: String, value: String }) }
                def to_hash
                end
              end

              # Enables Deepfake Detection on the dialed call. When enabled, audio from the
              # remote party is analyzed to determine whether the voice is AI-generated. Results
              # are delivered asynchronously via a callback.
              module DeepfakeDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `DeepfakeDetectionCallbackUrl`.
              module DeepfakeDetectionCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DeepfakeDetectionCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Allows you to choose between Regular, Premium, and PremiumCallScreening
              # detections. See
              # https://developers.telnyx.com/docs/voice/programmable-voice/answering-machine-detection
              module DetectionMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PREMIUM =
                  T.let(
                    :Premium,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::TaggedSymbol
                  )
                REGULAR =
                  T.let(
                    :Regular,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::TaggedSymbol
                  )
                PREMIUM_CALL_SCREENING =
                  T.let(
                    :PremiumCallScreening,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::DetectionMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Enables Answering Machine Detection.
              module MachineDetection
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ENABLE =
                  T.let(
                    :Enable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::TaggedSymbol
                  )
                DISABLE =
                  T.let(
                    :Disable,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::TaggedSymbol
                  )
                DETECT_MESSAGE_END =
                  T.let(
                    :DetectMessageEnd,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetection::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Selects which detectors must validate a beep. `both` requires the amplitude and
              # frequency detectors to agree. `freq_only` uses the frequency detector alone, for
              # beeps whose volume is too unsteady for the default profile. Only used when
              # MachineDetection is enabled.
              module MachineDetectionBeepProfile
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::TaggedSymbol
                  )
                FREQ_ONLY =
                  T.let(
                    :freq_only,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MachineDetectionBeepProfile::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines whether media should be encrypted on the call. When set to `SRTP`, the
              # call will use Secure Real-time Transport Protocol for media encryption. When set
              # to `DTLS`, the call will use DTLS for media encryption. Only supported for SIP
              # destinations.
              module MediaEncryption
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DISABLED =
                  T.let(
                    :disabled,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::TaggedSymbol
                  )
                SRTP =
                  T.let(
                    :SRTP,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::TaggedSymbol
                  )
                DTLS =
                  T.let(
                    :DTLS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::MediaEncryption::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The number of channels in the final recording. Defaults to `mono`.
              module RecordingChannels
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONO =
                  T.let(
                    :mono,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::TaggedSymbol
                  )
                DUAL =
                  T.let(
                    :dual,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingChannels::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `RecordingStatusCallback`. Defaults to `POST`.
              module RecordingStatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingStatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The audio track to record for the call. The default is `both`.
              module RecordingTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND =
                  T.let(
                    :inbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::TaggedSymbol
                  )
                OUTBOUND =
                  T.let(
                    :outbound,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::TaggedSymbol
                  )
                BOTH =
                  T.let(
                    :both,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::RecordingTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Defines the SIP region to be used for the call.
              module SipRegion
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                US =
                  T.let(
                    :US,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                  )
                EUROPE =
                  T.let(
                    :Europe,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                  )
                CANADA =
                  T.let(
                    :Canada,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                  )
                AUSTRALIA =
                  T.let(
                    :Australia,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                  )
                MIDDLE_EAST =
                  T.let(
                    :"Middle East",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SipRegion::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `StatusCallback`.
              module StatusCallbackMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StatusCallbackMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates the codec for bidirectional streaming RTP payloads. Used only with
              # `StreamBidirectionalMode=rtp`. Case sensitive. Requires `StreamUrl`.
              module StreamBidirectionalCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Configures the method of bidirectional streaming: `mp3` or `rtp`. Requires
              # `StreamUrl`.
              module StreamBidirectionalMode
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MP3 =
                  T.let(
                    :mp3,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::TaggedSymbol
                  )
                RTP =
                  T.let(
                    :rtp,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Audio sampling rate for bidirectional streaming, in Hz. Requires `StreamUrl`.
              module StreamBidirectionalSamplingRate
                extend Telnyx::Internal::Type::Enum

                TaggedInteger =
                  T.type_alias do
                    T.all(
                      Integer,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate
                    )
                  end
                OrInteger = T.type_alias { Integer }

                STREAM_BIDIRECTIONAL_SAMPLING_RATE_8000 =
                  T.let(
                    8000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_16000 =
                  T.let(
                    16_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_22050 =
                  T.let(
                    22_050,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_24000 =
                  T.let(
                    24_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                  )
                STREAM_BIDIRECTIONAL_SAMPLING_RATE_48000 =
                  T.let(
                    48_000,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamBidirectionalSamplingRate::TaggedInteger
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies the codec to be used for the streamed audio. When set to `default` or
              # when transcoding is not possible, the codec from the call will be used. Requires
              # `StreamUrl`.
              module StreamCodec
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                PCMU =
                  T.let(
                    :PCMU,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                PCMA =
                  T.let(
                    :PCMA,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                G722 =
                  T.let(
                    :G722,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                OPUS =
                  T.let(
                    :OPUS,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                AMR_WB =
                  T.let(
                    :"AMR-WB",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                L16 =
                  T.let(
                    :L16,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )
                DEFAULT =
                  T.let(
                    :default,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamCodec::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Specifies which track should be streamed. Requires `StreamUrl`.
              module StreamTrack
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INBOUND_TRACK =
                  T.let(
                    :inbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::TaggedSymbol
                  )
                OUTBOUND_TRACK =
                  T.let(
                    :outbound_track,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::TaggedSymbol
                  )
                BOTH_TRACKS =
                  T.let(
                    :both_tracks,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::StreamTrack::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The supervising role for the new leg. Determines the audio behavior: barge (hear
              # both sides), whisper (only hear supervisor), monitor (hear both sides but
              # supervisor muted). Default: barge
              module SupervisingRole
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BARGE =
                  T.let(
                    :barge,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::TaggedSymbol
                  )
                WHISPER =
                  T.let(
                    :whisper,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::TaggedSymbol
                  )
                MONITOR =
                  T.let(
                    :monitor,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::SupervisingRole::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Whether to trim any leading and trailing silence from the recording. Defaults to
              # `trim-silence`.
              module Trim
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TRIM_SILENCE =
                  T.let(
                    :"trim-silence",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::TaggedSymbol
                  )
                DO_NOT_TRIM =
                  T.let(
                    :"do-not-trim",
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::Trim::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # HTTP request type used for `Url`. The default value is inherited from TeXML
              # Application setting.
              module URLMethod
                extend Telnyx::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                GET =
                  T.let(
                    :GET,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::TaggedSymbol
                  )
                POST =
                  T.let(
                    :POST,
                    Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Telnyx::Texml::Accounts::CallCallsParams::Body::ApplicationDefault::URLMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            sig do
              override.returns(
                T::Array[
                  Telnyx::Texml::Accounts::CallCallsParams::Body::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end
      end
    end
  end
end
