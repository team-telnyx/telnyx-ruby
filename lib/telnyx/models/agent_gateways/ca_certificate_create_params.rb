# frozen_string_literal: true

module Telnyx
  module Models
    module AgentGateways
      # @see Telnyx::Resources::AgentGateways::CaCertificates#create
      class CaCertificateCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute instance_id
        #
        #   @return [String]
        required :instance_id, String

        # @!attribute certificate
        #   A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ...
        #   `-----END CERTIFICATE-----`).
        #
        #   @return [String]
        required :certificate, String

        # @!attribute name
        #   A human-readable label for the CA certificate.
        #
        #   @return [String]
        required :name, String

        # @!method initialize(instance_id:, certificate:, name:, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AgentGateways::CaCertificateCreateParams} for more details.
        #
        #   @param instance_id [String]
        #
        #   @param certificate [String] A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ... `--
        #
        #   @param name [String] A human-readable label for the CA certificate.
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
