# frozen_string_literal: true

module Telnyx
  module Resources
    class AgentGateways
      # Custom CA certificates an instance trusts for outbound HTTPS calls.
      class CaCertificates
        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AgentGateways::CaCertificateCreateParams} for more details.
        #
        # Adds a PEM-encoded CA certificate to the instance's trust store. One CA list
        # applies to the whole instance (up to 10 certificates) and is trusted for every
        # outbound HTTPS call the gateway makes. Adding a certificate restarts the gateway
        # once and takes effect within about two minutes. Instances on a chart before
        # `0.3.21` need an upgrade first.
        #
        # @overload create(instance_id, certificate:, name:, request_options: {})
        #
        # @param instance_id [String] The Agent Gateway's `id`.
        #
        # @param certificate [String] A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ... `--
        #
        # @param name [String] A human-readable label for the CA certificate.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentGateways::AgentGatewayCaCertificateResponse]
        #
        # @see Telnyx::Models::AgentGateways::CaCertificateCreateParams
        def create(instance_id, params)
          parsed, options = Telnyx::AgentGateways::CaCertificateCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["agent_gateways/%1$s/ca_certificates", instance_id],
            body: parsed,
            model: Telnyx::AgentGateways::AgentGatewayCaCertificateResponse,
            options: options
          )
        end

        # Returns one CA certificate trusted by the instance.
        #
        # @overload retrieve(certificate_id, instance_id:, request_options: {})
        #
        # @param certificate_id [String] The CA certificate's `id`.
        #
        # @param instance_id [String] The Agent Gateway's `id`.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentGateways::AgentGatewayCaCertificateResponse]
        #
        # @see Telnyx::Models::AgentGateways::CaCertificateRetrieveParams
        def retrieve(certificate_id, params)
          parsed, options = Telnyx::AgentGateways::CaCertificateRetrieveParams.dump_request(params)
          instance_id =
            parsed.delete(:instance_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :get,
            path: ["agent_gateways/%1$s/ca_certificates/%2$s", instance_id, certificate_id],
            model: Telnyx::AgentGateways::AgentGatewayCaCertificateResponse,
            options: options
          )
        end

        # Lists the custom CA certificates the instance trusts for outbound HTTPS calls,
        # oldest first, one page at a time.
        #
        # @overload list(instance_id, page_number: nil, page_size: nil, request_options: {})
        #
        # @param instance_id [String] The Agent Gateway's `id`.
        #
        # @param page_number [Integer] The page to return, counting from 1.
        #
        # @param page_size [Integer] Results per page.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AgentGateways::AgentGatewayCaCertificate>]
        #
        # @see Telnyx::Models::AgentGateways::CaCertificateListParams
        def list(instance_id, params = {})
          parsed, options = Telnyx::AgentGateways::CaCertificateListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["agent_gateways/%1$s/ca_certificates", instance_id],
            query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::AgentGateways::AgentGatewayCaCertificate,
            options: options
          )
        end

        # Removes a CA certificate from the instance and returns it as it was. The gateway
        # restarts once and stops trusting it within about two minutes.
        #
        # @overload delete(certificate_id, instance_id:, request_options: {})
        #
        # @param certificate_id [String] The CA certificate's `id`.
        #
        # @param instance_id [String] The Agent Gateway's `id`.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AgentGateways::AgentGatewayCaCertificateResponse]
        #
        # @see Telnyx::Models::AgentGateways::CaCertificateDeleteParams
        def delete(certificate_id, params)
          parsed, options = Telnyx::AgentGateways::CaCertificateDeleteParams.dump_request(params)
          instance_id =
            parsed.delete(:instance_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["agent_gateways/%1$s/ca_certificates/%2$s", instance_id, certificate_id],
            model: Telnyx::AgentGateways::AgentGatewayCaCertificateResponse,
            options: options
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
end
