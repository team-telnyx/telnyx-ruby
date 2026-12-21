# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#create
      class SandboxCreateParams < Telnyx::Internal::Type::BaseModel
        extend Telnyx::Internal::Type::RequestParameters::Converter
        include Telnyx::Internal::Type::RequestParameters

        # @!attribute gpu
        #   The GPU type and a count from its `allowed_counts`, as listed by
        #   `GET /ai/sandbox-gpu-types`. The sandbox gets that many GPUs of the type, with
        #   the type's per-GPU CPU, memory and disk × the count.
        #
        #   @return [Telnyx::Models::AI::GPUSpec]
        required :gpu, -> { Telnyx::AI::GPUSpec }

        # @!attribute image
        #   The container image to run. The image must be publicly pullable and have a
        #   `linux/amd64` variant.
        #
        #   @return [Telnyx::Models::AI::ImageSpec]
        required :image, -> { Telnyx::AI::ImageSpec }

        # @!attribute block_network
        #   No network at all, not even DNS (network mode `blocked`). Can't be combined with
        #   `cidr_allowlist`.
        #
        #   @return [Boolean, nil]
        optional :block_network, Telnyx::Internal::Type::Boolean

        # @!attribute cidr_allowlist
        #   Allow outbound traffic only to these CIDRs (network mode `allowlist`). Internal
        #   address ranges are always excluded; a CIDR entirely inside them fails with
        #   `cidr_not_allowed`. DNS isn't included: allow your resolver's addresses, or
        #   connect by IP. Can't be combined with `block_network`.
        #
        #   @return [Array<String>, nil]
        optional :cidr_allowlist, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute command
        #   Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it to run the
        #   image's own ENTRYPOINT + CMD; if the image has neither, the sandbox ends with
        #   `termination_reason: no_command`.
        #
        #   @return [Array<String>, nil]
        optional :command, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute env
        #   Environment variables, on top of the image's. Names must be POSIX names and
        #   can't start with `TELNYX_SANDBOX_`; at most 256 variables, 32 KiB each and 256
        #   KiB in total (else `invalid_env`). A secret wins over a plain variable of the
        #   same name.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :env, Telnyx::Internal::Type::HashOf[String]

        # @!attribute idle_timeout
        #   End the sandbox (reason `idle_timeout`) after this many seconds of no activity.
        #   Activity is an exec running, starting or finishing, and stdin written to an exec
        #   or to the main process. Reading output doesn't count, nor do file calls
        #   (reading, writing, listing or deleting files), nor does the main process's own
        #   work: a sandbox whose main process is a server, with nothing else going on, ends
        #   after `idle_timeout`. Must not exceed `timeout` when that is a number. Default:
        #   none.
        #
        #   @return [Integer, nil]
        optional :idle_timeout, Integer, nil?: true

        # @!attribute log_bucket
        #   Your own Cloud Storage bucket for this sandbox's logs. It must exist, belong to
        #   your organization, be in the Cloud Storage region this service keeps sandbox
        #   logs in, and be writable; otherwise the create fails with
        #   `log_bucket_not_allowed`. Omit it to use a bucket created for you in your
        #   account, with a 30-day lifecycle rule; the sandbox waits for that bucket before
        #   it waits for capacity.
        #
        #   @return [String, nil]
        optional :log_bucket, String, nil?: true

        # @!attribute name
        #   Optional name, unique among your non-terminated sandboxes (else
        #   `name_conflict`); reusable once the sandbox holding it is terminated. Look it up
        #   with `GET /ai/sandboxes?name=…`.
        #
        #   @return [String, nil]
        optional :name, String, nil?: true

        # @!attribute queue_timeout
        #   How long to wait before placement, in seconds: resolving the image, waiting for
        #   capacity and preparing GPUs all count. Then the sandbox ends with
        #   `queue_timeout`, so with `0` it always does. Queued and preparing time isn't
        #   billed.
        #
        #   @return [Integer, nil]
        optional :queue_timeout, Integer

        # @!attribute readiness_probe
        #   How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
        #   `tcp_port` or `exec`; the other may be omitted or `null`.
        #
        #   @return [Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe, nil]
        optional :readiness_probe, union: -> { Telnyx::AI::ReadinessProbe }, nil?: true

        # @!attribute secrets
        #   Identifiers of integration secrets, each given to the sandbox as an environment
        #   variable named by the identifier in upper case (`hf_token` → `HF_TOKEN`),
        #   holding the secret's value when the sandbox starts. Identifiers must be
        #   lowercase letters, digits and `_`, not starting with a digit, at most 253
        #   characters; at most 32 secrets, none twice (else `invalid_env`). Only `bearer`
        #   secrets of your organization can be named (else `unknown_secret`). A secret wins
        #   over an `env` variable of the same name. Values are never stored or returned. If
        #   a secret is deleted before the sandbox starts, the sandbox ends with
        #   `secret_not_found`.
        #
        #   @return [Array<String>, nil]
        optional :secrets, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute tags
        #   Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20 tags; keys
        #   1–63 characters, values up to 255. Filter on them with
        #   `GET /ai/sandboxes?tag[<key>]=<value>`.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :tags, Telnyx::Internal::Type::HashOf[String]

        # @!attribute timeout
        #   Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the sandbox runs
        #   until it's terminated. There's no maximum. Send an explicit `null` for no limit:
        #   a client that drops null fields gets the 300 s default.
        #
        #   @return [Integer, nil]
        optional :timeout, Integer, nil?: true

        # @!attribute workdir
        #   Absolute working directory (else `invalid_workdir`). Defaults to the image's
        #   WorkingDir, then `/`. Execs default to it too.
        #
        #   @return [String, nil]
        optional :workdir, String, nil?: true

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!method initialize(gpu:, image:, block_network: nil, cidr_allowlist: nil, command: nil, env: nil, idle_timeout: nil, log_bucket: nil, name: nil, queue_timeout: nil, readiness_probe: nil, secrets: nil, tags: nil, timeout: nil, workdir: nil, idempotency_key: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::SandboxCreateParams} for more details.
        #
        #   @param gpu [Telnyx::Models::AI::GPUSpec] The GPU type and a count from its `allowed_counts`, as listed by `GET /ai/sandbo
        #
        #   @param image [Telnyx::Models::AI::ImageSpec] The container image to run. The image must be publicly pullable and have a `linu
        #
        #   @param block_network [Boolean] No network at all, not even DNS (network mode `blocked`). Can't be combined with
        #
        #   @param cidr_allowlist [Array<String>, nil] Allow outbound traffic only to these CIDRs (network mode `allowlist`). Internal
        #
        #   @param command [Array<String>, nil] Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it to run the i
        #
        #   @param env [Hash{Symbol=>String}] Environment variables, on top of the image's. Names must be POSIX names and can'
        #
        #   @param idle_timeout [Integer, nil] End the sandbox (reason `idle_timeout`) after this many seconds of no activity.
        #
        #   @param log_bucket [String, nil] Your own Cloud Storage bucket for this sandbox's logs. It must exist, belong to
        #
        #   @param name [String, nil] Optional name, unique among your non-terminated sandboxes (else `name_conflict`)
        #
        #   @param queue_timeout [Integer] How long to wait before placement, in seconds: resolving the image, waiting for
        #
        #   @param readiness_probe [Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe, nil] How to tell the sandbox is ready; drives the `ready` field. Set exactly one of `
        #
        #   @param secrets [Array<String>] Identifiers of integration secrets, each given to the sandbox as an environment
        #
        #   @param tags [Hash{Symbol=>String}] Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20 tags; keys 1
        #
        #   @param timeout [Integer, nil] Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the sandbox runs
        #
        #   @param workdir [String, nil] Absolute working directory (else `invalid_workdir`). Defaults to the image's Wor
        #
        #   @param idempotency_key [String]
        #
        #   @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
