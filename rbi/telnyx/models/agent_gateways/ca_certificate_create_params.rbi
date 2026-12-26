# typed: strong

module Telnyx
  module Models
    module AgentGateways
      class CaCertificateCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentGateways::CaCertificateCreateParams,
              Telnyx::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :instance_id

        # A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ...
        # `-----END CERTIFICATE-----`).
        sig { returns(String) }
        attr_accessor :certificate

        # A human-readable label for the CA certificate.
        sig { returns(String) }
        attr_accessor :name

        sig do
          params(
            instance_id: String,
            certificate: String,
            name: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          instance_id:,
          # A single PEM-encoded X.509 CA certificate (`-----BEGIN CERTIFICATE-----` ...
          # `-----END CERTIFICATE-----`).
          certificate:,
          # A human-readable label for the CA certificate.
          name:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              instance_id: String,
              certificate: String,
              name: String,
              request_options: Telnyx::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
