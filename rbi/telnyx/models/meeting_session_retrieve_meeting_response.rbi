# typed: strong

module Telnyx
  module Models
    class MeetingSessionRetrieveMeetingResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse,
            Telnyx::Internal::AnyHash
          )
        end

      # Meeting title and timing for a session, with the participants seen in the
      # meeting and their join and leave events. The transcript is not included.
      sig do
        returns(Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data)
      end
      attr_reader :data

      sig do
        params(
          data:
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data:
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Meeting title and timing for a session, with the participants seen in the
        # meeting and their join and leave events. The transcript is not included.
        data:
      )
      end

      sig do
        override.returns(
          { data: Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts
          )
        end
        attr_reader :counts

        sig do
          params(
            counts:
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts::OrHash
          ).void
        end
        attr_writer :counts

        # Timestamp when the session ended, or null if ongoing.
        sig { returns(T.nilable(Time)) }
        attr_accessor :ended_at

        # Timestamp when the session first became `active`, or null if it never became
        # active. This remains positive admission evidence after terminal transitions.
        sig { returns(T.nilable(Time)) }
        attr_accessor :joined_at

        # The meeting URL the bot joins.
        sig { returns(String) }
        attr_accessor :meeting_url

        # Join and leave events in the order they happened. Speech and chat events are not
        # included; read them from the events operation.
        sig do
          returns(
            T::Array[
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent
            ]
          )
        end
        attr_accessor :participant_events

        # One entry per participant ID.
        sig do
          returns(
            T::Array[
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant
            ]
          )
        end
        attr_accessor :participants

        # Detected meeting platform.
        sig do
          returns(
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
          )
        end
        attr_accessor :platform

        # The meeting session this data belongs to.
        sig { returns(String) }
        attr_accessor :session_id

        # Session lifecycle status, as on the retrieve operation.
        sig do
          returns(
            Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # Meeting title, or null when none is known. A title read from the meeting is
        # stored shortly after the bot joins, so it can be null on earlier reads.
        sig { returns(T.nilable(String)) }
        attr_accessor :title

        # Where `title` came from. `calendar` is the title of the calendar event the
        # session was scheduled from. `meeting` is the title the meeting showed the bot
        # after it joined, which can be a generic platform title. Null when `title` is
        # null.
        sig do
          returns(
            T.nilable(
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::TaggedSymbol
            )
          )
        end
        attr_accessor :title_source

        # Meeting title and timing for a session, with the participants seen in the
        # meeting and their join and leave events. The transcript is not included.
        sig do
          params(
            counts:
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts::OrHash,
            ended_at: T.nilable(Time),
            joined_at: T.nilable(Time),
            meeting_url: String,
            participant_events:
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::OrHash
              ],
            participants:
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::OrHash
              ],
            platform:
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::OrSymbol,
            session_id: String,
            status:
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::OrSymbol,
            title: T.nilable(String),
            title_source:
              T.nilable(
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::OrSymbol
              )
          ).returns(T.attached_class)
        end
        def self.new(
          counts:,
          # Timestamp when the session ended, or null if ongoing.
          ended_at:,
          # Timestamp when the session first became `active`, or null if it never became
          # active. This remains positive admission evidence after terminal transitions.
          joined_at:,
          # The meeting URL the bot joins.
          meeting_url:,
          # Join and leave events in the order they happened. Speech and chat events are not
          # included; read them from the events operation.
          participant_events:,
          # One entry per participant ID.
          participants:,
          # Detected meeting platform.
          platform:,
          # The meeting session this data belongs to.
          session_id:,
          # Session lifecycle status, as on the retrieve operation.
          status:,
          # Meeting title, or null when none is known. A title read from the meeting is
          # stored shortly after the bot joins, so it can be null on earlier reads.
          title:,
          # Where `title` came from. `calendar` is the title of the calendar event the
          # session was scheduled from. `meeting` is the title the meeting showed the bot
          # after it joined, which can be a generic platform title. Null when `title` is
          # null.
          title_source:
        )
        end

        sig do
          override.returns(
            {
              counts:
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts,
              ended_at: T.nilable(Time),
              joined_at: T.nilable(Time),
              meeting_url: String,
              participant_events:
                T::Array[
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent
                ],
              participants:
                T::Array[
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant
                ],
              platform:
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol,
              session_id: String,
              status:
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol,
              title: T.nilable(String),
              title_source:
                T.nilable(
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        class Counts < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Counts,
                Telnyx::Internal::AnyHash
              )
            end

          # Chat messages posted by participants.
          sig { returns(Integer) }
          attr_accessor :chat_messages

          # Number of entries in `participants`.
          sig { returns(Integer) }
          attr_accessor :participants

          # Highest number of participants present at the same time.
          sig { returns(Integer) }
          attr_accessor :peak

          # Participants currently in the meeting. 0 once the session has ended.
          sig { returns(Integer) }
          attr_accessor :present

          # True when the session has more than 50,000 participant and chat events and the
          # response is built from the first 50,000.
          sig { returns(T::Boolean) }
          attr_accessor :truncated

          sig do
            params(
              chat_messages: Integer,
              participants: Integer,
              peak: Integer,
              present: Integer,
              truncated: T::Boolean
            ).returns(T.attached_class)
          end
          def self.new(
            # Chat messages posted by participants.
            chat_messages:,
            # Number of entries in `participants`.
            participants:,
            # Highest number of participants present at the same time.
            peak:,
            # Participants currently in the meeting. 0 once the session has ended.
            present:,
            # True when the session has more than 50,000 participant and chat events and the
            # response is built from the first 50,000.
            truncated:
          )
          end

          sig do
            override.returns(
              {
                chat_messages: Integer,
                participants: Integer,
                peak: Integer,
                present: Integer,
                truncated: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class ParticipantEvent < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent,
                Telnyx::Internal::AnyHash
              )
            end

          # Host status at the time of the event.
          sig { returns(T::Boolean) }
          attr_accessor :is_host

          # Display name at the time of the event.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # When the event happened.
          sig { returns(Time) }
          attr_accessor :occurred_at

          # Matches `participants[].id`.
          sig { returns(String) }
          attr_accessor :participant_id

          # Seconds from meeting start, or null when unavailable.
          sig { returns(T.nilable(Float)) }
          attr_accessor :relative_ts

          # Whether the participant joined or left.
          sig do
            returns(
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A participant joining or leaving the meeting.
          sig do
            params(
              is_host: T::Boolean,
              name: T.nilable(String),
              occurred_at: Time,
              participant_id: String,
              relative_ts: T.nilable(Float),
              type:
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Host status at the time of the event.
            is_host:,
            # Display name at the time of the event.
            name:,
            # When the event happened.
            occurred_at:,
            # Matches `participants[].id`.
            participant_id:,
            # Seconds from meeting start, or null when unavailable.
            relative_ts:,
            # Whether the participant joined or left.
            type:
          )
          end

          sig do
            override.returns(
              {
                is_host: T::Boolean,
                name: T.nilable(String),
                occurred_at: Time,
                participant_id: String,
                relative_ts: T.nilable(Float),
                type:
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Whether the participant joined or left.
          module Type
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            JOIN =
              T.let(
                :join,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::TaggedSymbol
              )
            LEAVE =
              T.let(
                :leave,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::ParticipantEvent::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Participant < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant,
                Telnyx::Internal::AnyHash
              )
            end

          # The meeting platform's ID for this participant connection. Stable while the
          # participant stays connected; a participant who leaves and rejoins can receive a
          # new ID and then appears as a second entry. The same value is used as
          # `participant_id` on participant events and transcript segments.
          sig { returns(String) }
          attr_accessor :id

          # Email of the calendar invitee whose display name matches this participant.
          # Filled only for a session scheduled from a connected calendar, when the name
          # matches exactly one invitee or the organizer, and only for the user who owns
          # that calendar connection. Otherwise null. The match is by display name and is
          # not verified by the meeting platform.
          sig { returns(T.nilable(String)) }
          attr_accessor :email

          # When the participant was first seen joining. Null when the join was not observed
          # and the participant was only seen speaking or chatting.
          sig { returns(T.nilable(Time)) }
          attr_accessor :first_joined_at

          # Whether the participant was a host, using the most recent value seen.
          sig { returns(T::Boolean) }
          attr_accessor :is_host

          # When the participant was last seen leaving. Null when no leave was observed,
          # which is always the case for `present_at_end`.
          sig { returns(T.nilable(Time)) }
          attr_accessor :last_left_at

          # Display name shown in the meeting, using the most recent value seen. Not a
          # verified identity.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # `present`: the session is live and the participant is in the meeting. `left`: a
          # leave was observed. `present_at_end`: the session ended while the participant
          # was still in the meeting, so no leave was observed.
          sig do
            returns(
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Approximate total speaking time, from speech start and stop detection.
          sig { returns(Integer) }
          attr_accessor :talk_time_seconds

          # One participant connection seen in the meeting. The bot itself is not listed.
          sig do
            params(
              id: String,
              email: T.nilable(String),
              first_joined_at: T.nilable(Time),
              is_host: T::Boolean,
              last_left_at: T.nilable(Time),
              name: T.nilable(String),
              status:
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::OrSymbol,
              talk_time_seconds: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # The meeting platform's ID for this participant connection. Stable while the
            # participant stays connected; a participant who leaves and rejoins can receive a
            # new ID and then appears as a second entry. The same value is used as
            # `participant_id` on participant events and transcript segments.
            id:,
            # Email of the calendar invitee whose display name matches this participant.
            # Filled only for a session scheduled from a connected calendar, when the name
            # matches exactly one invitee or the organizer, and only for the user who owns
            # that calendar connection. Otherwise null. The match is by display name and is
            # not verified by the meeting platform.
            email:,
            # When the participant was first seen joining. Null when the join was not observed
            # and the participant was only seen speaking or chatting.
            first_joined_at:,
            # Whether the participant was a host, using the most recent value seen.
            is_host:,
            # When the participant was last seen leaving. Null when no leave was observed,
            # which is always the case for `present_at_end`.
            last_left_at:,
            # Display name shown in the meeting, using the most recent value seen. Not a
            # verified identity.
            name:,
            # `present`: the session is live and the participant is in the meeting. `left`: a
            # leave was observed. `present_at_end`: the session ended while the participant
            # was still in the meeting, so no leave was observed.
            status:,
            # Approximate total speaking time, from speech start and stop detection.
            talk_time_seconds:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                email: T.nilable(String),
                first_joined_at: T.nilable(Time),
                is_host: T::Boolean,
                last_left_at: T.nilable(Time),
                name: T.nilable(String),
                status:
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol,
                talk_time_seconds: Integer
              }
            )
          end
          def to_hash
          end

          # `present`: the session is live and the participant is in the meeting. `left`: a
          # leave was observed. `present_at_end`: the session ended while the participant
          # was still in the meeting, so no leave was observed.
          module Status
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PRESENT =
              T.let(
                :present,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol
              )
            LEFT =
              T.let(
                :left,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol
              )
            PRESENT_AT_END =
              T.let(
                :present_at_end,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Participant::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # Detected meeting platform.
        module Platform
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ZOOM =
            T.let(
              :zoom,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
            )
          GOOGLE_MEET =
            T.let(
              :google_meet,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
            )
          TEAMS =
            T.let(
              :teams,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
            )
          WEBEX =
            T.let(
              :webex,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
            )
          UNKNOWN =
            T.let(
              :unknown,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Platform::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Session lifecycle status, as on the retrieve operation.
        module Status
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SCHEDULED =
            T.let(
              :scheduled,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          JOINING =
            T.let(
              :joining,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          WAITING_FOR_ADMISSION =
            T.let(
              :waiting_for_admission,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          ACTIVE =
            T.let(
              :active,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          LEAVING =
            T.let(
              :leaving,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          ENDED =
            T.let(
              :ended,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :failed,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )
          ADMISSION_DENIED =
            T.let(
              :admission_denied,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Where `title` came from. `calendar` is the title of the calendar event the
        # session was scheduled from. `meeting` is the title the meeting showed the bot
        # after it joined, which can be a generic platform title. Null when `title` is
        # null.
        module TitleSource
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CALENDAR =
            T.let(
              :calendar,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::TaggedSymbol
            )
          MEETING =
            T.let(
              :meeting,
              Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::Models::MeetingSessionRetrieveMeetingResponse::Data::TitleSource::TaggedSymbol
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
