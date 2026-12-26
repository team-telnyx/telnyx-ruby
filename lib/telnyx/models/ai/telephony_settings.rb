# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      class TelephonySettings < Telnyx::Internal::Type::BaseModel
        # @!attribute conversation_ended_full_history
        #   When enabled, the `messages` array of the `call.conversation.ended` webhook
        #   contains the full conversation history in order: user and assistant turns,
        #   assistant tool calls (`tool_calls`), tool results (`role: tool` with
        #   `tool_call_id`), and informational `system` and `developer` entries. The
        #   assistant's instructions are never included. When disabled, `messages` contains
        #   only user and assistant text turns.
        #
        #   @return [Boolean, nil]
        optional :conversation_ended_full_history, Telnyx::Internal::Type::Boolean

        # @!attribute default_texml_app_id
        #   Default Texml App used for voice calls with your assistant. This will be created
        #   automatically on assistant creation.
        #
        #   @return [String, nil]
        optional :default_texml_app_id, String

        # @!attribute disable_dtmf
        #   Disable inbound DTMF for the entire call. Must be set to true if a 'pay' tool is
        #   configured anywhere on the assistant — on the main tool array or on any workflow
        #   node — enforced at write time.
        #
        #   @return [Boolean, nil]
        optional :disable_dtmf, Telnyx::Internal::Type::Boolean

        # @!attribute fallback_destination
        #   Destination number or SIP URI to transfer the caller to when the AI conversation
        #   ends abnormally, for example because of an assistant-side error, so the caller
        #   is not left in dead air. This only fires for abnormal ends: it does not fire
        #   when the conversation ends on purpose (the caller hung up, the assistant
        #   completed normally, the caller hung up after a relay handoff, or voicemail was
        #   detected), and it does not fire when the assistant already transferred or
        #   bridged the call.
        #
        #   @return [String, nil]
        optional :fallback_destination, String

        # @!attribute greeting_delay_ms
        #   Milliseconds to wait after an inbound call is answered before the assistant
        #   starts and speaks its greeting. Increase it if the beginning of the greeting is
        #   cut off on some connections (for example, WebRTC calls). When unset (`null`),
        #   the platform default of 250 ms is used. Set to `0` to start without a delay.
        #   Maximum 2000.
        #
        #   @return [Integer, nil]
        optional :greeting_delay_ms, Integer, nil?: true

        # @!attribute noise_suppression
        #   The noise suppression engine to use. 'aicoustics' is STT-optimized and
        #   recommended for AI assistants (configure through noise_suppression_config). Use
        #   'disabled' to turn off noise suppression.
        #
        #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppression, nil]
        optional :noise_suppression, enum: -> { Telnyx::AI::TelephonySettings::NoiseSuppression }

        # @!attribute noise_suppression_config
        #   Configuration for noise suppression. Applicable fields depend on the engine:
        #   'attenuation_limit' and 'mode' only when noise_suppression is 'deepfilternet';
        #   'family', 'size' and 'enhancement_level' only when noise_suppression is
        #   'aicoustics'.
        #
        #   @return [Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig, nil]
        optional :noise_suppression_config, -> { Telnyx::AI::TelephonySettings::NoiseSuppressionConfig }

        # @!attribute recording_settings
        #   Configuration for call recording format and channel settings.
        #
        #   @return [Telnyx::Models::AI::TelephonySettings::RecordingSettings, nil]
        optional :recording_settings, -> { Telnyx::AI::TelephonySettings::RecordingSettings }

        # @!attribute send_conversation_message_events
        #   Whether the assistant sends a
        #   [`call.conversation.messages_added`](/api-reference/callbacks/call-conversation-messages-added)
        #   webhook carrying only the messages added since the previous one, once per
        #   conversation turn. A lighter alternative to `send_message_history_updates`,
        #   which sends the full history each time. On TeXML the event is delivered as a
        #   callback with `CallStatus=conversation_messages_added` to the
        #   `conversationMessagesCallback` URL of `<AIAssistant>`, otherwise to the call's
        #   `StatusCallback` and every `StatusCallbacks` URL. Only sent when the assistant's
        #   data retention is enabled: the messages are reported as they are stored.
        #
        #   @return [Boolean, nil]
        optional :send_conversation_message_events, Telnyx::Internal::Type::Boolean

        # @!attribute send_message_history_updates
        #   Whether the assistant sends a `call.ai_gather.message_history_updated` webhook
        #   with the full message history every time the conversation history changes. Leave
        #   unset to inherit the `send_message_history_updates` value from the
        #   `ai_assistant_start` or `gather_using_ai` command that started the conversation.
        #   Setting it here is authoritative: `true` turns the webhooks on even when the
        #   start command did not request them, and `false` turns them off even when it did.
        #   Messages exchanged during a private warm transfer acceptance phase are never
        #   included. On TeXML the update is delivered as a callback with
        #   `CallStatus=message_history_updated` and the history in `MessageHistory`, to the
        #   `conversationMessagesCallback` URL of `<AIAssistant>`, otherwise to the call's
        #   `StatusCallback` and every `StatusCallbacks` URL.
        #
        #   @return [Boolean, nil]
        optional :send_message_history_updates, Telnyx::Internal::Type::Boolean

        # @!attribute supports_unauthenticated_web_calls
        #   When enabled, allows users to interact with your AI assistant directly from your
        #   website without requiring authentication. This is required for FE widgets that
        #   work with assistants that have telephony enabled.
        #
        #   @return [Boolean, nil]
        optional :supports_unauthenticated_web_calls, Telnyx::Internal::Type::Boolean

        # @!attribute time_limit_secs
        #   Maximum duration in seconds for the AI assistant to participate on the call.
        #   When this limit is reached the assistant will be stopped. Stopping the assistant
        #   does not itself hang up the call, and what happens next depends on how the
        #   assistant is running. On Call Control (ai_assistant_start) the call leg stays
        #   connected and continues to be billed until it is hung up (for example with the
        #   Hangup call command) or until the call ends for another reason. On TeXML, the
        #   assistant's `<Connect><AIAssistant>` instruction ends; in the default TeXML
        #   setup for assistants no instructions follow it, so the call is hung up. Your
        #   application receives a call.conversation.ended webhook when the assistant stops.
        #   This limit does not apply to portions of a call without an active assistant (for
        #   instance, a call transferred to a human representative).
        #
        #   @return [Integer, nil]
        optional :time_limit_secs, Integer

        # @!attribute user_idle_reply_secs
        #   Duration in seconds of end user silence before the assistant checks in on the
        #   user. When this limit is reached the assistant will prompt the user to respond.
        #   This is distinct from user_idle_timeout_secs which stops the assistant entirely.
        #
        #   @return [Integer, nil]
        optional :user_idle_reply_secs, Integer

        # @!attribute user_idle_timeout_secs
        #   Maximum duration in seconds of end user silence on the call. When this limit is
        #   reached the assistant will be stopped. Stopping the assistant does not itself
        #   hang up the call, and what happens next depends on how the assistant is running.
        #   On Call Control (ai_assistant_start) the call leg stays connected and continues
        #   to be billed until it is hung up (for example with the Hangup call command) or
        #   until the call ends for another reason. On TeXML, the assistant's
        #   `<Connect><AIAssistant>` instruction ends; in the default TeXML setup for
        #   assistants no instructions follow it, so the call is hung up. Your application
        #   receives a call.conversation.ended webhook when the assistant stops. This limit
        #   does not apply to portions of a call without an active assistant (for instance,
        #   a call transferred to a human representative).
        #
        #   @return [Integer, nil]
        optional :user_idle_timeout_secs, Integer

        # @!attribute voicemail_detection
        #   Configuration for voicemail detection (AMD - Answering Machine Detection) on
        #   outgoing calls. These settings only apply if AMD is enabled on the Dial command.
        #   See
        #   [TeXML Dial documentation](https://developers.telnyx.com/api-reference/texml-rest-commands/initiate-an-outbound-call)
        #   for enabling AMD. Recommended settings: MachineDetection=Enable, AsyncAmd=true,
        #   DetectionMode=Premium.
        #
        #   @return [Telnyx::Models::AI::TelephonySettings::VoicemailDetection, nil]
        optional :voicemail_detection, -> { Telnyx::AI::TelephonySettings::VoicemailDetection }

        # @!method initialize(conversation_ended_full_history: nil, default_texml_app_id: nil, disable_dtmf: nil, fallback_destination: nil, greeting_delay_ms: nil, noise_suppression: nil, noise_suppression_config: nil, recording_settings: nil, send_conversation_message_events: nil, send_message_history_updates: nil, supports_unauthenticated_web_calls: nil, time_limit_secs: nil, user_idle_reply_secs: nil, user_idle_timeout_secs: nil, voicemail_detection: nil)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::TelephonySettings} for more details.
        #
        #   @param conversation_ended_full_history [Boolean] When enabled, the `messages` array of the `call.conversation.ended` webhook cont
        #
        #   @param default_texml_app_id [String] Default Texml App used for voice calls with your assistant. This will be created
        #
        #   @param disable_dtmf [Boolean] Disable inbound DTMF for the entire call. Must be set to true if a 'pay' tool is
        #
        #   @param fallback_destination [String] Destination number or SIP URI to transfer the caller to when the AI conversation
        #
        #   @param greeting_delay_ms [Integer, nil] Milliseconds to wait after an inbound call is answered before the assistant star
        #
        #   @param noise_suppression [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppression] The noise suppression engine to use. 'aicoustics' is STT-optimized and recommend
        #
        #   @param noise_suppression_config [Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig] Configuration for noise suppression. Applicable fields depend on the engine: 'at
        #
        #   @param recording_settings [Telnyx::Models::AI::TelephonySettings::RecordingSettings] Configuration for call recording format and channel settings.
        #
        #   @param send_conversation_message_events [Boolean] Whether the assistant sends a [`call.conversation.messages_added`](/api-referenc
        #
        #   @param send_message_history_updates [Boolean] Whether the assistant sends a `call.ai_gather.message_history_updated` webhook w
        #
        #   @param supports_unauthenticated_web_calls [Boolean] When enabled, allows users to interact with your AI assistant directly from your
        #
        #   @param time_limit_secs [Integer] Maximum duration in seconds for the AI assistant to participate on the call. Whe
        #
        #   @param user_idle_reply_secs [Integer] Duration in seconds of end user silence before the assistant checks in on the us
        #
        #   @param user_idle_timeout_secs [Integer] Maximum duration in seconds of end user silence on the call. When this limit is
        #
        #   @param voicemail_detection [Telnyx::Models::AI::TelephonySettings::VoicemailDetection] Configuration for voicemail detection (AMD - Answering Machine Detection) on out

        # The noise suppression engine to use. 'aicoustics' is STT-optimized and
        # recommended for AI assistants (configure through noise_suppression_config). Use
        # 'disabled' to turn off noise suppression.
        #
        # @see Telnyx::Models::AI::TelephonySettings#noise_suppression
        module NoiseSuppression
          extend Telnyx::Internal::Type::Enum

          AICOUSTICS = :aicoustics
          KRISP = :krisp
          DEEPFILTERNET = :deepfilternet
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::AI::TelephonySettings#noise_suppression_config
        class NoiseSuppressionConfig < Telnyx::Internal::Type::BaseModel
          # @!attribute attenuation_limit
          #   Attenuation limit for noise suppression. Range: 0-100. Only applicable when
          #   noise_suppression is 'deepfilternet'.
          #
          #   @return [Integer, nil]
          optional :attenuation_limit, Integer

          # @!attribute enhancement_level
          #   AiCoustics enhancement intensity. Range: 0-1. Only applicable when
          #   noise_suppression is 'aicoustics'.
          #
          #   @return [Float, nil]
          optional :enhancement_level, Float

          # @!attribute family
          #   AiCoustics model family optimized for Voice AI and STT. Only applicable when
          #   noise_suppression is 'aicoustics'.
          #
          #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Family, nil]
          optional :family, enum: -> { Telnyx::AI::TelephonySettings::NoiseSuppressionConfig::Family }

          # @!attribute mode
          #   Mode for noise suppression configuration. Only applicable when noise_suppression
          #   is 'deepfilternet'.
          #
          #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Mode, nil]
          optional :mode, enum: -> { Telnyx::AI::TelephonySettings::NoiseSuppressionConfig::Mode }

          # @!attribute size
          #   AiCoustics model size. 'vf' tracks the latest model release; 'vf_2_0_l' is
          #   pinned to version 2.0 for consistent, predictable behavior. Only applicable when
          #   noise_suppression is 'aicoustics'.
          #
          #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Size, nil]
          optional :size, enum: -> { Telnyx::AI::TelephonySettings::NoiseSuppressionConfig::Size }

          # @!method initialize(attenuation_limit: nil, enhancement_level: nil, family: nil, mode: nil, size: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig} for more
          #   details.
          #
          #   Configuration for noise suppression. Applicable fields depend on the engine:
          #   'attenuation_limit' and 'mode' only when noise_suppression is 'deepfilternet';
          #   'family', 'size' and 'enhancement_level' only when noise_suppression is
          #   'aicoustics'.
          #
          #   @param attenuation_limit [Integer] Attenuation limit for noise suppression. Range: 0-100. Only applicable when nois
          #
          #   @param enhancement_level [Float] AiCoustics enhancement intensity. Range: 0-1. Only applicable when noise_suppres
          #
          #   @param family [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Family] AiCoustics model family optimized for Voice AI and STT. Only applicable when noi
          #
          #   @param mode [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Mode] Mode for noise suppression configuration. Only applicable when noise_suppression
          #
          #   @param size [Symbol, Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig::Size] AiCoustics model size. 'vf' tracks the latest model release; 'vf_2_0_l' is pinne

          # AiCoustics model family optimized for Voice AI and STT. Only applicable when
          # noise_suppression is 'aicoustics'.
          #
          # @see Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig#family
          module Family
            extend Telnyx::Internal::Type::Enum

            QUAIL = :quail

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Mode for noise suppression configuration. Only applicable when noise_suppression
          # is 'deepfilternet'.
          #
          # @see Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig#mode
          module Mode
            extend Telnyx::Internal::Type::Enum

            ADVANCED = :advanced

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # AiCoustics model size. 'vf' tracks the latest model release; 'vf_2_0_l' is
          # pinned to version 2.0 for consistent, predictable behavior. Only applicable when
          # noise_suppression is 'aicoustics'.
          #
          # @see Telnyx::Models::AI::TelephonySettings::NoiseSuppressionConfig#size
          module Size
            extend Telnyx::Internal::Type::Enum

            VF = :vf
            VF_2_0_L = :vf_2_0_l

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Telnyx::Models::AI::TelephonySettings#recording_settings
        class RecordingSettings < Telnyx::Internal::Type::BaseModel
          # @!attribute channels
          #   The number of channels for the recording. 'single' for mono, 'dual' for stereo.
          #
          #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Channels, nil]
          optional :channels, enum: -> { Telnyx::AI::TelephonySettings::RecordingSettings::Channels }

          # @!attribute enabled
          #   Whether call recording is enabled. When set to false, calls will not be recorded
          #   regardless of other recording configuration.
          #
          #   @return [Boolean, nil]
          optional :enabled, Telnyx::Internal::Type::Boolean

          # @!attribute file_format
          #   The format of the recording file.
          #
          #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Format, nil]
          optional :file_format,
                   enum: -> { Telnyx::AI::TelephonySettings::RecordingSettings::Format },
                   api_name: :format

          # @!attribute redaction
          #   Silences spoken details of the given kinds in the call recording: `pci` (card
          #   number, expiry date, security code), `pii` (personal details such as names,
          #   phone numbers, addresses and other identifying numbers) and `phi` (health
          #   details such as medications, doses and conditions). An empty list (the default)
          #   records without redaction. Redaction works on English speech only.
          #
          #   @return [Array<Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Redaction>, nil]
          optional :redaction,
                   -> { Telnyx::Internal::Type::ArrayOf[enum: Telnyx::AI::TelephonySettings::RecordingSettings::Redaction] }

          # @!attribute stop_on_conversation_end
          #   When enabled, the call recording will stop when the conversation ends (for
          #   example, when the assistant hangs up or the call is transferred). When disabled,
          #   recording continues until the call itself ends.
          #
          #   @return [Boolean, nil]
          optional :stop_on_conversation_end, Telnyx::Internal::Type::Boolean

          # @!method initialize(channels: nil, enabled: nil, file_format: nil, redaction: nil, stop_on_conversation_end: nil)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::TelephonySettings::RecordingSettings} for more details.
          #
          #   Configuration for call recording format and channel settings.
          #
          #   @param channels [Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Channels] The number of channels for the recording. 'single' for mono, 'dual' for stereo.
          #
          #   @param enabled [Boolean] Whether call recording is enabled. When set to false, calls will not be recorded
          #
          #   @param file_format [Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Format] The format of the recording file.
          #
          #   @param redaction [Array<Symbol, Telnyx::Models::AI::TelephonySettings::RecordingSettings::Redaction>] Silences spoken details of the given kinds in the call recording: `pci` (card nu
          #
          #   @param stop_on_conversation_end [Boolean] When enabled, the call recording will stop when the conversation ends (for examp

          # The number of channels for the recording. 'single' for mono, 'dual' for stereo.
          #
          # @see Telnyx::Models::AI::TelephonySettings::RecordingSettings#channels
          module Channels
            extend Telnyx::Internal::Type::Enum

            SINGLE = :single
            DUAL = :dual

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The format of the recording file.
          #
          # @see Telnyx::Models::AI::TelephonySettings::RecordingSettings#file_format
          module Format
            extend Telnyx::Internal::Type::Enum

            WAV = :wav
            MP3 = :mp3

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module Redaction
            extend Telnyx::Internal::Type::Enum

            PCI = :pci
            PII = :pii
            PHI = :phi

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Telnyx::Models::AI::TelephonySettings#voicemail_detection
        class VoicemailDetection < Telnyx::Internal::Type::BaseModel
          # @!attribute on_voicemail_detected
          #   Action to take when voicemail is detected.
          #
          #   @return [Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected, nil]
          optional :on_voicemail_detected,
                   -> { Telnyx::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected }

          # @!method initialize(on_voicemail_detected: nil)
          #   Configuration for voicemail detection (AMD - Answering Machine Detection) on
          #   outgoing calls. These settings only apply if AMD is enabled on the Dial command.
          #   See
          #   [TeXML Dial documentation](https://developers.telnyx.com/api-reference/texml-rest-commands/initiate-an-outbound-call)
          #   for enabling AMD. Recommended settings: MachineDetection=Enable, AsyncAmd=true,
          #   DetectionMode=Premium.
          #
          #   @param on_voicemail_detected [Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected] Action to take when voicemail is detected.

          # @see Telnyx::Models::AI::TelephonySettings::VoicemailDetection#on_voicemail_detected
          class OnVoicemailDetected < Telnyx::Internal::Type::BaseModel
            # @!attribute action
            #   The action to take when voicemail is detected.
            #
            #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::Action, nil]
            optional :action,
                     enum: -> { Telnyx::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::Action }

            # @!attribute voicemail_message
            #   Configuration for the voicemail message to leave. Only applicable when action is
            #   'leave_message_and_stop_assistant'.
            #
            #   @return [Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage, nil]
            optional :voicemail_message,
                     -> { Telnyx::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage }

            # @!method initialize(action: nil, voicemail_message: nil)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected}
            #   for more details.
            #
            #   Action to take when voicemail is detected.
            #
            #   @param action [Symbol, Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::Action] The action to take when voicemail is detected.
            #
            #   @param voicemail_message [Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage] Configuration for the voicemail message to leave. Only applicable when action is

            # The action to take when voicemail is detected.
            #
            # @see Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected#action
            module Action
              extend Telnyx::Internal::Type::Enum

              STOP_ASSISTANT = :stop_assistant
              LEAVE_MESSAGE_AND_STOP_ASSISTANT = :leave_message_and_stop_assistant
              CONTINUE_ASSISTANT = :continue_assistant

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected#voicemail_message
            class VoicemailMessage < Telnyx::Internal::Type::BaseModel
              # @!attribute message
              #   The specific message to leave as voicemail. Only applicable when type is
              #   'message'.
              #
              #   @return [String, nil]
              optional :message, String

              # @!attribute prompt
              #   The prompt to use for generating the voicemail message. Only applicable when
              #   type is 'prompt'.
              #
              #   @return [String, nil]
              optional :prompt, String

              # @!attribute type
              #   The type of voicemail message. Use 'prompt' to have the assistant generate a
              #   message based on a prompt, or 'message' to leave a specific message.
              #
              #   @return [Symbol, Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type, nil]
              optional :type,
                       enum: -> { Telnyx::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type }

              # @!method initialize(message: nil, prompt: nil, type: nil)
              #   Some parameter documentations has been truncated, see
              #   {Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage}
              #   for more details.
              #
              #   Configuration for the voicemail message to leave. Only applicable when action is
              #   'leave_message_and_stop_assistant'.
              #
              #   @param message [String] The specific message to leave as voicemail. Only applicable when type is 'messag
              #
              #   @param prompt [String] The prompt to use for generating the voicemail message. Only applicable when typ
              #
              #   @param type [Symbol, Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage::Type] The type of voicemail message. Use 'prompt' to have the assistant generate a mes

              # The type of voicemail message. Use 'prompt' to have the assistant generate a
              # message based on a prompt, or 'message' to leave a specific message.
              #
              # @see Telnyx::Models::AI::TelephonySettings::VoicemailDetection::OnVoicemailDetected::VoicemailMessage#type
              module Type
                extend Telnyx::Internal::Type::Enum

                PROMPT = :prompt
                MESSAGE = :message

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end
      end
    end
  end
end
