# typed: strong

module Telnyx
  module Resources
    class Conferences
      # Conference command operations
      class Actions
        # Update conference participant supervisor_role
        sig do
          params(
            id: String,
            call_control_id: String,
            supervisor_role:
              Telnyx::Conferences::UpdateConference::SupervisorRole::OrSymbol,
            command_id: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            whisper_call_control_ids: T::Array[String],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionUpdateResponse)
        end
        def update(
          # Uniquely identifies the conference by id or name
          id,
          # Unique identifier and token for controlling the call
          call_control_id:,
          # Sets the participant as a supervisor for the conference. A conference can have
          # multiple supervisors. "barge" means the supervisor enters the conference as a
          # normal participant. This is the same as "none". "monitor" means the supervisor
          # is muted but can hear all participants. "whisper" means that only the specified
          # "whisper_call_control_ids" can hear the supervisor. Defaults to "none".
          supervisor_role:,
          # Use this field to avoid execution of duplicate commands. Telnyx will ignore
          # subsequent commands with the same `command_id` as one that has already been
          # executed.
          command_id: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          # Array of unique call_control_ids the supervisor can whisper to. If none
          # provided, the supervisor will join the conference as a monitoring participant
          # only.
          whisper_call_control_ids: nil,
          request_options: {}
        )
        end

        # End a conference and terminate all active participants.
        sig do
          params(
            id: String,
            command_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionEndConferenceResponse)
        end
        def end_conference(
          # Uniquely identifies the conference.
          id,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same conference.
          command_id: nil,
          request_options: {}
        )
        end

        # Play an audio file to a specific conference participant and gather DTMF input.
        sig do
          params(
            id: String,
            call_control_id: String,
            audio_url: String,
            client_state: String,
            gather_id: String,
            initial_timeout_millis: Integer,
            inter_digit_timeout_millis: Integer,
            invalid_audio_url: String,
            invalid_media_name: String,
            maximum_digits: Integer,
            maximum_tries: Integer,
            media_name: String,
            minimum_digits: Integer,
            stop_playback_on_dtmf: T::Boolean,
            terminating_digit: String,
            timeout_millis: Integer,
            valid_digits: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionGatherDtmfAudioResponse)
        end
        def gather_dtmf_audio(
          # Uniquely identifies the conference.
          id,
          # Unique identifier and token for controlling the call leg that will receive the
          # gather prompt.
          call_control_id:,
          # The URL of the audio file to play as the gather prompt. Must be WAV or MP3
          # format.
          audio_url: nil,
          # Use this field to add state to every subsequent webhook. Must be a valid Base-64
          # encoded string.
          client_state: nil,
          # Identifier for this gather command. Will be included in the gather ended
          # webhook. Maximum 100 characters.
          gather_id: nil,
          # Duration in milliseconds to wait for the first digit before timing out.
          initial_timeout_millis: nil,
          # Duration in milliseconds to wait between digits.
          inter_digit_timeout_millis: nil,
          # URL of audio file to play when invalid input is received.
          invalid_audio_url: nil,
          # Name of media file to play when invalid input is received.
          invalid_media_name: nil,
          # Maximum number of digits to gather.
          maximum_digits: nil,
          # Maximum number of times to play the prompt if no input is received.
          maximum_tries: nil,
          # The name of the media file uploaded to the Media Storage API to play as the
          # gather prompt.
          media_name: nil,
          # Minimum number of digits to gather.
          minimum_digits: nil,
          # Whether to stop the audio playback when a DTMF digit is received.
          stop_playback_on_dtmf: nil,
          # Digit that terminates gathering. Set to an empty string to disable the
          # terminating digit entirely, so that a digit such as `#` can be collected as
          # input per `valid_digits`.
          terminating_digit: nil,
          # Duration in milliseconds to wait for input before timing out.
          timeout_millis: nil,
          # Digits that are valid for gathering. All other digits will be ignored.
          valid_digits: nil,
          request_options: {}
        )
        end

        # Hold a list of participants in a conference call
        sig do
          params(
            id: String,
            audio_url: String,
            call_control_ids: T::Array[String],
            media_name: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionHoldResponse)
        end
        def hold(
          # Uniquely identifies the conference by id or name
          id,
          # The URL of a file to be played to the participants when they are put on hold.
          # media_name and audio_url cannot be used together in one request.
          audio_url: nil,
          # List of unique identifiers and tokens for controlling the call. When empty all
          # participants will be placed on hold.
          call_control_ids: nil,
          # The media_name of a file to be played to the participants when they are put on
          # hold. The media_name must point to a file previously uploaded to
          # api.telnyx.com/v2/media by the same user/organization. The file must either be a
          # WAV or MP3 file.
          media_name: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Join an existing call leg to a conference. Issue the Join Conference command
        # with the conference ID in the path and the `call_control_id` of the leg you wish
        # to join to the conference as an attribute. The conference can have up to a
        # certain amount of active participants, as set by the `max_participants`
        # parameter in conference creation request.
        #
        # **Expected Webhooks:**
        #
        # - `conference.participant.joined`
        # - `conference.participant.left`
        sig do
          params(
            id: String,
            call_control_id: String,
            beep_enabled:
              Telnyx::Conferences::ActionJoinParams::BeepEnabled::OrSymbol,
            client_state: String,
            command_id: String,
            end_conference_on_exit: T::Boolean,
            hold: T::Boolean,
            hold_audio_url: String,
            hold_media_name: String,
            mute: T::Boolean,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            soft_end_conference_on_exit: T::Boolean,
            start_conference_on_enter: T::Boolean,
            supervisor_role:
              Telnyx::Conferences::ActionJoinParams::SupervisorRole::OrSymbol,
            whisper_call_control_ids: T::Array[String],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionJoinResponse)
        end
        def join(
          # Uniquely identifies the conference by id or name
          id,
          # Unique identifier and token for controlling the call
          call_control_id:,
          # Whether a beep sound should be played when the participant joins and/or leaves
          # the conference. Can be used to override the conference-level setting.
          beep_enabled: nil,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string. Please note that the client_state will be updated for
          # the participient call leg and the change will not affect conferencing webhooks
          # unless the participient is the owner of the conference.
          client_state: nil,
          # Use this field to avoid execution of duplicate commands. Telnyx will ignore
          # subsequent commands with the same `command_id` as one that has already been
          # executed.
          command_id: nil,
          # Whether the conference should end and all remaining participants be hung up
          # after the participant leaves the conference. Defaults to "false".
          end_conference_on_exit: nil,
          # Whether the participant should be put on hold immediately after joining the
          # conference. Defaults to "false".
          hold: nil,
          # The URL of a file to be played to the participant when they are put on hold
          # after joining the conference. hold_media_name and hold_audio_url cannot be used
          # together in one request. Takes effect only when "start_conference_on_create" is
          # set to "false". This property takes effect only if "hold" is set to "true".
          hold_audio_url: nil,
          # The media_name of a file to be played to the participant when they are put on
          # hold after joining the conference. The media_name must point to a file
          # previously uploaded to api.telnyx.com/v2/media by the same user/organization.
          # The file must either be a WAV or MP3 file. Takes effect only when
          # "start_conference_on_create" is set to "false". This property takes effect only
          # if "hold" is set to "true".
          hold_media_name: nil,
          # Whether the participant should be muted immediately after joining the
          # conference. Defaults to "false".
          mute: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          # Whether the conference should end after the participant leaves the conference.
          # NOTE this doesn't hang up the other participants. Defaults to "false".
          soft_end_conference_on_exit: nil,
          # Whether the conference should be started after the participant joins the
          # conference. Defaults to "false".
          start_conference_on_enter: nil,
          # Sets the joining participant as a supervisor for the conference. A conference
          # can have multiple supervisors. "barge" means the supervisor enters the
          # conference as a normal participant. This is the same as "none". "monitor" means
          # the supervisor is muted but can hear all participants. "whisper" means that only
          # the specified "whisper_call_control_ids" can hear the supervisor. Defaults to
          # "none".
          supervisor_role: nil,
          # Array of unique call_control_ids the joining supervisor can whisper to. If none
          # provided, the supervisor will join the conference as a monitoring participant
          # only.
          whisper_call_control_ids: nil,
          request_options: {}
        )
        end

        # Removes a call leg from a conference and moves it back to parked state.
        #
        # **Expected Webhooks:**
        #
        # - `conference.participant.left`
        sig do
          params(
            id: String,
            call_control_id: String,
            beep_enabled:
              Telnyx::Conferences::ActionLeaveParams::BeepEnabled::OrSymbol,
            command_id: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionLeaveResponse)
        end
        def leave(
          # Uniquely identifies the conference by id or name
          id,
          # Unique identifier and token for controlling the call
          call_control_id:,
          # Whether a beep sound should be played when the participant leaves the
          # conference. Can be used to override the conference-level setting.
          beep_enabled: nil,
          # Use this field to avoid execution of duplicate commands. Telnyx will ignore
          # subsequent commands with the same `command_id` as one that has already been
          # executed.
          command_id: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Mute a list of participants in a conference call
        sig do
          params(
            id: String,
            call_control_ids: T::Array[String],
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionMuteResponse)
        end
        def mute(
          # Uniquely identifies the conference by id or name
          id,
          # Array of unique identifiers and tokens for controlling the call. When empty all
          # participants will be muted.
          call_control_ids: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Play audio to all or some participants on a conference call.
        sig do
          params(
            id: String,
            audio_url: String,
            call_control_ids: T::Array[String],
            loop_: Telnyx::Calls::Loopcount::Variants,
            media_name: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionPlayResponse)
        end
        def play(
          # Uniquely identifies the conference by id or name
          id,
          # The URL of a file to be played back in the conference. media_name and audio_url
          # cannot be used together in one request.
          audio_url: nil,
          # List of call control ids identifying participants the audio file should be
          # played to. If not given, the audio file will be played to the entire conference.
          call_control_ids: nil,
          # The number of times the audio file should be played. If supplied, the value must
          # be an integer between 1 and 100, or the special string `infinity` for an endless
          # loop.
          loop_: nil,
          # The media_name of a file to be played back in the conference. The media_name
          # must point to a file previously uploaded to api.telnyx.com/v2/media by the same
          # user/organization. The file must either be a WAV or MP3 file.
          media_name: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Pauses the active recording of the specified conference. Resume it later with
        # the record_resume action.
        sig do
          params(
            id: String,
            command_id: String,
            recording_id: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionRecordPauseResponse)
        end
        def record_pause(
          # Specifies the conference by id or name
          id,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Use this field to pause specific recording.
          recording_id: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Resumes a previously paused recording of the specified conference, continuing
        # capture from the point it was paused.
        sig do
          params(
            id: String,
            command_id: String,
            recording_id: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionRecordResumeResponse)
        end
        def record_resume(
          # Specifies the conference by id or name
          id,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Use this field to resume specific recording.
          recording_id: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Start recording the conference. Recording will stop on conference end, or via
        # the Stop Recording command.
        #
        # **Expected Webhooks:**
        #
        # - `conference.recording.saved`
        sig do
          params(
            id: String,
            format_:
              Telnyx::Conferences::ActionRecordStartParams::Format::OrSymbol,
            channels:
              Telnyx::Conferences::ActionRecordStartParams::Channels::OrSymbol,
            command_id: String,
            custom_file_name: String,
            play_beep: T::Boolean,
            redaction:
              T::Array[
                Telnyx::Conferences::ActionRecordStartParams::Redaction::OrSymbol
              ],
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            trim: Telnyx::Conferences::ActionRecordStartParams::Trim::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionRecordStartResponse)
        end
        def record_start(
          # Specifies the conference to record by id or name
          id,
          # The audio file format used when storing the conference recording. Can be either
          # `mp3` or `wav`.
          format_:,
          # When `dual`, final audio file will be stereo recorded with the conference
          # creator on the first channel, and the rest on the second channel.
          channels: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `conference_id`.
          command_id: nil,
          # The custom recording file name to be used instead of the default `call_leg_id`.
          # Telnyx will still add a Unix timestamp suffix.
          custom_file_name: nil,
          # If enabled, a beep sound will be played at the start of a recording.
          play_beep: nil,
          # Silences spoken details of the given kinds in the recording: `pci` (card number,
          # expiry date, security code), `pii` (personal details such as names, phone
          # numbers, addresses and other identifying numbers) and `phi` (health details such
          # as medications, doses and conditions). Redaction works on English speech only.
          # Redacted recordings are charged at the Deepgram speech-to-text rate.
          redaction: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          # When set to `trim-silence`, silence will be removed from the beginning and end
          # of the recording.
          trim: nil,
          request_options: {}
        )
        end

        # Stop recording the conference.
        #
        # **Expected Webhooks:**
        #
        # - `conference.recording.saved`
        sig do
          params(
            id: String,
            client_state: String,
            command_id: String,
            recording_id: String,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionRecordStopResponse)
        end
        def record_stop(
          # Specifies the conference to stop the recording for by id or name
          id,
          # Use this field to add state to every subsequent webhook. It must be a valid
          # Base-64 encoded string.
          client_state: nil,
          # Use this field to avoid duplicate commands. Telnyx will ignore any command with
          # the same `command_id` for the same `call_control_id`.
          command_id: nil,
          # Uniquely identifies the resource.
          recording_id: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Send DTMF tones to one or more conference participants.
        sig do
          params(
            id: String,
            digits: String,
            call_control_ids: T::Array[String],
            client_state: String,
            duration_millis: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionSendDtmfResponse)
        end
        def send_dtmf(
          # Uniquely identifies the conference.
          id,
          # DTMF digits to send. Valid characters: 0-9, A-D, \*, #, w (0.5s pause), W (1s
          # pause).
          digits:,
          # Array of participant call control IDs to send DTMF to. When empty, DTMF will be
          # sent to all participants.
          call_control_ids: nil,
          # Use this field to add state to every subsequent webhook. Must be a valid Base-64
          # encoded string.
          client_state: nil,
          # Duration of each DTMF digit in milliseconds.
          duration_millis: nil,
          request_options: {}
        )
        end

        # Convert text to speech and play it to all or some participants.
        sig do
          params(
            id: String,
            payload: String,
            voice: String,
            call_control_ids: T::Array[String],
            command_id: String,
            language:
              Telnyx::Conferences::ActionSpeakParams::Language::OrSymbol,
            payload_type:
              Telnyx::Conferences::ActionSpeakParams::PayloadType::OrSymbol,
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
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
          ).returns(Telnyx::Models::Conferences::ActionSpeakResponse)
        end
        def speak(
          # Specifies the conference by id or name
          id,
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
          # Call Control IDs of participants who will hear the spoken text. When empty all
          # participants will hear the spoken text.
          call_control_ids: nil,
          # Use this field to avoid execution of duplicate commands. Telnyx will ignore
          # subsequent commands with the same `command_id` as one that has already been
          # executed.
          command_id: nil,
          # The language you want spoken. This parameter is ignored when a `Polly.*` voice
          # is specified.
          language: nil,
          # The type of the provided payload. The payload can either be plain text, or
          # Speech Synthesis Markup Language (SSML).
          payload_type: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          # The settings associated with the voice selected
          voice_settings: nil,
          request_options: {}
        )
        end

        # Stop audio being played to all or some participants on a conference call.
        sig do
          params(
            id: String,
            call_control_ids: T::Array[String],
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionStopResponse)
        end
        def stop(
          # Uniquely identifies the conference by id or name
          id,
          # List of call control ids identifying participants the audio file should stop be
          # played to. If not given, the audio will be stoped to the entire conference.
          call_control_ids: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Unhold a list of participants in a conference call
        sig do
          params(
            id: String,
            call_control_ids: T::Array[String],
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionUnholdResponse)
        end
        def unhold(
          # Uniquely identifies the conference by id or name
          id,
          # List of unique identifiers and tokens for controlling the call. Enter each call
          # control ID to be unheld.
          call_control_ids:,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
          request_options: {}
        )
        end

        # Unmute a list of participants in a conference call
        sig do
          params(
            id: String,
            call_control_ids: T::Array[String],
            region: Telnyx::Conferences::ConferenceRegion::OrSymbol,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::Conferences::ActionUnmuteResponse)
        end
        def unmute(
          # Uniquely identifies the conference by id or name
          id,
          # List of unique identifiers and tokens for controlling the call. Enter each call
          # control ID to be unmuted. When empty all participants will be unmuted.
          call_control_ids: nil,
          # Region where the conference data is located. Defaults to the region defined in
          # user's data locality settings (Europe or US).
          region: nil,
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
