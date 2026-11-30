# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class ExecKillParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::ExecKillParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

          sig { returns(String) }
          attr_accessor :exec_id

          # Default `SIGKILL`.
          sig do
            returns(
              T.nilable(Telnyx::AI::Sandboxes::ExecKillParams::Signal::OrSymbol)
            )
          end
          attr_reader :signal

          sig do
            params(
              signal: Telnyx::AI::Sandboxes::ExecKillParams::Signal::OrSymbol
            ).void
          end
          attr_writer :signal

          sig { returns(T.nilable(String)) }
          attr_reader :idempotency_key

          sig { params(idempotency_key: String).void }
          attr_writer :idempotency_key

          sig do
            params(
              sandbox_id: String,
              exec_id: String,
              signal: Telnyx::AI::Sandboxes::ExecKillParams::Signal::OrSymbol,
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            exec_id:,
            # Default `SIGKILL`.
            signal: nil,
            idempotency_key: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                exec_id: String,
                signal: Telnyx::AI::Sandboxes::ExecKillParams::Signal::OrSymbol,
                idempotency_key: String,
                request_options: Telnyx::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Default `SIGKILL`.
          module Signal
            extend Telnyx::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Telnyx::AI::Sandboxes::ExecKillParams::Signal)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SIGTERM =
              T.let(
                :SIGTERM,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGKILL =
              T.let(
                :SIGKILL,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGINT =
              T.let(
                :SIGINT,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGHUP =
              T.let(
                :SIGHUP,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGQUIT =
              T.let(
                :SIGQUIT,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGUSR1 =
              T.let(
                :SIGUSR1,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )
            SIGUSR2 =
              T.let(
                :SIGUSR2,
                Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Telnyx::AI::Sandboxes::ExecKillParams::Signal::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
