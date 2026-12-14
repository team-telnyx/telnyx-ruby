# typed: strong

module Telnyx
  module Resources
    # FQDN connection operations
    class FqdnConnections
      # FQDN connection operations
      sig { returns(Telnyx::Resources::FqdnConnections::FqdnAuthentication) }
      attr_reader :fqdn_authentication

      # Creates a new FQDN-based SIP connection. FQDN connections authenticate by your
      # registered domain names rather than static IP addresses.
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
          inbound: Telnyx::InboundFqdn::OrHash,
          ios_push_credential_id: T.nilable(String),
          jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash,
          microsoft_teams_sbc: T::Boolean,
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol,
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash,
          onnet_t38_passthrough_enabled: T::Boolean,
          outbound: Telnyx::OutboundFqdn::OrHash,
          rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash,
          tags: T::Array[String],
          transfer_caller_id:
            Telnyx::FqdnConnectionCreateParams::TransferCallerID::OrSymbol,
          transport_protocol: Telnyx::TransportProtocol::OrSymbol,
          webhook_api_version: Telnyx::WebhookAPIVersion::OrSymbol,
          webhook_event_failover_url: T.nilable(String),
          webhook_event_url: String,
          webhook_timeout_secs: T.nilable(Integer),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FqdnConnectionCreateResponse)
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
        inbound: nil,
        # The uuid of the push credential for Ios
        ios_push_credential_id: nil,
        # Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams
        # of SIP Trunking calls. The feature is off unless enabled. You may define min and
        # max values in msec for customized buffering behaviors. Larger values add latency
        # but tolerate more jitter, while smaller values reduce latency but are more
        # sensitive to jitter and reordering.
        jitter_buffer: nil,
        # When enabled, the connection will be created for Microsoft Teams Direct Routing.
        # A \*.mstsbc.telnyx.tech FQDN will be created for the connection automatically.
        microsoft_teams_sbc: nil,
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
        rtcp_settings: nil,
        # Tags associated with the connection.
        tags: nil,
        # Selects the caller ID presented to the destination of a SIP REFER transfer:
        # from-transferee uses the number of the party being transferred, from-transferor
        # the number of the party initiating the transfer. Optional; defaults to
        # from-transferee when omitted on creation. Only from-transferee and
        # from-transferor are accepted; null and other values are rejected. This API
        # provisions the preference; dialplan behavior is implemented separately.
        transfer_caller_id: nil,
        # One of UDP, TLS, or TCP. Applies only to connections with IP authentication or
        # FQDN authentication.
        transport_protocol: nil,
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

      # Retrieves the details of an existing FQDN connection.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FqdnConnectionRetrieveResponse)
      end
      def retrieve(
        # Identifies the resource.
        id,
        request_options: {}
      )
      end

      # Updates settings of an existing FQDN connection.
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
          default_on_hold_comfort_noise_enabled: T::Boolean,
          dtmf_type: Telnyx::DtmfType::OrSymbol,
          encode_contact_header_enabled: T::Boolean,
          encrypted_media: T.nilable(Telnyx::EncryptedMedia::OrSymbol),
          inbound: Telnyx::InboundFqdn::OrHash,
          ios_push_credential_id: T.nilable(String),
          jitter_buffer: Telnyx::ConnectionJitterBuffer::OrHash,
          noise_suppression: Telnyx::ConnectionNoiseSuppression::OrSymbol,
          noise_suppression_details:
            Telnyx::ConnectionNoiseSuppressionDetails::OrHash,
          onnet_t38_passthrough_enabled: T::Boolean,
          outbound: Telnyx::OutboundFqdn::OrHash,
          rtcp_settings: Telnyx::ConnectionRtcpSettings::OrHash,
          tags: T::Array[String],
          transfer_caller_id:
            Telnyx::FqdnConnectionUpdateParams::TransferCallerID::OrSymbol,
          transport_protocol: Telnyx::TransportProtocol::OrSymbol,
          webhook_api_version: Telnyx::WebhookAPIVersion::OrSymbol,
          webhook_event_failover_url: T.nilable(String),
          webhook_event_url: String,
          webhook_timeout_secs: T.nilable(Integer),
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FqdnConnectionUpdateResponse)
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
        # Whether conversation persistence is enabled for this connection. When enabled,
        # calls handled by the connection are transcribed, stored, and indexed. Defaults
        # to false.
        conversation_persistence: nil,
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
        # Enable on-net T38 if you prefer that the sender and receiver negotiate T38
        # directly when both are on the Telnyx network. If this is disabled, Telnyx will
        # be able to use T38 on just one leg of the call according to each leg's settings.
        onnet_t38_passthrough_enabled: nil,
        outbound: nil,
        rtcp_settings: nil,
        # Tags associated with the connection.
        tags: nil,
        # Selects the caller ID presented to the destination of a SIP REFER transfer:
        # from-transferee uses the number of the party being transferred, from-transferor
        # the number of the party initiating the transfer. Optional; omitting this field
        # preserves the saved value. Only from-transferee and from-transferor are
        # accepted; null and other values are rejected. This API provisions the
        # preference; dialplan behavior is implemented separately.
        transfer_caller_id: nil,
        # One of UDP, TLS, or TCP. Applies only to connections with IP authentication or
        # FQDN authentication.
        transport_protocol: nil,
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

      # Returns a list of your FQDN connections.
      sig do
        params(
          filter: Telnyx::FqdnConnectionListParams::Filter::OrHash,
          page_number: Integer,
          page_size: Integer,
          sort: Telnyx::FqdnConnectionListParams::Sort::OrSymbol,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(
          Telnyx::Internal::DefaultFlatPagination[Telnyx::FqdnConnection]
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

      # Permanently deletes the specified FQDN connection from your account.
      sig do
        params(
          id: String,
          request_options: Telnyx::RequestOptions::OrHash
        ).returns(Telnyx::Models::FqdnConnectionDeleteResponse)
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
