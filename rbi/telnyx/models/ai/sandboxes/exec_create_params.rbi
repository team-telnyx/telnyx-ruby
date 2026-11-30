# typed: strong

module Telnyx
  module Models
    module AI
      module Sandboxes
        class ExecCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Telnyx::AI::Sandboxes::ExecCreateParams,
                Telnyx::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :sandbox_id

          # Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments, each at most
          # 131071 bytes in UTF-8, at most 1 MiB in total, with no NUL byte (else
          # `invalid_command`).
          sig { returns(T::Array[String]) }
          attr_accessor :command

          # Extra environment variables on top of the sandbox's environment. Same rules as
          # on create: POSIX names, no `TELNYX_SANDBOX_` prefix, size limits (else
          # `invalid_env`).
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :env

          sig { params(env: T::Hash[Symbol, String]).void }
          attr_writer :env

          # Stop the process after this many seconds (status `terminated`, reason
          # `timeout`). Default: no limit. At most 2147483647 (about 68 years); it never
          # outlives the sandbox.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :timeout

          # Absolute working directory (else `invalid_workdir`). Defaults to the sandbox's
          # working directory.
          sig { returns(T.nilable(String)) }
          attr_accessor :workdir

          sig { returns(T.nilable(String)) }
          attr_reader :idempotency_key

          sig { params(idempotency_key: String).void }
          attr_writer :idempotency_key

          sig do
            params(
              sandbox_id: String,
              command: T::Array[String],
              env: T::Hash[Symbol, String],
              timeout: T.nilable(Integer),
              workdir: T.nilable(String),
              idempotency_key: String,
              request_options: Telnyx::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            sandbox_id:,
            # Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments, each at most
            # 131071 bytes in UTF-8, at most 1 MiB in total, with no NUL byte (else
            # `invalid_command`).
            command:,
            # Extra environment variables on top of the sandbox's environment. Same rules as
            # on create: POSIX names, no `TELNYX_SANDBOX_` prefix, size limits (else
            # `invalid_env`).
            env: nil,
            # Stop the process after this many seconds (status `terminated`, reason
            # `timeout`). Default: no limit. At most 2147483647 (about 68 years); it never
            # outlives the sandbox.
            timeout: nil,
            # Absolute working directory (else `invalid_workdir`). Defaults to the sandbox's
            # working directory.
            workdir: nil,
            idempotency_key: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                sandbox_id: String,
                command: T::Array[String],
                env: T::Hash[Symbol, String],
                timeout: T.nilable(Integer),
                workdir: T.nilable(String),
                idempotency_key: String,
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
end
