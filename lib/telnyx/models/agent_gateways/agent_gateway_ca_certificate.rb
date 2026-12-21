# frozen_string_literal: true

module Telnyx
  module Models
    module AgentGateways
      # @see Telnyx::Resources::AgentGateways::CaCertificates#list
      class AgentGatewayCaCertificate < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   The CA certificate's unique identifier.
        #
        #   @return [String]
        required :id, String

        # @!attribute certificate
        #   The normalized PEM-encoded X.509 CA certificate.
        #
        #   @return [String]
        required :certificate, String

        # @!attribute created_at
        #   When the certificate was added to the instance.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute expires_at
        #   The certificate's `notAfter` expiration timestamp.
        #
        #   @return [Time]
        required :expires_at, Time

        # @!attribute fingerprint_sha256
        #   Lowercase hexadecimal SHA-256 fingerprint of the certificate.
        #
        #   @return [String]
        required :fingerprint_sha256, String

        # @!attribute name
        #   The label given when the certificate was added.
        #
        #   @return [String]
        required :name, String

        # @!method initialize(id:, certificate:, created_at:, expires_at:, fingerprint_sha256:, name:)
        #   A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
        #   calls.
        #
        #   @param id [String] The CA certificate's unique identifier.
        #
        #   @param certificate [String] The normalized PEM-encoded X.509 CA certificate.
        #
        #   @param created_at [Time] When the certificate was added to the instance.
        #
        #   @param expires_at [Time] The certificate's `notAfter` expiration timestamp.
        #
        #   @param fingerprint_sha256 [String] Lowercase hexadecimal SHA-256 fingerprint of the certificate.
        #
        #   @param name [String] The label given when the certificate was added.
      end
    end

    AgentGatewayCaCertificate = AgentGateways::AgentGatewayCaCertificate
  end
end
