# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#kill
        class ExecKillParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute sandbox_id
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute exec_id
          #
          #   @return [String]
          required :exec_id, String

          # @!attribute signal
          #   Default `SIGKILL`.
          #
          #   @return [Symbol, Telnyx::Models::AI::Sandboxes::ExecKillParams::Signal, nil]
          optional :signal, enum: -> { Telnyx::AI::Sandboxes::ExecKillParams::Signal }

          # @!attribute idempotency_key
          #
          #   @return [String, nil]
          optional :idempotency_key, String

          # @!method initialize(sandbox_id:, exec_id:, signal: nil, idempotency_key: nil, request_options: {})
          #   @param sandbox_id [String]
          #
          #   @param exec_id [String]
          #
          #   @param signal [Symbol, Telnyx::Models::AI::Sandboxes::ExecKillParams::Signal] Default `SIGKILL`.
          #
          #   @param idempotency_key [String]
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]

          # Default `SIGKILL`.
          module Signal
            extend Telnyx::Internal::Type::Enum

            SIGTERM = :SIGTERM
            SIGKILL = :SIGKILL
            SIGINT = :SIGINT
            SIGHUP = :SIGHUP
            SIGQUIT = :SIGQUIT
            SIGUSR1 = :SIGUSR1
            SIGUSR2 = :SIGUSR2

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
