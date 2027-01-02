# typed: strong

module Telnyx
  module Models
    AgentGatewayCaCertificate = AgentGateways::AgentGatewayCaCertificate

    module AgentGateways
      class AgentGatewayCaCertificate < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::AgentGateways::AgentGatewayCaCertificate,
              Telnyx::Internal::AnyHash
            )
          end

        # The CA certificate's unique identifier.
        sig { returns(String) }
        attr_accessor :id

        # The normalized PEM-encoded X.509 CA certificate.
        sig { returns(String) }
        attr_accessor :certificate

        # When the certificate was added to the instance.
        sig { returns(Time) }
        attr_accessor :created_at

        # The certificate's `notAfter` expiration timestamp.
        sig { returns(Time) }
        attr_accessor :expires_at

        # Lowercase hexadecimal SHA-256 fingerprint of the certificate.
        sig { returns(String) }
        attr_accessor :fingerprint_sha256

        # The label given when the certificate was added.
        sig { returns(String) }
        attr_accessor :name

        # A custom CA certificate trusted by an Agent Gateway instance for outbound HTTPS
        # calls.
        sig do
          params(
            id: String,
            certificate: String,
            created_at: Time,
            expires_at: Time,
            fingerprint_sha256: String,
            name: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The CA certificate's unique identifier.
          id:,
          # The normalized PEM-encoded X.509 CA certificate.
          certificate:,
          # When the certificate was added to the instance.
          created_at:,
          # The certificate's `notAfter` expiration timestamp.
          expires_at:,
          # Lowercase hexadecimal SHA-256 fingerprint of the certificate.
          fingerprint_sha256:,
          # The label given when the certificate was added.
          name:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              certificate: String,
              created_at: Time,
              expires_at: Time,
              fingerprint_sha256: String,
              name: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
