# typed: strong

module Telnyx
  module Resources
    class AgentGateways
      # Custom CA certificates an instance trusts for outbound HTTPS calls.
      class CaCertificates
        # Adds a PEM-encoded CA certificate to the instance's trust store. One CA list
        # applies to the whole instance (up to 10 certificates) and is trusted for every
        # outbound HTTPS call the gateway makes. Adding a certificate restarts the gateway
        # once and takes effect within about two minutes. Instances on a chart before
        # `0.3.21` need an upgrade first.
        sig do
          params(
            instance_id: String,
            certificate: String,
            name: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AgentGateways::AgentGatewayCaCertificateResponse)
        end
        def create(
          # The Agent Gateway's `id`.
          instance_id,
          # A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ...
          # `-----END CERTIFICATE-----`).
          certificate:,
          # A human-readable label for the CA certificate.
          name:,
          request_options: {}
        )
        end

        # Returns one CA certificate trusted by the instance.
        sig do
          params(
            certificate_id: String,
            instance_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AgentGateways::AgentGatewayCaCertificateResponse)
        end
        def retrieve(
          # The CA certificate's `id`.
          certificate_id,
          # The Agent Gateway's `id`.
          instance_id:,
          request_options: {}
        )
        end

        # Lists the custom CA certificates the instance trusts for outbound HTTPS calls,
        # oldest first, one page at a time.
        sig do
          params(
            instance_id: String,
            page_number: Integer,
            page_size: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[
              Telnyx::AgentGateways::AgentGatewayCaCertificate
            ]
          )
        end
        def list(
          # The Agent Gateway's `id`.
          instance_id,
          # The page to return, counting from 1.
          page_number: nil,
          # Results per page.
          page_size: nil,
          request_options: {}
        )
        end

        # Removes a CA certificate from the instance and returns it as it was. The gateway
        # restarts once and stops trusting it within about two minutes.
        sig do
          params(
            certificate_id: String,
            instance_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AgentGateways::AgentGatewayCaCertificateResponse)
        end
        def delete(
          # The CA certificate's `id`.
          certificate_id,
          # The Agent Gateway's `id`.
          instance_id:,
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
