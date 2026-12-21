# frozen_string_literal: true

module Telnyx
  module Resources
    # FQDN connection operations
    class FqdnConnections
      # FQDN connection operations
      # @return [Telnyx::Resources::FqdnConnections::FqdnAuthentication]
      attr_reader :fqdn_authentication

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::FqdnConnectionCreateParams} for more details.
      #
      # Creates a new FQDN-based SIP connection. FQDN connections authenticate by your
      # registered domain names rather than static IP addresses.
      #
      # @overload create(connection_name:, active: nil, anchorsite_override: nil, android_push_credential_id: nil, bridge_generate_comfort_noise_on_cn: nil, call_cost_in_webhooks: nil, confirm_blind_transfer: nil, default_on_hold_comfort_noise_enabled: nil, dtmf_type: nil, encode_contact_header_enabled: nil, encrypted_media: nil, inbound: nil, ios_push_credential_id: nil, jitter_buffer: nil, microsoft_teams_sbc: nil, noise_suppression: nil, noise_suppression_details: nil, onnet_t38_passthrough_enabled: nil, outbound: nil, rtcp_settings: nil, tags: nil, transfer_caller_id: nil, transport_protocol: nil, webhook_api_version: nil, webhook_event_failover_url: nil, webhook_event_url: nil, webhook_timeout_secs: nil, request_options: {})
      #
      # @param connection_name [String] A user-assigned name to help manage the connection.
      #
      # @param active [Boolean] Defaults to true
      #
      # @param anchorsite_override [Symbol, Telnyx::Models::AnchorsiteOverride] `Latency` directs Telnyx to route media through the site with the lowest round-t
      #
      # @param android_push_credential_id [String, nil] The uuid of the push credential for Android
      #
      # @param bridge_generate_comfort_noise_on_cn [Boolean] Stores the connection preference for generating silent RTP toward the opposite c
      #
      # @param call_cost_in_webhooks [Boolean] Specifies if call cost webhooks should be sent for this connection.
      #
      # @param confirm_blind_transfer [Boolean] Whether confirmed blind-transfer handling is requested for this SIP connection.
      #
      # @param default_on_hold_comfort_noise_enabled [Boolean] When enabled, Telnyx will generate comfort noise when you place the call on hold
      #
      # @param dtmf_type [Symbol, Telnyx::Models::DtmfType] Sets the type of DTMF digits sent from Telnyx to this Connection. Note that DTMF
      #
      # @param encode_contact_header_enabled [Boolean] Encode the SIP contact header sent by Telnyx to avoid issues for NAT or ALG scen
      #
      # @param encrypted_media [Symbol, Telnyx::Models::EncryptedMedia, nil] Enable use of SRTP for encryption. Can only be set when the SIP signaling transp
      #
      # @param inbound [Telnyx::Models::InboundFqdn]
      #
      # @param ios_push_credential_id [String, nil] The uuid of the push credential for Ios
      #
      # @param jitter_buffer [Telnyx::Models::ConnectionJitterBuffer] Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams o
      #
      # @param microsoft_teams_sbc [Boolean] When enabled, the connection will be created for Microsoft Teams Direct Routing.
      #
      # @param noise_suppression [Symbol, Telnyx::Models::ConnectionNoiseSuppression] Controls when noise suppression is applied to calls. When set to 'inbound', nois
      #
      # @param noise_suppression_details [Telnyx::Models::ConnectionNoiseSuppressionDetails] Configuration options for noise suppression. These settings are stored regardles
      #
      # @param onnet_t38_passthrough_enabled [Boolean] Enable on-net T38 if you prefer the sender and receiver negotiating T38 directly
      #
      # @param outbound [Telnyx::Models::OutboundFqdn]
      #
      # @param rtcp_settings [Telnyx::Models::ConnectionRtcpSettings]
      #
      # @param tags [Array<String>] Tags associated with the connection.
      #
      # @param transfer_caller_id [Symbol, Telnyx::Models::FqdnConnectionCreateParams::TransferCallerID] Selects the caller ID presented to the destination of a SIP REFER transfer: from
      #
      # @param transport_protocol [Symbol, Telnyx::Models::TransportProtocol] One of UDP, TLS, or TCP. Applies only to connections with IP authentication or F
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1 or v2.
      #
      # @param webhook_event_failover_url [String, nil] The failover URL where webhooks related to this connection will be sent if sendi
      #
      # @param webhook_event_url [String] The URL where webhooks related to this connection will be sent. Must include a s
      #
      # @param webhook_timeout_secs [Integer, nil] Specifies how many seconds to wait before timing out a webhook.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::FqdnConnectionCreateResponse]
      #
      # @see Telnyx::Models::FqdnConnectionCreateParams
      def create(params)
        parsed, options = Telnyx::FqdnConnectionCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "fqdn_connections",
          body: parsed,
          model: Telnyx::Models::FqdnConnectionCreateResponse,
          options: options
        )
      end

      # Retrieves the details of an existing FQDN connection.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::FqdnConnectionRetrieveResponse]
      #
      # @see Telnyx::Models::FqdnConnectionRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["fqdn_connections/%1$s", id],
          model: Telnyx::Models::FqdnConnectionRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::FqdnConnectionUpdateParams} for more details.
      #
      # Updates settings of an existing FQDN connection.
      #
      # @overload update(id, active: nil, anchorsite_override: nil, android_push_credential_id: nil, bridge_generate_comfort_noise_on_cn: nil, call_cost_in_webhooks: nil, confirm_blind_transfer: nil, connection_name: nil, conversation_persistence: nil, default_on_hold_comfort_noise_enabled: nil, dtmf_type: nil, encode_contact_header_enabled: nil, encrypted_media: nil, inbound: nil, ios_push_credential_id: nil, jitter_buffer: nil, noise_suppression: nil, noise_suppression_details: nil, onnet_t38_passthrough_enabled: nil, outbound: nil, rtcp_settings: nil, tags: nil, transfer_caller_id: nil, transport_protocol: nil, webhook_api_version: nil, webhook_event_failover_url: nil, webhook_event_url: nil, webhook_timeout_secs: nil, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param active [Boolean] Defaults to true
      #
      # @param anchorsite_override [Symbol, Telnyx::Models::AnchorsiteOverride] `Latency` directs Telnyx to route media through the site with the lowest round-t
      #
      # @param android_push_credential_id [String, nil] The uuid of the push credential for Android
      #
      # @param bridge_generate_comfort_noise_on_cn [Boolean] Stores the connection preference for generating silent RTP toward the opposite c
      #
      # @param call_cost_in_webhooks [Boolean] Specifies if call cost webhooks should be sent for this connection.
      #
      # @param confirm_blind_transfer [Boolean] Whether confirmed blind-transfer handling is requested for this SIP connection.
      #
      # @param connection_name [String] A user-assigned name to help manage the connection.
      #
      # @param conversation_persistence [Boolean] Whether conversation persistence is enabled for this connection. When enabled, c
      #
      # @param default_on_hold_comfort_noise_enabled [Boolean] When enabled, Telnyx will generate comfort noise when you place the call on hold
      #
      # @param dtmf_type [Symbol, Telnyx::Models::DtmfType] Sets the type of DTMF digits sent from Telnyx to this Connection. Note that DTMF
      #
      # @param encode_contact_header_enabled [Boolean] Encode the SIP contact header sent by Telnyx to avoid issues for NAT or ALG scen
      #
      # @param encrypted_media [Symbol, Telnyx::Models::EncryptedMedia, nil] Enable use of SRTP for encryption. Can only be set when the SIP signaling transp
      #
      # @param inbound [Telnyx::Models::InboundFqdn]
      #
      # @param ios_push_credential_id [String, nil] The uuid of the push credential for Ios
      #
      # @param jitter_buffer [Telnyx::Models::ConnectionJitterBuffer] Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams o
      #
      # @param noise_suppression [Symbol, Telnyx::Models::ConnectionNoiseSuppression] Controls when noise suppression is applied to calls. When set to 'inbound', nois
      #
      # @param noise_suppression_details [Telnyx::Models::ConnectionNoiseSuppressionDetails] Configuration options for noise suppression. These settings are stored regardles
      #
      # @param onnet_t38_passthrough_enabled [Boolean] Enable on-net T38 if you prefer that the sender and receiver negotiate T38 direc
      #
      # @param outbound [Telnyx::Models::OutboundFqdn]
      #
      # @param rtcp_settings [Telnyx::Models::ConnectionRtcpSettings]
      #
      # @param tags [Array<String>] Tags associated with the connection.
      #
      # @param transfer_caller_id [Symbol, Telnyx::Models::FqdnConnectionUpdateParams::TransferCallerID] Selects the caller ID presented to the destination of a SIP REFER transfer: from
      #
      # @param transport_protocol [Symbol, Telnyx::Models::TransportProtocol] One of UDP, TLS, or TCP. Applies only to connections with IP authentication or F
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1 or v2.
      #
      # @param webhook_event_failover_url [String, nil] The failover URL where webhooks related to this connection will be sent if sendi
      #
      # @param webhook_event_url [String] The URL where webhooks related to this connection will be sent. Must include a s
      #
      # @param webhook_timeout_secs [Integer, nil] Specifies how many seconds to wait before timing out a webhook.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::FqdnConnectionUpdateResponse]
      #
      # @see Telnyx::Models::FqdnConnectionUpdateParams
      def update(id, params = {})
        parsed, options = Telnyx::FqdnConnectionUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["fqdn_connections/%1$s", id],
          body: parsed,
          model: Telnyx::Models::FqdnConnectionUpdateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::FqdnConnectionListParams} for more details.
      #
      # Returns a list of your FQDN connections.
      #
      # @overload list(filter: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::FqdnConnectionListParams::Filter] Consolidated filter parameter (deepObject style). Originally:
      # filter[connection\_
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param sort [Symbol, Telnyx::Models::FqdnConnectionListParams::Sort] Specifies the sort order for results. By default sorting direction is ascending.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::FqdnConnection>]
      #
      # @see Telnyx::Models::FqdnConnectionListParams
      def list(params = {})
        parsed, options = Telnyx::FqdnConnectionListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "fqdn_connections",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::FqdnConnection,
          options: options
        )
      end

      # Permanently deletes the specified FQDN connection from your account.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Identifies the resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::FqdnConnectionDeleteResponse]
      #
      # @see Telnyx::Models::FqdnConnectionDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["fqdn_connections/%1$s", id],
          model: Telnyx::Models::FqdnConnectionDeleteResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
        @fqdn_authentication = Telnyx::Resources::FqdnConnections::FqdnAuthentication.new(client: client)
      end
    end
  end
end
