# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRespData < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::SandboxRespData, Telnyx::Internal::AnyHash)
          end

        # A sandbox: one container image running in its own virtual machine. Terminated
        # sandboxes stay readable for at least 30 days.
        sig { returns(Telnyx::AI::Sandbox) }
        attr_reader :data

        sig { params(data: Telnyx::AI::Sandbox::OrHash).void }
        attr_writer :data

        sig do
          params(data: Telnyx::AI::Sandbox::OrHash).returns(T.attached_class)
        end
        def self.new(
          # A sandbox: one container image running in its own virtual machine. Terminated
          # sandboxes stay readable for at least 30 days.
          data:
        )
        end

        sig { override.returns({ data: Telnyx::AI::Sandbox }) }
        def to_hash
        end
      end
    end
  end
end
