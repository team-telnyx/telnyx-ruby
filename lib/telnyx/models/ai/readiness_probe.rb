# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
      # `tcp_port` or `exec`; the other may be omitted or `null`.
      module ReadinessProbe
        extend Telnyx::Internal::Type::Union

        variant -> { Telnyx::AI::ReadinessProbe::TcpPortProbe }

        variant -> { Telnyx::AI::ReadinessProbe::ExecProbe }

        class TcpPortProbe < Telnyx::Internal::Type::BaseModel
          # @!attribute tcp_port
          #   Ready once this port accepts connections inside the sandbox.
          #
          #   @return [Integer]
          required :tcp_port, Integer

          # @!attribute exec_
          #   Not set for a TCP port probe.
          #
          #   @return [nil]
          optional :exec_, NilClass, api_name: :exec

          # @!method initialize(tcp_port:, exec_: nil)
          #   @param tcp_port [Integer] Ready once this port accepts connections inside the sandbox.
          #
          #   @param exec_ [nil] Not set for a TCP port probe.
        end

        class ExecProbe < Telnyx::Internal::Type::BaseModel
          # @!attribute exec_
          #   Ready once this command (argv) exits with 0.
          #
          #   @return [Array<String>]
          required :exec_, Telnyx::Internal::Type::ArrayOf[String], api_name: :exec

          # @!attribute tcp_port
          #   Not set for an exec probe.
          #
          #   @return [nil]
          optional :tcp_port, NilClass

          # @!method initialize(exec_:, tcp_port: nil)
          #   @param exec_ [Array<String>] Ready once this command (argv) exits with 0.
          #
          #   @param tcp_port [nil] Not set for an exec probe.
        end

        # @!method self.variants
        #   @return [Array(Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe)]
      end
    end
  end
end
