# typed: strong

module Telnyx
  module Models
    class AIRetrieveSandboxAccessResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::AIRetrieveSandboxAccessResponse,
            Telnyx::Internal::AnyHash
          )
        end

      # Whether Sandboxes is enabled for your organization.
      sig { returns(Telnyx::Models::AIRetrieveSandboxAccessResponse::Data) }
      attr_reader :data

      sig do
        params(
          data: Telnyx::Models::AIRetrieveSandboxAccessResponse::Data::OrHash
        ).void
      end
      attr_writer :data

      sig do
        params(
          data: Telnyx::Models::AIRetrieveSandboxAccessResponse::Data::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Whether Sandboxes is enabled for your organization.
        data:
      )
      end

      sig do
        override.returns(
          { data: Telnyx::Models::AIRetrieveSandboxAccessResponse::Data }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::AIRetrieveSandboxAccessResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # `true` when Sandboxes is enabled for your organization. Account verification,
        # quotas and disabling (`sandboxes_disabled`, `sandbox_creation_paused`) still
        # apply.
        sig { returns(T::Boolean) }
        attr_accessor :whitelisted

        # Whether Sandboxes is enabled for your organization.
        sig { params(whitelisted: T::Boolean).returns(T.attached_class) }
        def self.new(
          # `true` when Sandboxes is enabled for your organization. Account verification,
          # quotas and disabling (`sandboxes_disabled`, `sandbox_creation_paused`) still
          # apply.
          whitelisted:
        )
        end

        sig { override.returns({ whitelisted: T::Boolean }) }
        def to_hash
        end
      end
    end
  end
end
