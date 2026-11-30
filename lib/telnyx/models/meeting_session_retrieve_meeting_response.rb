# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::MeetingSessions#retrieve_meeting
    class MeetingSessionRetrieveMeetingResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #   Meeting title and timing for a session, with the participants seen in the
      #   meeting and their join and leave events. The transcript is not included.
      #
      #   @return [Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data]
      required :data, -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data }

      # @!method initialize(data:)
      #   Some parameter documentations has been truncated, see
      #   {Telnyx::Models::MeetingSessionRetrieveMeetingResponse} for more details.
      #
      #   @param data [Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data] Meeting title and timing for a session, with the participants seen in the meetin

      # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse#data
      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute counts
        #
        #   @return [Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts]
        required :counts, -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts }

        # @!attribute ended_at
        #   Timestamp when the session ended, or null if ongoing.
        #
        #   @return [Time, nil]
        required :ended_at, Time, nil?: true

        # @!attribute joined_at
        #   Timestamp when the session first became `active`, or null if it never became
        #   active. This remains positive admission evidence after terminal transitions.
        #
        #   @return [Time, nil]
        required :joined_at, Time, nil?: true

        # @!attribute meeting_url
        #   The meeting URL the bot joins.
        #
        #   @return [String]
        required :meeting_url, String

        # @!attribute participant_events
        #   Join and leave events in the order they happened. Speech and chat events are not
        #   included; read them from the events operation.
        #
        #   @return [Array<Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent>]
        required :participant_events,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent] }

        # @!attribute participants
        #   One entry per participant ID.
        #
        #   @return [Array<Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant>]
        required :participants,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant] }

        # @!attribute platform
        #   Detected meeting platform.
        #
        #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform]
        required :platform, enum: -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform }

        # @!attribute session_id
        #   The meeting session this data belongs to.
        #
        #   @return [String]
        required :session_id, String

        # @!attribute status
        #   Session lifecycle status, as on the retrieve operation.
        #
        #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status]
        required :status, enum: -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status }

        # @!attribute title
        #   Meeting title, or null when none is known. A title read from the meeting is
        #   stored shortly after the bot joins, so it can be null on earlier reads.
        #
        #   @return [String, nil]
        required :title, String, nil?: true

        # @!attribute title_source
        #   Where `title` came from. `calendar` is the title of the calendar event the
        #   session was scheduled from. `meeting` is the title the meeting showed the bot
        #   after it joined, which can be a generic platform title. Null when `title` is
        #   null.
        #
        #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource, nil]
        required :title_source,
                 enum: -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource },
                 nil?: true

        # @!method initialize(counts:, ended_at:, joined_at:, meeting_url:, participant_events:, participants:, platform:, session_id:, status:, title:, title_source:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data} for more details.
        #
        #   Meeting title and timing for a session, with the participants seen in the
        #   meeting and their join and leave events. The transcript is not included.
        #
        #   @param counts [Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts]
        #
        #   @param ended_at [Time, nil] Timestamp when the session ended, or null if ongoing.
        #
        #   @param joined_at [Time, nil] Timestamp when the session first became `active`, or null if it never became act
        #
        #   @param meeting_url [String] The meeting URL the bot joins.
        #
        #   @param participant_events [Array<Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent>] Join and leave events in the order they happened. Speech and chat events are not
        #
        #   @param participants [Array<Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant>] One entry per participant ID.
        #
        #   @param platform [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform] Detected meeting platform.
        #
        #   @param session_id [String] The meeting session this data belongs to.
        #
        #   @param status [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status] Session lifecycle status, as on the retrieve operation.
        #
        #   @param title [String, nil] Meeting title, or null when none is known. A title read from the meeting is stor
        #
        #   @param title_source [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource, nil] Where `title` came from. `calendar` is the title of the calendar event the sessi

        # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data#counts
        class Counts < Telnyx::Internal::Type::BaseModel
          # @!attribute chat_messages
          #   Chat messages posted by participants.
          #
          #   @return [Integer]
          required :chat_messages, Integer

          # @!attribute participants
          #   Number of entries in `participants`.
          #
          #   @return [Integer]
          required :participants, Integer

          # @!attribute peak
          #   Highest number of participants present at the same time.
          #
          #   @return [Integer]
          required :peak, Integer

          # @!attribute present
          #   Participants currently in the meeting. 0 once the session has ended.
          #
          #   @return [Integer]
          required :present, Integer

          # @!attribute truncated
          #   True when the session has more than 50,000 participant and chat events and the
          #   response is built from the first 50,000.
          #
          #   @return [Boolean]
          required :truncated, Telnyx::Internal::Type::Boolean

          # @!method initialize(chat_messages:, participants:, peak:, present:, truncated:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts} for more
          #   details.
          #
          #   @param chat_messages [Integer] Chat messages posted by participants.
          #
          #   @param participants [Integer] Number of entries in `participants`.
          #
          #   @param peak [Integer] Highest number of participants present at the same time.
          #
          #   @param present [Integer] Participants currently in the meeting. 0 once the session has ended.
          #
          #   @param truncated [Boolean] True when the session has more than 50,000 participant and chat events and the r
        end

        class ParticipantEvent < Telnyx::Internal::Type::BaseModel
          # @!attribute is_host
          #   Host status at the time of the event.
          #
          #   @return [Boolean]
          required :is_host, Telnyx::Internal::Type::Boolean

          # @!attribute name
          #   Display name at the time of the event.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute occurred_at
          #   When the event happened.
          #
          #   @return [Time]
          required :occurred_at, Time

          # @!attribute participant_id
          #   Matches `participants[].id`.
          #
          #   @return [String]
          required :participant_id, String

          # @!attribute relative_ts
          #   Seconds from meeting start, or null when unavailable.
          #
          #   @return [Float, nil]
          required :relative_ts, Float, nil?: true

          # @!attribute type
          #   Whether the participant joined or left.
          #
          #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type]
          required :type,
                   enum: -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type }

          # @!method initialize(is_host:, name:, occurred_at:, participant_id:, relative_ts:, type:)
          #   A participant joining or leaving the meeting.
          #
          #   @param is_host [Boolean] Host status at the time of the event.
          #
          #   @param name [String, nil] Display name at the time of the event.
          #
          #   @param occurred_at [Time] When the event happened.
          #
          #   @param participant_id [String] Matches `participants[].id`.
          #
          #   @param relative_ts [Float, nil] Seconds from meeting start, or null when unavailable.
          #
          #   @param type [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type] Whether the participant joined or left.

          # Whether the participant joined or left.
          #
          # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent#type
          module Type
            extend Telnyx::Internal::Type::Enum

            JOIN = :join
            LEAVE = :leave

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Participant < Telnyx::Internal::Type::BaseModel
          # @!attribute id
          #   The meeting platform's ID for this participant connection. Stable while the
          #   participant stays connected; a participant who leaves and rejoins can receive a
          #   new ID and then appears as a second entry. The same value is used as
          #   `participant_id` on participant events and transcript segments.
          #
          #   @return [String]
          required :id, String

          # @!attribute email
          #   Email of the calendar invitee whose display name matches this participant.
          #   Filled only for a session scheduled from a connected calendar, when the name
          #   matches exactly one invitee or the organizer, and only for the user who owns
          #   that calendar connection. Otherwise null. The match is by display name and is
          #   not verified by the meeting platform.
          #
          #   @return [String, nil]
          required :email, String, nil?: true

          # @!attribute first_joined_at
          #   When the participant was first seen joining. Null when the join was not observed
          #   and the participant was only seen speaking or chatting.
          #
          #   @return [Time, nil]
          required :first_joined_at, Time, nil?: true

          # @!attribute is_host
          #   Whether the participant was a host, using the most recent value seen.
          #
          #   @return [Boolean]
          required :is_host, Telnyx::Internal::Type::Boolean

          # @!attribute last_left_at
          #   When the participant was last seen leaving. Null when no leave was observed,
          #   which is always the case for `present_at_end`.
          #
          #   @return [Time, nil]
          required :last_left_at, Time, nil?: true

          # @!attribute name
          #   Display name shown in the meeting, using the most recent value seen. Not a
          #   verified identity.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute status
          #   `present`: the session is live and the participant is in the meeting. `left`: a
          #   leave was observed. `present_at_end`: the session ended while the participant
          #   was still in the meeting, so no leave was observed.
          #
          #   @return [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status]
          required :status,
                   enum: -> { Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status }

          # @!attribute talk_time_seconds
          #   Approximate total speaking time, from speech start and stop detection.
          #
          #   @return [Integer]
          required :talk_time_seconds, Integer

          # @!method initialize(id:, email:, first_joined_at:, is_host:, last_left_at:, name:, status:, talk_time_seconds:)
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant} for
          #   more details.
          #
          #   One participant connection seen in the meeting. The bot itself is not listed.
          #
          #   @param id [String] The meeting platform's ID for this participant connection. Stable while the part
          #
          #   @param email [String, nil] Email of the calendar invitee whose display name matches this participant. Fille
          #
          #   @param first_joined_at [Time, nil] When the participant was first seen joining. Null when the join was not observed
          #
          #   @param is_host [Boolean] Whether the participant was a host, using the most recent value seen.
          #
          #   @param last_left_at [Time, nil] When the participant was last seen leaving. Null when no leave was observed, whi
          #
          #   @param name [String, nil] Display name shown in the meeting, using the most recent value seen. Not a verif
          #
          #   @param status [Symbol, Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status] `present`: the session is live and the participant is in the meeting. `left`: a
          #
          #   @param talk_time_seconds [Integer] Approximate total speaking time, from speech start and stop detection.

          # `present`: the session is live and the participant is in the meeting. `left`: a
          # leave was observed. `present_at_end`: the session ended while the participant
          # was still in the meeting, so no leave was observed.
          #
          # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant#status
          module Status
            extend Telnyx::Internal::Type::Enum

            PRESENT = :present
            LEFT = :left
            PRESENT_AT_END = :present_at_end

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Detected meeting platform.
        #
        # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data#platform
        module Platform
          extend Telnyx::Internal::Type::Enum

          ZOOM = :zoom
          GOOGLE_MEET = :google_meet
          TEAMS = :teams
          WEBEX = :webex
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Session lifecycle status, as on the retrieve operation.
        #
        # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data#status
        module Status
          extend Telnyx::Internal::Type::Enum

          SCHEDULED = :scheduled
          JOINING = :joining
          WAITING_FOR_ADMISSION = :waiting_for_admission
          ACTIVE = :active
          LEAVING = :leaving
          ENDED = :ended
          FAILED = :failed
          ADMISSION_DENIED = :admission_denied

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Where `title` came from. `calendar` is the title of the calendar event the
        # session was scheduled from. `meeting` is the title the meeting showed the bot
        # after it joined, which can be a generic platform title. Null when `title` is
        # null.
        #
        # @see Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data#title_source
        module TitleSource
          extend Telnyx::Internal::Type::Enum

          CALENDAR = :calendar
          MEETING = :meeting

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
