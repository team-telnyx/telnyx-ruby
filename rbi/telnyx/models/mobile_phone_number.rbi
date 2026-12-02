# typed: strong

module Telnyx
  module Models
    class MobilePhoneNumber < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::MobilePhoneNumber, Telnyx::Internal::AnyHash)
        end

      # The call forwarding settings for this mobile phone number. Call forwarding is
      # the same feature as on SIP trunking phone numbers.
      sig { returns(T.nilable(Telnyx::MobilePhoneNumber::CallForwarding)) }
      attr_reader :call_forwarding

      sig do
        params(
          call_forwarding: Telnyx::MobilePhoneNumber::CallForwarding::OrHash
        ).void
      end
      attr_writer :call_forwarding

      sig { returns(T.nilable(Telnyx::MobilePhoneNumber::CallRecording)) }
      attr_reader :call_recording

      sig do
        params(
          call_recording: Telnyx::MobilePhoneNumber::CallRecording::OrHash
        ).void
      end
      attr_writer :call_recording

      # Indicates if caller ID name is enabled.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :caller_id_name_enabled

      sig { params(caller_id_name_enabled: T::Boolean).void }
      attr_writer :caller_id_name_enabled

      sig { returns(T.nilable(Telnyx::MobilePhoneNumber::CnamListing)) }
      attr_reader :cnam_listing

      sig do
        params(
          cnam_listing: Telnyx::MobilePhoneNumber::CnamListing::OrHash
        ).void
      end
      attr_writer :cnam_listing

      # The ID of the connection associated with this number.
      sig { returns(T.nilable(String)) }
      attr_accessor :connection_id

      # A customer reference string.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_reference

      sig { returns(T.nilable(Telnyx::MobilePhoneNumber::Inbound)) }
      attr_reader :inbound

      sig { params(inbound: Telnyx::MobilePhoneNumber::Inbound::OrHash).void }
      attr_writer :inbound

      # The inbound call screening setting.
      sig do
        returns(
          T.nilable(
            Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
          )
        )
      end
      attr_accessor :inbound_call_screening

      # The noise suppression setting.
      sig do
        returns(
          T.nilable(Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol)
        )
      end
      attr_reader :noise_suppression

      sig do
        params(
          noise_suppression:
            Telnyx::MobilePhoneNumber::NoiseSuppression::OrSymbol
        ).void
      end
      attr_writer :noise_suppression

      sig { returns(T.nilable(Telnyx::MobilePhoneNumber::Outbound)) }
      attr_reader :outbound

      sig { params(outbound: Telnyx::MobilePhoneNumber::Outbound::OrHash).void }
      attr_writer :outbound

      # A list of tags associated with the number.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Identifies the resource.
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # The name of the connection.
      sig { returns(T.nilable(String)) }
      attr_accessor :connection_name

      # The type of the connection.
      sig { returns(T.nilable(String)) }
      attr_accessor :connection_type

      # The ISO 3166-1 alpha-2 country code of the number.
      sig { returns(T.nilable(String)) }
      attr_reader :country_iso_alpha2

      sig { params(country_iso_alpha2: String).void }
      attr_writer :country_iso_alpha2

      # ISO 8601 formatted date indicating when the resource was created.
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # Indicates if mobile voice is enabled.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :mobile_voice_enabled

      sig { params(mobile_voice_enabled: T::Boolean).void }
      attr_writer :mobile_voice_enabled

      # The +E.164-formatted phone number.
      sig { returns(T.nilable(String)) }
      attr_reader :phone_number

      sig { params(phone_number: String).void }
      attr_writer :phone_number

      # Identifies the type of the resource.
      sig { returns(T.nilable(String)) }
      attr_reader :record_type

      sig { params(record_type: String).void }
      attr_writer :record_type

      # The ID of the SIM card associated with this number.
      sig { returns(T.nilable(String)) }
      attr_reader :sim_card_id

      sig { params(sim_card_id: String).void }
      attr_writer :sim_card_id

      # The status of the phone number.
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # ISO 8601 formatted date indicating when the resource was last updated.
      sig { returns(T.nilable(Time)) }
      attr_reader :updated_at

      sig { params(updated_at: Time).void }
      attr_writer :updated_at

      sig do
        params(
          id: String,
          call_forwarding: Telnyx::MobilePhoneNumber::CallForwarding::OrHash,
          call_recording: Telnyx::MobilePhoneNumber::CallRecording::OrHash,
          caller_id_name_enabled: T::Boolean,
          cnam_listing: Telnyx::MobilePhoneNumber::CnamListing::OrHash,
          connection_id: T.nilable(String),
          connection_name: T.nilable(String),
          connection_type: T.nilable(String),
          country_iso_alpha2: String,
          created_at: Time,
          customer_reference: T.nilable(String),
          inbound: Telnyx::MobilePhoneNumber::Inbound::OrHash,
          inbound_call_screening:
            T.nilable(
              Telnyx::MobilePhoneNumber::InboundCallScreening::OrSymbol
            ),
          mobile_voice_enabled: T::Boolean,
          noise_suppression:
            Telnyx::MobilePhoneNumber::NoiseSuppression::OrSymbol,
          outbound: Telnyx::MobilePhoneNumber::Outbound::OrHash,
          phone_number: String,
          record_type: String,
          sim_card_id: String,
          status: String,
          tags: T::Array[String],
          updated_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        # Identifies the resource.
        id: nil,
        # The call forwarding settings for this mobile phone number. Call forwarding is
        # the same feature as on SIP trunking phone numbers.
        call_forwarding: nil,
        call_recording: nil,
        # Indicates if caller ID name is enabled.
        caller_id_name_enabled: nil,
        cnam_listing: nil,
        # The ID of the connection associated with this number.
        connection_id: nil,
        # The name of the connection.
        connection_name: nil,
        # The type of the connection.
        connection_type: nil,
        # The ISO 3166-1 alpha-2 country code of the number.
        country_iso_alpha2: nil,
        # ISO 8601 formatted date indicating when the resource was created.
        created_at: nil,
        # A customer reference string.
        customer_reference: nil,
        inbound: nil,
        # The inbound call screening setting.
        inbound_call_screening: nil,
        # Indicates if mobile voice is enabled.
        mobile_voice_enabled: nil,
        # The noise suppression setting.
        noise_suppression: nil,
        outbound: nil,
        # The +E.164-formatted phone number.
        phone_number: nil,
        # Identifies the type of the resource.
        record_type: nil,
        # The ID of the SIM card associated with this number.
        sim_card_id: nil,
        # The status of the phone number.
        status: nil,
        # A list of tags associated with the number.
        tags: nil,
        # ISO 8601 formatted date indicating when the resource was last updated.
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            call_forwarding: Telnyx::MobilePhoneNumber::CallForwarding,
            call_recording: Telnyx::MobilePhoneNumber::CallRecording,
            caller_id_name_enabled: T::Boolean,
            cnam_listing: Telnyx::MobilePhoneNumber::CnamListing,
            connection_id: T.nilable(String),
            connection_name: T.nilable(String),
            connection_type: T.nilable(String),
            country_iso_alpha2: String,
            created_at: Time,
            customer_reference: T.nilable(String),
            inbound: Telnyx::MobilePhoneNumber::Inbound,
            inbound_call_screening:
              T.nilable(
                Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
              ),
            mobile_voice_enabled: T::Boolean,
            noise_suppression:
              Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol,
            outbound: Telnyx::MobilePhoneNumber::Outbound,
            phone_number: String,
            record_type: String,
            sim_card_id: String,
            status: String,
            tags: T::Array[String],
            updated_at: Time
          }
        )
      end
      def to_hash
      end

      class CallForwarding < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MobilePhoneNumber::CallForwarding,
              Telnyx::Internal::AnyHash
            )
          end

        # Indicates whether call forwarding is enabled for this number. Call forwarding
        # takes effect when forwards_to and forwarding_type are set.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :call_forwarding_enabled

        sig { params(call_forwarding_enabled: T::Boolean).void }
        attr_writer :call_forwarding_enabled

        # Call forwarding type. 'forwards_to' must be set for this to have an effect.
        sig do
          returns(
            T.nilable(
              Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::TaggedSymbol
            )
          )
        end
        attr_accessor :forwarding_type

        # The phone number to which inbound calls to this number are forwarded. Inbound
        # calls will not be forwarded if this field is left blank. If set, must be a
        # +E.164-formatted phone number.
        sig { returns(T.nilable(String)) }
        attr_accessor :forwards_to

        # The call forwarding settings for this mobile phone number. Call forwarding is
        # the same feature as on SIP trunking phone numbers.
        sig do
          params(
            call_forwarding_enabled: T::Boolean,
            forwarding_type:
              T.nilable(
                Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::OrSymbol
              ),
            forwards_to: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Indicates whether call forwarding is enabled for this number. Call forwarding
          # takes effect when forwards_to and forwarding_type are set.
          call_forwarding_enabled: nil,
          # Call forwarding type. 'forwards_to' must be set for this to have an effect.
          forwarding_type: nil,
          # The phone number to which inbound calls to this number are forwarded. Inbound
          # calls will not be forwarded if this field is left blank. If set, must be a
          # +E.164-formatted phone number.
          forwards_to: nil
        )
        end

        sig do
          override.returns(
            {
              call_forwarding_enabled: T::Boolean,
              forwarding_type:
                T.nilable(
                  Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::TaggedSymbol
                ),
              forwards_to: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # Call forwarding type. 'forwards_to' must be set for this to have an effect.
        module ForwardingType
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ALWAYS =
            T.let(
              :always,
              Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::TaggedSymbol
            )
          ON_FAILURE =
            T.let(
              :"on-failure",
              Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::MobilePhoneNumber::CallForwarding::ForwardingType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class CallRecording < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MobilePhoneNumber::CallRecording,
              Telnyx::Internal::AnyHash
            )
          end

        sig do
          returns(
            T.nilable(
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::TaggedSymbol
            )
          )
        end
        attr_reader :inbound_call_recording_channels

        sig do
          params(
            inbound_call_recording_channels:
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::OrSymbol
          ).void
        end
        attr_writer :inbound_call_recording_channels

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :inbound_call_recording_enabled

        sig { params(inbound_call_recording_enabled: T::Boolean).void }
        attr_writer :inbound_call_recording_enabled

        sig do
          returns(
            T.nilable(
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::TaggedSymbol
            )
          )
        end
        attr_reader :inbound_call_recording_format

        sig do
          params(
            inbound_call_recording_format:
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::OrSymbol
          ).void
        end
        attr_writer :inbound_call_recording_format

        sig do
          params(
            inbound_call_recording_channels:
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::OrSymbol,
            inbound_call_recording_enabled: T::Boolean,
            inbound_call_recording_format:
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          inbound_call_recording_channels: nil,
          inbound_call_recording_enabled: nil,
          inbound_call_recording_format: nil
        )
        end

        sig do
          override.returns(
            {
              inbound_call_recording_channels:
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::TaggedSymbol,
              inbound_call_recording_enabled: T::Boolean,
              inbound_call_recording_format:
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module InboundCallRecordingChannels
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SINGLE =
            T.let(
              :single,
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::TaggedSymbol
            )
          DUAL =
            T.let(
              :dual,
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingChannels::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module InboundCallRecordingFormat
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WAV =
            T.let(
              :wav,
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::TaggedSymbol
            )
          MP3 =
            T.let(
              :mp3,
              Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Telnyx::MobilePhoneNumber::CallRecording::InboundCallRecordingFormat::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class CnamListing < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MobilePhoneNumber::CnamListing,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :cnam_listing_details

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :cnam_listing_enabled

        sig { params(cnam_listing_enabled: T::Boolean).void }
        attr_writer :cnam_listing_enabled

        sig do
          params(
            cnam_listing_details: T.nilable(String),
            cnam_listing_enabled: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(cnam_listing_details: nil, cnam_listing_enabled: nil)
        end

        sig do
          override.returns(
            {
              cnam_listing_details: T.nilable(String),
              cnam_listing_enabled: T::Boolean
            }
          )
        end
        def to_hash
        end
      end

      class Inbound < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::MobilePhoneNumber::Inbound, Telnyx::Internal::AnyHash)
          end

        # The ID of the app that will intercept inbound calls.
        sig { returns(T.nilable(String)) }
        attr_accessor :interception_app_id

        # The name of the app that will intercept inbound calls.
        sig { returns(T.nilable(String)) }
        attr_accessor :interception_app_name

        sig do
          params(
            interception_app_id: T.nilable(String),
            interception_app_name: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of the app that will intercept inbound calls.
          interception_app_id: nil,
          # The name of the app that will intercept inbound calls.
          interception_app_name: nil
        )
        end

        sig do
          override.returns(
            {
              interception_app_id: T.nilable(String),
              interception_app_name: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      # The inbound call screening setting.
      module InboundCallScreening
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::MobilePhoneNumber::InboundCallScreening)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DISABLED =
          T.let(
            :disabled,
            Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
          )
        REJECT_CALLS =
          T.let(
            :reject_calls,
            Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
          )
        FLAG_CALLS =
          T.let(
            :flag_calls,
            Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::MobilePhoneNumber::InboundCallScreening::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # The noise suppression setting.
      module NoiseSuppression
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::MobilePhoneNumber::NoiseSuppression)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        INBOUND =
          T.let(
            :inbound,
            Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol
          )
        OUTBOUND =
          T.let(
            :outbound,
            Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol
          )
        BOTH =
          T.let(
            :both,
            Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol
          )
        DISABLED =
          T.let(
            :disabled,
            Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Telnyx::MobilePhoneNumber::NoiseSuppression::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Outbound < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::MobilePhoneNumber::Outbound,
              Telnyx::Internal::AnyHash
            )
          end

        # The ID of the app that will intercept outbound calls.
        sig { returns(T.nilable(String)) }
        attr_accessor :interception_app_id

        # The name of the app that will intercept outbound calls.
        sig { returns(T.nilable(String)) }
        attr_accessor :interception_app_name

        sig do
          params(
            interception_app_id: T.nilable(String),
            interception_app_name: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of the app that will intercept outbound calls.
          interception_app_id: nil,
          # The name of the app that will intercept outbound calls.
          interception_app_name: nil
        )
        end

        sig do
          override.returns(
            {
              interception_app_id: T.nilable(String),
              interception_app_name: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
