# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      module Sandboxes
        # @see Telnyx::Resources::AI::Sandboxes::Execs#create
        class ExecCreateParams < Telnyx::Internal::Type::BaseModel
          extend Telnyx::Internal::Type::RequestParameters::Converter
          include Telnyx::Internal::Type::RequestParameters

          # @!attribute sandbox_id
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute command
          #   Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments, each at most
          #   131071 bytes in UTF-8, at most 1 MiB in total, with no NUL byte (else
          #   `invalid_command`).
          #
          #   @return [Array<String>]
          required :command, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute env
          #   Extra environment variables on top of the sandbox's environment. Same rules as
          #   on create: POSIX names, no `TELNYX_SANDBOX_` prefix, size limits (else
          #   `invalid_env`).
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :env, Telnyx::Internal::Type::HashOf[String]

          # @!attribute timeout
          #   Stop the process after this many seconds (status `terminated`, reason
          #   `timeout`). Default: no limit. At most 2147483647 (about 68 years); it never
          #   outlives the sandbox.
          #
          #   @return [Integer, nil]
          optional :timeout, Integer, nil?: true

          # @!attribute workdir
          #   Absolute working directory (else `invalid_workdir`). Defaults to the sandbox's
          #   working directory.
          #
          #   @return [String, nil]
          optional :workdir, String, nil?: true

          # @!attribute idempotency_key
          #
          #   @return [String, nil]
          optional :idempotency_key, String

          # @!method initialize(sandbox_id:, command:, env: nil, timeout: nil, workdir: nil, idempotency_key: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Telnyx::Models::AI::Sandboxes::ExecCreateParams} for more details.
          #
          #   @param sandbox_id [String]
          #
          #   @param command [Array<String>] Argv to run, e.g. `["python", "train.py"]`: at most 4096 arguments, each at most
          #
          #   @param env [Hash{Symbol=>String}] Extra environment variables on top of the sandbox's environment. Same rules as o
          #
          #   @param timeout [Integer, nil] Stop the process after this many seconds (status `terminated`, reason `timeout`)
          #
          #   @param workdir [String, nil] Absolute working directory (else `invalid_workdir`). Defaults to the sandbox's w
          #
          #   @param idempotency_key [String]
          #
          #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
