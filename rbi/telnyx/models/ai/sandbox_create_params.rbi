# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Telnyx::AI::SandboxCreateParams, Telnyx::Internal::AnyHash)
          end

        # The GPU type and a count from its `allowed_counts`, as listed by
        # `GET /ai/sandbox-gpu-types`. The sandbox gets that many GPUs of the type, with
        # the type's per-GPU CPU, memory and disk × the count.
        sig { returns(Telnyx::AI::GPUSpec) }
        attr_reader :gpu

        sig { params(gpu: Telnyx::AI::GPUSpec::OrHash).void }
        attr_writer :gpu

        # The container image to run. The image must be publicly pullable and have a
        # `linux/amd64` variant.
        sig { returns(Telnyx::AI::ImageSpec) }
        attr_reader :image

        sig { params(image: Telnyx::AI::ImageSpec::OrHash).void }
        attr_writer :image

        # No network at all, not even DNS (network mode `blocked`). Can't be combined with
        # `cidr_allowlist`.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :block_network

        sig { params(block_network: T::Boolean).void }
        attr_writer :block_network

        # Allow outbound traffic only to these CIDRs (network mode `allowlist`). Internal
        # address ranges are always excluded; a CIDR entirely inside them fails with
        # `cidr_not_allowed`. DNS isn't included: allow your resolver's addresses, or
        # connect by IP. Can't be combined with `block_network`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :cidr_allowlist

        # Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it to run the
        # image's own ENTRYPOINT + CMD; if the image has neither, the sandbox ends with
        # `termination_reason: no_command`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :command

        # Environment variables, on top of the image's. Names must be POSIX names and
        # can't start with `TELNYX_SANDBOX_`; at most 256 variables, 32 KiB each and 256
        # KiB in total (else `invalid_env`). A secret wins over a plain variable of the
        # same name.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :env

        sig { params(env: T::Hash[Symbol, String]).void }
        attr_writer :env

        # End the sandbox (reason `idle_timeout`) after this many seconds of no activity.
        # Activity is an exec running, starting or finishing, and stdin written to an exec
        # or to the main process. Reading output doesn't count, nor do file calls
        # (reading, writing, listing or deleting files), nor does the main process's own
        # work: a sandbox whose main process is a server, with nothing else going on, ends
        # after `idle_timeout`. Must not exceed `timeout` when that is a number. Default:
        # none.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :idle_timeout

        # Your own Cloud Storage bucket for this sandbox's logs. It must exist, belong to
        # your organization, be in the Cloud Storage region this service keeps sandbox
        # logs in, and be writable; otherwise the create fails with
        # `log_bucket_not_allowed`. Omit it to use a bucket created for you in your
        # account, with a 30-day lifecycle rule; the sandbox waits for that bucket before
        # it waits for capacity.
        sig { returns(T.nilable(String)) }
        attr_accessor :log_bucket

        # Optional name, unique among your non-terminated sandboxes (else
        # `name_conflict`); reusable once the sandbox holding it is terminated. Look it up
        # with `GET /ai/sandboxes?name=…`.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # How long to wait before placement, in seconds: resolving the image, waiting for
        # capacity and preparing GPUs all count. Then the sandbox ends with
        # `queue_timeout`, so with `0` it always does. Queued and preparing time isn't
        # billed.
        sig { returns(T.nilable(Integer)) }
        attr_reader :queue_timeout

        sig { params(queue_timeout: Integer).void }
        attr_writer :queue_timeout

        # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
        # `tcp_port` or `exec`; the other may be omitted or `null`.
        sig do
          returns(
            T.nilable(
              T.any(
                Telnyx::AI::ReadinessProbe::TcpPortProbe,
                Telnyx::AI::ReadinessProbe::ExecProbe
              )
            )
          )
        end
        attr_accessor :readiness_probe

        # Identifiers of integration secrets, each given to the sandbox as an environment
        # variable named by the identifier in upper case (`hf_token` → `HF_TOKEN`),
        # holding the secret's value when the sandbox starts. Identifiers must be
        # lowercase letters, digits and `_`, not starting with a digit, at most 253
        # characters; at most 32 secrets, none twice (else `invalid_env`). Only `bearer`
        # secrets of your organization can be named (else `unknown_secret`). A secret wins
        # over an `env` variable of the same name. Values are never stored or returned. If
        # a secret is deleted before the sandbox starts, the sandbox ends with
        # `secret_not_found`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :secrets

        sig { params(secrets: T::Array[String]).void }
        attr_writer :secrets

        # Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20 tags; keys
        # 1–63 characters, values up to 255. Filter on them with
        # `GET /ai/sandboxes?tag[<key>]=<value>`.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :tags

        sig { params(tags: T::Hash[Symbol, String]).void }
        attr_writer :tags

        # Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the sandbox runs
        # until it's terminated. There's no maximum. Send an explicit `null` for no limit:
        # a client that drops null fields gets the 300 s default.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :timeout

        # Absolute working directory (else `invalid_workdir`). Defaults to the image's
        # WorkingDir, then `/`. Execs default to it too.
        sig { returns(T.nilable(String)) }
        attr_accessor :workdir

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig do
          params(
            gpu: Telnyx::AI::GPUSpec::OrHash,
            image: Telnyx::AI::ImageSpec::OrHash,
            block_network: T::Boolean,
            cidr_allowlist: T.nilable(T::Array[String]),
            command: T.nilable(T::Array[String]),
            env: T::Hash[Symbol, String],
            idle_timeout: T.nilable(Integer),
            log_bucket: T.nilable(String),
            name: T.nilable(String),
            queue_timeout: Integer,
            readiness_probe:
              T.nilable(
                T.any(
                  Telnyx::AI::ReadinessProbe::TcpPortProbe::OrHash,
                  Telnyx::AI::ReadinessProbe::ExecProbe::OrHash
                )
              ),
            secrets: T::Array[String],
            tags: T::Hash[Symbol, String],
            timeout: T.nilable(Integer),
            workdir: T.nilable(String),
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The GPU type and a count from its `allowed_counts`, as listed by
          # `GET /ai/sandbox-gpu-types`. The sandbox gets that many GPUs of the type, with
          # the type's per-GPU CPU, memory and disk × the count.
          gpu:,
          # The container image to run. The image must be publicly pullable and have a
          # `linux/amd64` variant.
          image:,
          # No network at all, not even DNS (network mode `blocked`). Can't be combined with
          # `cidr_allowlist`.
          block_network: nil,
          # Allow outbound traffic only to these CIDRs (network mode `allowlist`). Internal
          # address ranges are always excluded; a CIDR entirely inside them fails with
          # `cidr_not_allowed`. DNS isn't included: allow your resolver's addresses, or
          # connect by IP. Can't be combined with `block_network`.
          cidr_allowlist: nil,
          # Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it to run the
          # image's own ENTRYPOINT + CMD; if the image has neither, the sandbox ends with
          # `termination_reason: no_command`.
          command: nil,
          # Environment variables, on top of the image's. Names must be POSIX names and
          # can't start with `TELNYX_SANDBOX_`; at most 256 variables, 32 KiB each and 256
          # KiB in total (else `invalid_env`). A secret wins over a plain variable of the
          # same name.
          env: nil,
          # End the sandbox (reason `idle_timeout`) after this many seconds of no activity.
          # Activity is an exec running, starting or finishing, and stdin written to an exec
          # or to the main process. Reading output doesn't count, nor do file calls
          # (reading, writing, listing or deleting files), nor does the main process's own
          # work: a sandbox whose main process is a server, with nothing else going on, ends
          # after `idle_timeout`. Must not exceed `timeout` when that is a number. Default:
          # none.
          idle_timeout: nil,
          # Your own Cloud Storage bucket for this sandbox's logs. It must exist, belong to
          # your organization, be in the Cloud Storage region this service keeps sandbox
          # logs in, and be writable; otherwise the create fails with
          # `log_bucket_not_allowed`. Omit it to use a bucket created for you in your
          # account, with a 30-day lifecycle rule; the sandbox waits for that bucket before
          # it waits for capacity.
          log_bucket: nil,
          # Optional name, unique among your non-terminated sandboxes (else
          # `name_conflict`); reusable once the sandbox holding it is terminated. Look it up
          # with `GET /ai/sandboxes?name=…`.
          name: nil,
          # How long to wait before placement, in seconds: resolving the image, waiting for
          # capacity and preparing GPUs all count. Then the sandbox ends with
          # `queue_timeout`, so with `0` it always does. Queued and preparing time isn't
          # billed.
          queue_timeout: nil,
          # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
          # `tcp_port` or `exec`; the other may be omitted or `null`.
          readiness_probe: nil,
          # Identifiers of integration secrets, each given to the sandbox as an environment
          # variable named by the identifier in upper case (`hf_token` → `HF_TOKEN`),
          # holding the secret's value when the sandbox starts. Identifiers must be
          # lowercase letters, digits and `_`, not starting with a digit, at most 253
          # characters; at most 32 secrets, none twice (else `invalid_env`). Only `bearer`
          # secrets of your organization can be named (else `unknown_secret`). A secret wins
          # over an `env` variable of the same name. Values are never stored or returned. If
          # a secret is deleted before the sandbox starts, the sandbox ends with
          # `secret_not_found`.
          secrets: nil,
          # Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20 tags; keys
          # 1–63 characters, values up to 255. Filter on them with
          # `GET /ai/sandboxes?tag[<key>]=<value>`.
          tags: nil,
          # Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the sandbox runs
          # until it's terminated. There's no maximum. Send an explicit `null` for no limit:
          # a client that drops null fields gets the 300 s default.
          timeout: nil,
          # Absolute working directory (else `invalid_workdir`). Defaults to the image's
          # WorkingDir, then `/`. Execs default to it too.
          workdir: nil,
          idempotency_key: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              gpu: Telnyx::AI::GPUSpec,
              image: Telnyx::AI::ImageSpec,
              block_network: T::Boolean,
              cidr_allowlist: T.nilable(T::Array[String]),
              command: T.nilable(T::Array[String]),
              env: T::Hash[Symbol, String],
              idle_timeout: T.nilable(Integer),
              log_bucket: T.nilable(String),
              name: T.nilable(String),
              queue_timeout: Integer,
              readiness_probe:
                T.nilable(
                  T.any(
                    Telnyx::AI::ReadinessProbe::TcpPortProbe,
                    Telnyx::AI::ReadinessProbe::ExecProbe
                  )
                ),
              secrets: T::Array[String],
              tags: T::Hash[Symbol, String],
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
