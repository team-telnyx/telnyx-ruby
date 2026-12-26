# frozen_string_literal: true

module Telnyx
  module Resources
    # IP connection operations
    class IPConnections
      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IPConnectionCreateParams} for more details.
      #
      # Creates a new IP-based SIP connection, which authenticates traffic by source IP
      # address.
      #
      # @overload create(active: nil, anchorsite_override: nil, android_push_credential_id: nil, bridge_generate_comfort_noise_on_cn: nil, call_cost_in_webhooks: nil, confirm_blind_transfer: nil, connection_name: nil, default_on_hold_comfort_noise_enabled: nil, dtmf_type: nil, encode_contact_header_enabled: nil, encrypted_media: nil, inbound: nil, ios_push_credential_id: nil, jitter_buffer: nil, noise_suppression: nil, noise_suppression_details: nil, onnet_t38_passthrough_enabled: nil, outbound: nil, rtcp_settings: nil, tags: nil, transfer_caller_id: nil, transport_protocol: nil, webhook_api_version: nil, webhook_event_failover_url: nil, webhook_event_url: nil, webhook_timeout_secs: nil, request_options: {})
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
      # @param connection_name [String]
      #
      # @param default_on_hold_comfort_noise_enabled [Boolean] When enabled, Telnyx will generate comfort noise when you place the call on hold
      #
      # @param dtmf_type [Symbol, Telnyx::Models::DtmfType] Sets the type of DTMF digits sent from Telnyx to this Connection. Note that DTMF
      #
      # @param encode_contact_header_enabled [Boolean] Encode the SIP contact header sent by Telnyx to avoid issues for NAT or ALG scen
      #
      # @param encrypted_media [Symbol, Telnyx::Models::EncryptedMedia, nil] Enable use of SRTP for encryption. Can only be set when the SIP signaling transp
      #
      # @param inbound [Telnyx::Models::IPConnectionCreateParams::Inbound]
      #
      # @param ios_push_credential_id [String, nil] The uuid of the push credential for Ios
      #
      # @param jitter_buffer [Telnyx::Models::ConnectionJitterBuffer] Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams o
      #
      # @param noise_suppression [Symbol, Telnyx::Models::ConnectionNoiseSuppression] Controls when noise suppression is applied to calls. When set to 'inbound', nois
      #
      # @param noise_suppression_details [Telnyx::Models::ConnectionNoiseSuppressionDetails] Configuration options for noise suppression. These settings are stored regardles
      #
      # @param onnet_t38_passthrough_enabled [Boolean] Enable on-net T38 if you prefer the sender and receiver negotiating T38 directly
      #
      # @param outbound [Telnyx::Models::OutboundIP]
      #
      # @param rtcp_settings [Telnyx::Models::ConnectionRtcpSettings]
      #
      # @param tags [Array<String>] Tags associated with the connection.
      #
      # @param transfer_caller_id [Symbol, Telnyx::Models::IPConnectionCreateParams::TransferCallerID] Selects the caller ID presented to the destination of a SIP REFER transfer: from
      #
      # @param transport_protocol [Symbol, Telnyx::Models::IPConnectionCreateParams::TransportProtocol] One of UDP, TLS, or TCP. Applies only to connections with IP authentication or F
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::IPConnectionCreateParams::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1 or v2.
      #
      # @param webhook_event_failover_url [String, nil] The failover URL where webhooks related to this connection will be sent if sendi
      #
      # @param webhook_event_url [String] The URL where webhooks related to this connection will be sent. Must include a s
      #
      # @param webhook_timeout_secs [Integer, nil] Specifies how many seconds to wait before timing out a webhook.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IPConnectionCreateResponse]
      #
      # @see Telnyx::Models::IPConnectionCreateParams
      def create(params = {})
        parsed, options = Telnyx::IPConnectionCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "ip_connections",
          body: parsed,
          model: Telnyx::Models::IPConnectionCreateResponse,
          options: options
        )
      end

      # Retrieves the details of an existing ip connection.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] IP Connection ID
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IPConnectionRetrieveResponse]
      #
      # @see Telnyx::Models::IPConnectionRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["ip_connections/%1$s", id],
          model: Telnyx::Models::IPConnectionRetrieveResponse,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IPConnectionUpdateParams} for more details.
      #
      # Updates settings of an existing IP connection.
      #
      # @overload update(id, active: nil, anchorsite_override: nil, android_push_credential_id: nil, bridge_generate_comfort_noise_on_cn: nil, call_cost_in_webhooks: nil, confirm_blind_transfer: nil, connection_name: nil, conversation_persistence: nil, default_on_hold_comfort_noise_enabled: nil, dtmf_type: nil, encode_contact_header_enabled: nil, encrypted_media: nil, inbound: nil, ios_push_credential_id: nil, jitter_buffer: nil, noise_suppression: nil, noise_suppression_details: nil, onnet_t38_passthrough_enabled: nil, outbound: nil, rtcp_settings: nil, tags: nil, transfer_caller_id: nil, transport_protocol: nil, webhook_api_version: nil, webhook_event_failover_url: nil, webhook_event_url: nil, webhook_timeout_secs: nil, request_options: {})
      #
      # @param id [String] Identifies the type of resource.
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
      # @param connection_name [String]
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
      # @param inbound [Telnyx::Models::InboundIP]
      #
      # @param ios_push_credential_id [String, nil] The uuid of the push credential for Ios
      #
      # @param jitter_buffer [Telnyx::Models::ConnectionJitterBuffer] Configuration options for Jitter Buffer. Enables Jitter Buffer for RTP streams o
      #
      # @param noise_suppression [Symbol, Telnyx::Models::ConnectionNoiseSuppression] Controls when noise suppression is applied to calls. When set to 'inbound', nois
      #
      # @param noise_suppression_details [Telnyx::Models::ConnectionNoiseSuppressionDetails] Configuration options for noise suppression. These settings are stored regardles
      #
      # @param onnet_t38_passthrough_enabled [Boolean] Enable on-net T38 if you prefer the sender and receiver negotiating T38 directly
      #
      # @param outbound [Telnyx::Models::OutboundIP]
      #
      # @param rtcp_settings [Telnyx::Models::ConnectionRtcpSettings]
      #
      # @param tags [Array<String>] Tags associated with the connection.
      #
      # @param transfer_caller_id [Symbol, Telnyx::Models::IPConnectionUpdateParams::TransferCallerID] Selects the caller ID presented to the destination of a SIP REFER transfer: from
      #
      # @param transport_protocol [Symbol, Telnyx::Models::IPConnectionUpdateParams::TransportProtocol] One of UDP, TLS, or TCP. Applies only to connections with IP authentication or F
      #
      # @param webhook_api_version [Symbol, Telnyx::Models::IPConnectionUpdateParams::WebhookAPIVersion] Determines which webhook format will be used, Telnyx API v1 or v2.
      #
      # @param webhook_event_failover_url [String, nil] The failover URL where webhooks related to this connection will be sent if sendi
      #
      # @param webhook_event_url [String] The URL where webhooks related to this connection will be sent. Must include a s
      #
      # @param webhook_timeout_secs [Integer, nil] Specifies how many seconds to wait before timing out a webhook.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IPConnectionUpdateResponse]
      #
      # @see Telnyx::Models::IPConnectionUpdateParams
      def update(id, params = {})
        parsed, options = Telnyx::IPConnectionUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["ip_connections/%1$s", id],
          body: parsed,
          model: Telnyx::Models::IPConnectionUpdateResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Telnyx::Models::IPConnectionListParams} for more details.
      #
      # Returns a paginated list of your IP-based SIP connections, with support for
      # filtering and sorting.
      #
      # @overload list(filter: nil, page_number: nil, page_size: nil, sort: nil, request_options: {})
      #
      # @param filter [Telnyx::Models::IPConnectionListParams::Filter] Consolidated filter parameter (deepObject style). Originally:
      # filter[connection\_
      #
      # @param page_number [Integer]
      #
      # @param page_size [Integer]
      #
      # @param sort [Symbol, Telnyx::Models::IPConnectionListParams::Sort] Specifies the sort order for results. By default sorting direction is ascending.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::IPConnection>]
      #
      # @see Telnyx::Models::IPConnectionListParams
      def list(params = {})
        parsed, options = Telnyx::IPConnectionListParams.dump_request(params)
        query = Telnyx::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "ip_connections",
          query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
          page: Telnyx::Internal::DefaultFlatPagination,
          model: Telnyx::IPConnection,
          options: options
        )
      end

      # Permanently deletes the specified IP connection from your account.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String] Identifies the type of resource.
      #
      # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Telnyx::Models::IPConnectionDeleteResponse]
      #
      # @see Telnyx::Models::IPConnectionDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["ip_connections/%1$s", id],
          model: Telnyx::Models::IPConnectionDeleteResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [Telnyx::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
