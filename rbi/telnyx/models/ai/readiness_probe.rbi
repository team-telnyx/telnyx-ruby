# typed: strong

module Telnyx
  module Models
    module AI
      # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
      # `tcp_port` or `exec`; the other may be omitted or `null`.
      module ReadinessProbe
        extend Telnyx::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Telnyx::AI::ReadinessProbe::TcpPortProbe,
              Telnyx::AI::ReadinessProbe::ExecProbe
            )
          end

        class TcpPortProbe < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::ReadinessProbe::TcpPortProbe,
                Telnyx::Internal::AnyHash
              )
            end

          # Ready once this port accepts connections inside the sandbox.
          sig { returns(Integer) }
          attr_accessor :tcp_port

          # Not set for a TCP port probe.
          sig { returns(NilClass) }
          attr_accessor :exec_command

          sig do
            params(tcp_port: Integer, exec_command: NilClass).returns(
              T.attached_class
            )
          end
          def self.new(
            # Ready once this port accepts connections inside the sandbox.
            tcp_port:,
            # Not set for a TCP port probe.
            exec_command: nil
          )
          end

          sig do
            override.returns({ tcp_port: Integer, exec_command: NilClass })
          end
          def to_hash
          end
        end

        class ExecProbe < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::ReadinessProbe::ExecProbe,
                Telnyx::Internal::AnyHash
              )
            end

          # Ready once this command (argv) exits with 0.
          sig { returns(T::Array[String]) }
          attr_accessor :exec_command

          # Not set for an exec probe.
          sig { returns(NilClass) }
          attr_accessor :tcp_port

          sig do
            params(exec_command: T::Array[String], tcp_port: NilClass).returns(
              T.attached_class
            )
          end
          def self.new(
            # Ready once this command (argv) exits with 0.
            exec_command:,
            # Not set for an exec probe.
            tcp_port: nil
          )
          end

          sig do
            override.returns(
              { exec_command: T::Array[String], tcp_port: NilClass }
            )
          end
          def to_hash
          end
        end

        sig { override.returns(T::Array[Telnyx::AI::ReadinessProbe::Variants]) }
        def self.variants
        end
      end
    end
  end
end
