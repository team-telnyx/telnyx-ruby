# typed: strong

module Telnyx
  module Models
    class CredentialConnection < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Telnyx::CredentialConnection, Telnyx::Internal::AnyHash)
        end

      # Identifies the type of resource.
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # Defaults to true
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :active

      sig { params(active: T::Boolean).void }
      attr_writer :active

      # `Latency` directs Telnyx to route media through the site with the lowest
      # round-trip time to the user's connection. Telnyx calculates this time using ICMP
      # ping messages. This can be disabled by specifying a site to handle all media.
      sig { returns(T.nilable(Telnyx::AnchorsiteOverride::TaggedSymbol)) }
      attr_reader :anchorsite_override

      sig do
        params(anchorsite_override: Telnyx::AnchorsiteOverride::OrSymbol).void
      end
      attr_writer :anchorsite_override

      # The uuid of the push credential for Android
      sig { returns(T.nilable(String)) }
      attr_accessor :android_push_credential_id

      # Stores the connection preference for generating silent RTP toward the opposite
      # call leg when comfort-noise packets (CN, payload type 13) are received during
      # hold. Defaults to false and returns the saved value. Only JSON true and false
      # are accepted; null and non-boolean values are rejected. This preference is
      # independent of default_on_hold_comfort_noise_enabled and does not modify that
      # setting. This API provisions the preference; call-processing behavior is
      # implemented separately.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :bridge_generate_comfort_noise_on_cn

      sig { params(bridge_generate_comfort_noise_on_cn: T::Boolean).void }
      attr_writer :bridge_generate_comfort_noise_on_cn

      # Specifies if call cost webhooks should be sent for this connection.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :call_cost_in_webhooks

      sig { params(call_cost_in_webhooks: T::Boolean).void }
      attr_writer :call_cost_in_webhooks

      # Whether confirmed blind-transfer handling is requested for this SIP connection.
      # Returns the saved value. The preference defaults to false on creation. Call
      # handling depends on runtime support.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :confirm_blind_transfer

      sig { params(confirm_blind_transfer: T::Boolean).void }
      attr_writer :confirm_blind_transfer

      sig { returns(T.nilable(String)) }
      attr_reader :connection_name

      sig { params(connection_name: String).void }
      attr_writer :connection_name

      # Whether conversation persistence is enabled for this connection. When enabled,
      # calls handled by the connection are transcribed, stored, and indexed. Defaults
      # to false.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :conversation_persistence

      sig { params(conversation_persistence: T::Boolean).void }
      attr_writer :conversation_persistence

      # ISO-8601 formatted date indicating when the resource was created.
      sig { returns(T.nilable(String)) }
      attr_reader :created_at

      sig { params(created_at: String).void }
      attr_writer :created_at

      # When enabled, Telnyx will generate comfort noise when you place the call on
      # hold. If disabled, you will need to generate comfort noise or on hold music to
      # avoid RTP timeout.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :default_on_hold_comfort_noise_enabled

      sig { params(default_on_hold_comfort_noise_enabled: T::Boolean).void }
      attr_writer :default_on_hold_comfort_noise_enabled

      # Sets the type of DTMF digits sent from Telnyx to this Connection. Note that DTMF
      # digits sent to Telnyx will be accepted in all formats.
      sig { returns(T.nilable(Telnyx::DtmfType::TaggedSymbol)) }
      attr_reader :dtmf_type

      sig { params(dtmf_type: Telnyx::DtmfType::OrSymbol).void }
      attr_writer :dtmf_type

      # Encode the SIP contact header sent by Telnyx to avoid issues for NAT or ALG
      # scenarios.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :encode_contact_header_enabled

      sig { params(encode_contact_header_enabled: T::Boolean).void }
      attr_writer :encode_contact_header_enabled

      # Enable use of SRTP for encryption. Can only be set when the SIP signaling
      # transport protocol is TLS.
      sig { returns(T.nilable(Telnyx::EncryptedMedia::TaggedSymbol)) }
      attr_accessor :encrypted_media

      sig { returns(T.nilable(Telnyx::CredentialInbound)) }
      attr_reader :inbound

      sig { params(inbound: Telnyx::CredentialInbound::OrHash).void }
      attr_writer :inbound

      # The uuid of the push credential for Ios
      sig { returns(T.nilable(String)) }
      attr_accessor :ios_push_credential_id

      # Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams
      # of SIP Trunking calls. The feature is off unless enabled. You may define min and
      # max values in msec for customized buffering behaviors. Larger values add latency
      # but tolerate more jitter, while smaller values reduce latency but are more
      # sensitive to jitter and reordering.
      sig { returns(T.nilable(Telnyx::ConnectionJitterBuffer)) }
      attr_reader :jitter_buffer

      sig { params(jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash).void }
      attr_writer :jitter_buffer

      # Controls when noise suppression is applied to calls. When set to 'inbound',
      # noise suppression is applied to incoming audio. When set to 'outbound', it's
      # applied to outgoing audio. When set to 'both', it's applied in both directions.
      # When set to 'disabled', noise suppression is turned off.
      sig do
        returns(T.nilable(Telnyx::ConnectionNoiseSuppression::TaggedSymbol))
      end
      attr_reader :noise_suppression

      sig do
        params(
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol
        ).void
      end
      attr_writer :noise_suppression

      # Configuration options for noise suppression. These settings are stored
      # regardless of the noise_suppression value, but only take effect when
      # noise_suppression is not 'disabled'. If you disable noise suppression and later
      # re-enable it, the previously configured settings will be used.
      sig { returns(T.nilable(Telnyx::ConnectionNoiseSuppressionDetails)) }
      attr_reader :noise_suppression_details

      sig do
        params(
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash
        ).void
      end
      attr_writer :noise_suppression_details

      # Enable on-net T38 if you prefer the sender and receiver negotiating T38 directly
      # if both are on the Telnyx network. If this is disabled, Telnyx will be able to
      # use T38 on just one leg of the call depending on each leg's settings.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :onnet_t38_passthrough_enabled

      sig { params(onnet_t38_passthrough_enabled: T::Boolean).void }
      attr_writer :onnet_t38_passthrough_enabled

      sig { returns(T.nilable(Telnyx::CredentialOutbound)) }
      attr_reader :outbound

      sig { params(outbound: Telnyx::CredentialOutbound::OrHash).void }
      attr_writer :outbound

      # The password to be used as part of the credentials. Must be 8 to 128 characters
      # long. For primary accounts created on or after September 8, 2026, this password
      # is returned as `********`. The password is returned in full on create, and on
      # update only when that update changed the password. Accounts created before
      # September 8, 2026 are unaffected.
      sig { returns(T.nilable(String)) }
      attr_reader :password

      sig { params(password: String).void }
      attr_writer :password

      # Identifies the type of the resource.
      sig { returns(T.nilable(String)) }
      attr_reader :record_type

      sig { params(record_type: String).void }
      attr_writer :record_type

      sig { returns(T.nilable(Telnyx::ConnectionRtcpSettings)) }
      attr_reader :rtcp_settings

      sig { params(rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash).void }
      attr_writer :rtcp_settings

      # This feature enables inbound SIP URI calls to your Credential Auth Connection.
      # If enabled for all (unrestricted) then anyone who calls the SIP URI
      # <your-username>@telnyx.com will be connected to your Connection. You can also
      # choose to allow only calls that are originated on any Connections under your
      # account (internal).
      sig do
        returns(
          T.nilable(
            Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol
          )
        )
      end
      attr_reader :sip_uri_calling_preference

      sig do
        params(
          sip_uri_calling_preference:
            Telnyx::CredentialConnection::SipUriCallingPreference::OrSymbol
        ).void
      end
      attr_writer :sip_uri_calling_preference

      # Tags associated with the connection.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :tags

      sig { params(tags: T::Array[String]).void }
      attr_writer :tags

      # Selects the caller ID presented to the destination of a SIP REFER transfer:
      # from-transferee uses the number of the party being transferred, from-transferor
      # the number of the party initiating the transfer. Defaults to from-transferee and
      # returns the saved value. Only from-transferee and from-transferor are accepted;
      # null and other values are rejected. This API provisions the preference; dialplan
      # behavior is implemented separately.
      sig do
        returns(
          T.nilable(
            Telnyx::CredentialConnection::TransferCallerID::TaggedSymbol
          )
        )
      end
      attr_reader :transfer_caller_id

      sig do
        params(
          transfer_caller_id:
            Telnyx::CredentialConnection::TransferCallerID::OrSymbol
        ).void
      end
      attr_writer :transfer_caller_id

      # ISO-8601 formatted date indicating when the resource was updated.
      sig { returns(T.nilable(String)) }
      attr_reader :updated_at

      sig { params(updated_at: String).void }
      attr_writer :updated_at

      # The user name to be used as part of the credentials. Must be 4-32 characters
      # long and alphanumeric values only (no spaces or special characters). At least
      # one of the first 5 characters must be a letter.
      sig { returns(T.nilable(String)) }
      attr_reader :user_name

      sig { params(user_name: String).void }
      attr_writer :user_name

      # Determines which webhook format will be used, Telnyx API v1 or v2.
      sig do
        returns(
          T.nilable(
            Telnyx::CredentialConnection::WebhookAPIVersion::TaggedSymbol
          )
        )
      end
      attr_reader :webhook_api_version

      sig do
        params(
          webhook_api_version:
            Telnyx::CredentialConnection::WebhookAPIVersion::OrSymbol
        ).void
      end
      attr_writer :webhook_api_version

      # The failover URL where webhooks related to this connection will be sent if
      # sending to the primary URL fails. Must include a scheme, such as 'https'.
      sig { returns(T.nilable(String)) }
      attr_accessor :webhook_event_failover_url

      # The URL where webhooks related to this connection will be sent. Must include a
      # scheme, such as 'https'.
      sig { returns(T.nilable(String)) }
      attr_reader :webhook_event_url

      sig { params(webhook_event_url: String).void }
      attr_writer :webhook_event_url

      # Specifies how many seconds to wait before timing out a webhook.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :webhook_timeout_secs

      sig do
        params(
          id: String,
          active: T::Boolean,
          anchorsite_override: Telnyx::AnchorsiteOverride::OrSymbol,
          android_push_credential_id: T.nilable(String),
          bridge_generate_comfort_noise_on_cn: T::Boolean,
          call_cost_in_webhooks: T::Boolean,
          confirm_blind_transfer: T::Boolean,
          connection_name: String,
          conversation_persistence: T::Boolean,
          created_at: String,
          default_on_hold_comfort_noise_enabled: T::Boolean,
          dtmf_type: Telnyx::DtmfType::OrSymbol,
          encode_contact_header_enabled: T::Boolean,
          encrypted_media: T.nilable(Telnyx::EncryptedMedia::OrSymbol),
          inbound: Telnyx::CredentialInbound::OrHash,
          ios_push_credential_id: T.nilable(String),
          jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash,
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol,
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash,
          onnet_t38_passthrough_enabled: T::Boolean,
          outbound: Telnyx::CredentialOutbound::OrHash,
          password: String,
          record_type: String,
          rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash,
          sip_uri_calling_preference:
            Telnyx::CredentialConnection::SipUriCallingPreference::OrSymbol,
          tags: T::Array[String],
          transfer_caller_id:
            Telnyx::CredentialConnection::TransferCallerID::OrSymbol,
          updated_at: String,
          user_name: String,
          webhook_api_version:
            Telnyx::CredentialConnection::WebhookAPIVersion::OrSymbol,
          webhook_event_failover_url: T.nilable(String),
          webhook_event_url: String,
          webhook_timeout_secs: T.nilable(Integer)
        ).returns(T.attached_class)
      end
      def self.new(
        # Identifies the type of resource.
        id: nil,
        # Defaults to true
        active: nil,
        # `Latency` directs Telnyx to route media through the site with the lowest
        # round-trip time to the user's connection. Telnyx calculates this time using ICMP
        # ping messages. This can be disabled by specifying a site to handle all media.
        anchorsite_override: nil,
        # The uuid of the push credential for Android
        android_push_credential_id: nil,
        # Stores the connection preference for generating silent RTP toward the opposite
        # call leg when comfort-noise packets (CN, payload type 13) are received during
        # hold. Defaults to false and returns the saved value. Only JSON true and false
        # are accepted; null and non-boolean values are rejected. This preference is
        # independent of default_on_hold_comfort_noise_enabled and does not modify that
        # setting. This API provisions the preference; call-processing behavior is
        # implemented separately.
        bridge_generate_comfort_noise_on_cn: nil,
        # Specifies if call cost webhooks should be sent for this connection.
        call_cost_in_webhooks: nil,
        # Whether confirmed blind-transfer handling is requested for this SIP connection.
        # Returns the saved value. The preference defaults to false on creation. Call
        # handling depends on runtime support.
        confirm_blind_transfer: nil,
        connection_name: nil,
        # Whether conversation persistence is enabled for this connection. When enabled,
        # calls handled by the connection are transcribed, stored, and indexed. Defaults
        # to false.
        conversation_persistence: nil,
        # ISO-8601 formatted date indicating when the resource was created.
        created_at: nil,
        # When enabled, Telnyx will generate comfort noise when you place the call on
        # hold. If disabled, you will need to generate comfort noise or on hold music to
        # avoid RTP timeout.
        default_on_hold_comfort_noise_enabled: nil,
        # Sets the type of DTMF digits sent from Telnyx to this Connection. Note that DTMF
        # digits sent to Telnyx will be accepted in all formats.
        dtmf_type: nil,
        # Encode the SIP contact header sent by Telnyx to avoid issues for NAT or ALG
        # scenarios.
        encode_contact_header_enabled: nil,
        # Enable use of SRTP for encryption. Can only be set when the SIP signaling
        # transport protocol is TLS.
        encrypted_media: nil,
        inbound: nil,
        # The uuid of the push credential for Ios
        ios_push_credential_id: nil,
        # Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams
        # of SIP Trunking calls. The feature is off unless enabled. You may define min and
        # max values in msec for customized buffering behaviors. Larger values add latency
        # but tolerate more jitter, while smaller values reduce latency but are more
        # sensitive to jitter and reordering.
        jitter_buffer: nil,
        # Controls when noise suppression is applied to calls. When set to 'inbound',
        # noise suppression is applied to incoming audio. When set to 'outbound', it's
        # applied to outgoing audio. When set to 'both', it's applied in both directions.
        # When set to 'disabled', noise suppression is turned off.
        noise_suppression: nil,
        # Configuration options for noise suppression. These settings are stored
        # regardless of the noise_suppression value, but only take effect when
        # noise_suppression is not 'disabled'. If you disable noise suppression and later
        # re-enable it, the previously configured settings will be used.
        noise_suppression_details: nil,
        # Enable on-net T38 if you prefer the sender and receiver negotiating T38 directly
        # if both are on the Telnyx network. If this is disabled, Telnyx will be able to
        # use T38 on just one leg of the call depending on each leg's settings.
        onnet_t38_passthrough_enabled: nil,
        outbound: nil,
        # The password to be used as part of the credentials. Must be 8 to 128 characters
        # long. For primary accounts created on or after September 8, 2026, this password
        # is returned as `********`. The password is returned in full on create, and on
        # update only when that update changed the password. Accounts created before
        # September 8, 2026 are unaffected.
        password: nil,
        # Identifies the type of the resource.
        record_type: nil,
        rtcp_settings: nil,
        # This feature enables inbound SIP URI calls to your Credential Auth Connection.
        # If enabled for all (unrestricted) then anyone who calls the SIP URI
        # <your-username>@telnyx.com will be connected to your Connection. You can also
        # choose to allow only calls that are originated on any Connections under your
        # account (internal).
        sip_uri_calling_preference: nil,
        # Tags associated with the connection.
        tags: nil,
        # Selects the caller ID presented to the destination of a SIP REFER transfer:
        # from-transferee uses the number of the party being transferred, from-transferor
        # the number of the party initiating the transfer. Defaults to from-transferee and
        # returns the saved value. Only from-transferee and from-transferor are accepted;
        # null and other values are rejected. This API provisions the preference; dialplan
        # behavior is implemented separately.
        transfer_caller_id: nil,
        # ISO-8601 formatted date indicating when the resource was updated.
        updated_at: nil,
        # The user name to be used as part of the credentials. Must be 4-32 characters
        # long and alphanumeric values only (no spaces or special characters). At least
        # one of the first 5 characters must be a letter.
        user_name: nil,
        # Determines which webhook format will be used, Telnyx API v1 or v2.
        webhook_api_version: nil,
        # The failover URL where webhooks related to this connection will be sent if
        # sending to the primary URL fails. Must include a scheme, such as 'https'.
        webhook_event_failover_url: nil,
        # The URL where webhooks related to this connection will be sent. Must include a
        # scheme, such as 'https'.
        webhook_event_url: nil,
        # Specifies how many seconds to wait before timing out a webhook.
        webhook_timeout_secs: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            active: T::Boolean,
            anchorsite_override: Telnyx::AnchorsiteOverride::TaggedSymbol,
            android_push_credential_id: T.nilable(String),
            bridge_generate_comfort_noise_on_cn: T::Boolean,
            call_cost_in_webhooks: T::Boolean,
            confirm_blind_transfer: T::Boolean,
            connection_name: String,
            conversation_persistence: T::Boolean,
            created_at: String,
            default_on_hold_comfort_noise_enabled: T::Boolean,
            dtmf_type: Telnyx::DtmfType::TaggedSymbol,
            encode_contact_header_enabled: T::Boolean,
            encrypted_media: T.nilable(Telnyx::EncryptedMedia::TaggedSymbol),
            inbound: Telnyx::CredentialInbound,
            ios_push_credential_id: T.nilable(String),
            jitter_buffer: Telnyx::ConnectionJitterBuffer,
            noise_suppression: Telnyx::ConnectionNoiseSuppression::TaggedSymbol,
            noise_suppression_details:
              Telnyx::ConnectionNoiseSuppressionDetails,
            onnet_t38_passthrough_enabled: T::Boolean,
            outbound: Telnyx::CredentialOutbound,
            password: String,
            record_type: String,
            rtcp_settings: Telnyx::ConnectionRtcpSettings,
            sip_uri_calling_preference:
              Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol,
            tags: T::Array[String],
            transfer_caller_id:
              Telnyx::CredentialConnection::TransferCallerID::TaggedSymbol,
            updated_at: String,
            user_name: String,
            webhook_api_version:
              Telnyx::CredentialConnection::WebhookAPIVersion::TaggedSymbol,
            webhook_event_failover_url: T.nilable(String),
            webhook_event_url: String,
            webhook_timeout_secs: T.nilable(Integer)
          }
        )
      end
      def to_hash
      end

      # This feature enables inbound SIP URI calls to your Credential Auth Connection.
      # If enabled for all (unrestricted) then anyone who calls the SIP URI
      # <your-username>@telnyx.com will be connected to your Connection. You can also
      # choose to allow only calls that are originated on any Connections under your
      # account (internal).
      module SipUriCallingPreference
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::CredentialConnection::SipUriCallingPreference)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DISABLED =
          T.let(
            :disabled,
            Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol
          )
        UNRESTRICTED =
          T.let(
            :unrestricted,
            Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol
          )
        INTERNAL =
          T.let(
            :internal,
            Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::CredentialConnection::SipUriCallingPreference::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Selects the caller ID presented to the destination of a SIP REFER transfer:
      # from-transferee uses the number of the party being transferred, from-transferor
      # the number of the party initiating the transfer. Defaults to from-transferee and
      # returns the saved value. Only from-transferee and from-transferor are accepted;
      # null and other values are rejected. This API provisions the preference; dialplan
      # behavior is implemented separately.
      module TransferCallerID
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::CredentialConnection::TransferCallerID)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FROM_TRANSFEREE =
          T.let(
            :"from-transferee",
            Telnyx::CredentialConnection::TransferCallerID::TaggedSymbol
          )
        FROM_TRANSFEROR =
          T.let(
            :"from-transferor",
            Telnyx::CredentialConnection::TransferCallerID::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::CredentialConnection::TransferCallerID::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Determines which webhook format will be used, Telnyx API v1 or v2.
      module WebhookAPIVersion
        extend Telnyx::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Telnyx::CredentialConnection::WebhookAPIVersion)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        V1 =
          T.let(
            :"1",
            Telnyx::CredentialConnection::WebhookAPIVersion::TaggedSymbol
          )
        V2 =
          T.let(
            :"2",
            Telnyx::CredentialConnection::WebhookAPIVersion::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Telnyx::CredentialConnection::WebhookAPIVersion::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
