# typed: strong

module Telnyx
  module Resources
    # UAC connection operations
    class UacConnections
      # UAC connection operations
      sig { returns(Telnyx::Resources::UacConnections::Actions) }
      attr_reader :actions

      # Creates a UAC connection. A UAC (User Agent Client) Connection registers Telnyx
      # to your PBX — the opposite of a standard SIP trunk, where the PBX registers to
      # Telnyx. Use UAC when your PBX doesn’t support outbound SIP registration or you
      # need Telnyx to maintain the registration.
      sig do
        params(
          connection_name: String,
          active: T::Boolean,
          anchorsite_override: Telnyx::AnchorsiteOverride::OrSymbol,
          android_push_credential_id: T.nilable(String),
          bridge_generate_comfort_noise_on_cn: T::Boolean,
          call_cost_in_webhooks: T::Boolean,
          confirm_blind_transfer: T::Boolean,
          default_on_hold_comfort_noise_enabled: T::Boolean,
          dtmf_type: Telnyx::DtmfType::OrSymbol,
          encode_contact_header_enabled: T::Boolean,
          encrypted_media: T.nilable(Telnyx::EncryptedMedia::OrSymbol),
          external_uac_settings: Telnyx::UacExternalSettings::OrHash,
          inbound: Telnyx::UacInboundRequest::OrHash,
          internal_uac_settings: Telnyx::UacInternalSettings::OrHash,
          ios_push_credential_id: T.nilable(String),
          jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash,
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol,
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash,
          onnet_t38_passthrough_enabled: T::Boolean,
          outbound: Telnyx::UacOutbound::OrHash,
          password: String,
          rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash,
          sip_uri_calling_preference:
            Telnyx::UacConnectionCreateParams::SipUriCallingPreference::OrSymbol,
          tags: T::Array[String],
          user_name: String,
          webhook_api_version:
            Telnyx::UacConnectionCreateParams::WebhookAPIVersion::OrSymbol,
          webhook_event_failover_url: T.nilable(String),
          webhook_event_url: String,
          webhook_timeout_secs: T.nilable(Integer),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UacConnectionCreateResponse)
      end
      def create(
        # A user-assigned name to help manage the connection.
        connection_name:,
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
        # hold. Optional; defaults to false when omitted on creation. Only JSON true and
        # false are accepted; null and non-boolean values are rejected. This preference is
        # independent of default_on_hold_comfort_noise_enabled and does not modify that
        # setting. This API provisions the preference; call-processing behavior is
        # implemented separately.
        bridge_generate_comfort_noise_on_cn: nil,
        # Specifies if call cost webhooks should be sent for this connection.
        call_cost_in_webhooks: nil,
        # Whether confirmed blind-transfer handling is requested for this SIP connection.
        # Optional. Defaults to false when omitted on creation. Only JSON true and false
        # are accepted. Null and non-boolean values return HTTP 422. Call handling depends
        # on runtime support.
        confirm_blind_transfer: nil,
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
        # External SIP peer settings used by Telnyx when registering to your PBX and
        # routing outbound calls.
        external_uac_settings: nil,
        # Inbound settings that can be supplied when creating or updating a UAC
        # connection. The SIP subdomain fields returned in UAC connection responses are
        # generated by Telnyx and are not accepted as request parameters.
        inbound: nil,
        # Internal Telnyx-side settings for a UAC connection.
        internal_uac_settings: nil,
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
        # long.
        password: nil,
        rtcp_settings: nil,
        # This feature enables inbound SIP URI calls to your Credential Auth Connection.
        # If enabled for all (unrestricted) then anyone who calls the SIP URI
        # <your-username>@telnyx.com will be connected to your Connection. You can also
        # choose to allow only calls that are originated on any Connections under your
        # account (internal).
        sip_uri_calling_preference: nil,
        # Tags associated with the connection.
        tags: nil,
        # The user name to be used as part of the credentials. Must be 4-32 characters
        # long and alphanumeric values only (no spaces or special characters).
        user_name: nil,
        # Determines which webhook format will be used, Telnyx API v1, v2 or texml. Note -
        # texml can only be set when the outbound object parameter call_parking_enabled is
        # included and set to true.
        webhook_api_version: nil,
        # The failover URL where webhooks related to this connection will be sent if
        # sending to the primary URL fails. Must include a scheme, such as 'https'.
        webhook_event_failover_url: nil,
        # The URL where webhooks related to this connection will be sent. Must include a
        # scheme, such as 'https'.
        webhook_event_url: nil,
        # Specifies how many seconds to wait before timing out a webhook.
        webhook_timeout_secs: nil,
        request_options: {}
      )
      end

      # Retrieves the details of an existing UAC connection.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UacConnectionRetrieveResponse)
      end
      def retrieve(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Updates settings of an existing UAC connection.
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
          default_on_hold_comfort_noise_enabled: T::Boolean,
          dtmf_type: Telnyx::DtmfType::OrSymbol,
          encode_contact_header_enabled: T::Boolean,
          encrypted_media: T.nilable(Telnyx::EncryptedMedia::OrSymbol),
          external_uac_settings: Telnyx::UacExternalSettings::OrHash,
          inbound: Telnyx::UacInboundRequest::OrHash,
          internal_uac_settings: Telnyx::UacInternalSettings::OrHash,
          ios_push_credential_id: T.nilable(String),
          jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash,
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol,
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash,
          onnet_t38_passthrough_enabled: T::Boolean,
          outbound: Telnyx::UacOutbound::OrHash,
          password: String,
          rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash,
          sip_uri_calling_preference:
            Telnyx::UacConnectionUpdateParams::SipUriCallingPreference::OrSymbol,
          tags: T::Array[String],
          user_name: String,
          webhook_api_version:
            Telnyx::UacConnectionUpdateParams::WebhookAPIVersion::OrSymbol,
          webhook_event_failover_url: T.nilable(String),
          webhook_event_url: String,
          webhook_timeout_secs: T.nilable(Integer),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UacConnectionUpdateResponse)
      end
      def update(
        # Identifies the resource.
        id,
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
        # hold. Optional; omitting this field preserves the saved value. Only JSON true
        # and false are accepted; null and non-boolean values are rejected. This
        # preference is independent of default_on_hold_comfort_noise_enabled and does not
        # modify that setting. This API provisions the preference; call-processing
        # behavior is implemented separately.
        bridge_generate_comfort_noise_on_cn: nil,
        # Specifies if call cost webhooks should be sent for this connection.
        call_cost_in_webhooks: nil,
        # Whether confirmed blind-transfer handling is requested for this SIP connection.
        # Optional. Omit this field to keep the saved value, or send false to disable the
        # preference. Only JSON true and false are accepted. Null and non-boolean values
        # return HTTP 422. Call handling depends on runtime support.
        confirm_blind_transfer: nil,
        # A user-assigned name to help manage the connection.
        connection_name: nil,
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
        # External SIP peer settings used by Telnyx when registering to your PBX and
        # routing outbound calls.
        external_uac_settings: nil,
        # Inbound settings that can be supplied when creating or updating a UAC
        # connection. The SIP subdomain fields returned in UAC connection responses are
        # generated by Telnyx and are not accepted as request parameters.
        inbound: nil,
        # Internal Telnyx-side settings for a UAC connection.
        internal_uac_settings: nil,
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
        # long.
        password: nil,
        rtcp_settings: nil,
        # This feature enables inbound SIP URI calls to your Credential Auth Connection.
        # If enabled for all (unrestricted) then anyone who calls the SIP URI
        # <your-username>@telnyx.com will be connected to your Connection. You can also
        # choose to allow only calls that are originated on any Connections under your
        # account (internal).
        sip_uri_calling_preference: nil,
        # Tags associated with the connection.
        tags: nil,
        # The user name to be used as part of the credentials. Must be 4-32 characters
        # long and alphanumeric values only (no spaces or special characters).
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
        webhook_timeout_secs: nil,
        request_options: {}
      )
      end

      # Returns a list of your UAC connections. A UAC (User Agent Client) Connection
      # registers Telnyx to your PBX — the opposite of a standard SIP trunk, where the
      # PBX registers to Telnyx. Use UAC when your PBX doesn’t support outbound SIP
      # registration or you need Telnyx to maintain the registration.
      sig do
        params(
          filter: Telnyx::UacConnectionListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::UacConnectionListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::UacConnection]
        )
      end
      def list(
        # Consolidated filter parameter (deepObject style). Originally:
        # filter[connection_name], filter[fqdn], filter[outbound_voice_profile_id],
        # filter[outbound.outbound_voice_profile_id]
        filter: nil,
        page_number: nil,
        page_size: nil,
        # Specifies the sort order for results. By default sorting direction is ascending.
        # To have the results sorted in descending order add the <code> -</code>
        # prefix.<br/><br/> That is: <ul>
        #
        #   <li>
        #     <code>connection_name</code>: sorts the result by the
        #     <code>connection_name</code> field in ascending order.
        #   </li>
        #
        #   <li>
        #     <code>-connection_name</code>: sorts the result by the
        #     <code>connection_name</code> field in descending order.
        #   </li>
        # </ul> <br/> If not given, results are sorted by <code>created_at</code> in descending order.
        sort: nil,
        request_options: {}
      )
      end

      # Permanently deletes the specified UAC connection from your account.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::UacConnectionDeleteResponse)
      end
      def delete(
        # Identifies the resource.
        id,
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
