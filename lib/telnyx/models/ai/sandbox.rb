# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#list
      class Sandbox < Telnyx::Internal::Type::BaseModel
        # @!attribute id
        #   Sandbox ID (`sb-…`).
        #
        #   @return [String]
        required :id, String

        # @!attribute cidr_allowlist
        #   Allowed CIDRs, if any.
        #
        #   @return [Array<String>, nil]
        required :cidr_allowlist, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute command
        #   As requested.
        #
        #   @return [Array<String>, nil]
        required :command, Telnyx::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute cpu
        #   CPU cores: the GPU type's per-GPU default × the GPU count.
        #
        #   @return [Float]
        required :cpu, Float

        # @!attribute created_at
        #   When it was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute disk_gib
        #   Size in GiB of `/data`, the sandbox's own disk: the GPU type's per-GPU default ×
        #   the GPU count. Writing past it fails with "no space left on device", and the
        #   sandbox keeps running. Everything written outside `/data` counts against the
        #   root filesystem's separate limit (`root_disk_gib` in the GPU types list); going
        #   past that ends the sandbox with `disk_limit_exceeded`.
        #
        #   @return [Integer]
        required :disk_gib, Integer

        # @!attribute env
        #   As requested.
        #
        #   @return [Hash{Symbol=>String}]
        required :env, Telnyx::Internal::Type::HashOf[String]

        # @!attribute exit_code
        #   The main process's exit code; set whenever it ran.
        #
        #   @return [Integer, nil]
        required :exit_code, Integer, nil?: true

        # @!attribute gpu
        #   The rented GPU type and count.
        #
        #   @return [Telnyx::Models::AI::GPUSpec]
        required :gpu, -> { Telnyx::AI::GPUSpec }

        # @!attribute idle_timeout
        #   Idle timeout in seconds, if set.
        #
        #   @return [Integer, nil]
        required :idle_timeout, Integer, nil?: true

        # @!attribute image
        #   The container image to run. The image must be publicly pullable and have a
        #   `linux/amd64` variant.
        #
        #   @return [Telnyx::Models::AI::ImageSpec]
        required :image, -> { Telnyx::AI::ImageSpec }

        # @!attribute log_bucket
        #   The bucket the sandbox's logs go to, the bucket created for you included; `null`
        #   until it's known.
        #
        #   @return [String, nil]
        required :log_bucket, String, nil?: true

        # @!attribute logs_incomplete
        #   Some output is permanently missing from the archive.
        #
        #   @return [Boolean]
        required :logs_incomplete, Telnyx::Internal::Type::Boolean

        # @!attribute logs_incomplete_reason
        #   Why some of the sandbox's output is permanently missing from the archive:
        #   `log_bucket_unavailable` (the log bucket couldn't be written), `node_lost` (the
        #   sandbox's node was lost), `logs_missing` (output was lost on its way to the
        #   archive), `logs_unverified` (the sandbox's output couldn't be counted, so the
        #   archive can't be shown complete), or `size_cap_reached` (the output passed the
        #   size cap).
        #
        #   @return [Symbol, Telnyx::Models::AI::Sandbox::LogsIncompleteReason, nil]
        required :logs_incomplete_reason, enum: -> { Telnyx::AI::Sandbox::LogsIncompleteReason }, nil?: true

        # @!attribute memory_mib
        #   Memory in MiB: the GPU type's per-GPU default × the GPU count.
        #
        #   @return [Integer]
        required :memory_mib, Integer

        # @!attribute name
        #   Name, if one was given.
        #
        #   @return [String, nil]
        required :name, String, nil?: true

        # @!attribute network_mode
        #   Fixed at create.
        #
        #   @return [Symbol, Telnyx::Models::AI::Sandbox::NetworkMode]
        required :network_mode, enum: -> { Telnyx::AI::Sandbox::NetworkMode }

        # @!attribute queue_timeout
        #   Queue timeout in seconds.
        #
        #   @return [Integer]
        required :queue_timeout, Integer

        # @!attribute readiness_probe
        #   How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
        #   `tcp_port` or `exec`; the other may be omitted or `null`.
        #
        #   @return [Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe, nil]
        required :readiness_probe, union: -> { Telnyx::AI::ReadinessProbe }, nil?: true

        # @!attribute ready
        #   Whether the readiness probe passes. Without a probe, `true` once `running`.
        #
        #   @return [Boolean]
        required :ready, Telnyx::Internal::Type::Boolean

        # @!attribute resolved
        #   What actually runs, resolved before the sandbox is placed. Set once the image is
        #   resolved.
        #
        #   @return [Telnyx::Models::AI::Sandbox::Resolved, nil]
        required :resolved, -> { Telnyx::AI::Sandbox::Resolved }, nil?: true

        # @!attribute secrets
        #   The identifiers of the integration secrets given to the sandbox as environment
        #   variables. Values are never shown.
        #
        #   @return [Array<String>]
        required :secrets, Telnyx::Internal::Type::ArrayOf[String]

        # @!attribute started_at
        #   When it entered `running`.
        #
        #   @return [Time, nil]
        required :started_at, Time, nil?: true

        # @!attribute state
        #   Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
        #   `scheduled` → `starting` (pulling the image) → `running` → `terminated`. Any
        #   non-terminal state can go straight to `terminated`, which is final.
        #
        #   @return [Symbol, Telnyx::Models::AI::SandboxState]
        required :state, enum: -> { Telnyx::AI::SandboxState }

        # @!attribute tags
        #   Your tags.
        #
        #   @return [Hash{Symbol=>String}]
        required :tags, Telnyx::Internal::Type::HashOf[String]

        # @!attribute terminated_at
        #   When it entered `terminated`.
        #
        #   @return [Time, nil]
        required :terminated_at, Time, nil?: true

        # @!attribute termination_message
        #   Why the sandbox ended, when there's more to say than `termination_reason`. Set
        #   in three cases only. With `image_pull_failed`, before the sandbox ran: the
        #   registry's own message, or what Telnyx's checks of the image found (the
        #   reference, the image's platform, ENTRYPOINT/CMD, WorkingDir or User). Text from
        #   your registry is shown as received, cleaned of control characters. With
        #   `internal_error`: a short reason from Telnyx, such as the sandbox's disk not
        #   being ready. With `secret_not_found`: which secret couldn't be read, and why.
        #
        #   @return [String, nil]
        required :termination_message, String, nil?: true

        # @!attribute termination_reason
        #   Why the sandbox ended. Always set once `state` is `terminated`.
        #
        #   - Before running: `queue_timeout`, `terminated_by_user` (cancelled while
        #     queued), `image_pull_failed` (the image can't be used; `termination_message`
        #     says why when it's known), `no_command` (the image has no ENTRYPOINT or CMD
        #     and no `command` was given), `secret_not_found` (a secret named in `secrets`
        #     couldn't be read when the sandbox started; `termination_message` says which),
        #     `account_suspended`, `killed_by_operator`, `spend_limit_reached`,
        #     `internal_error`.
        #   - From running: `exit` (see `exit_code`), `timeout`, `idle_timeout`,
        #     `terminated_by_user`, `oom_killed`, `disk_limit_exceeded`,
        #     `account_suspended`, `killed_by_operator`, `spend_limit_reached`, `node_lost`,
        #     `internal_error`.
        #
        #   `spend_limit_reached`: your account, or the API key that created the sandbox,
        #   reached its Sandboxes spend limit. A sandbox ended this way isn't restarted when
        #   the limit is raised.
        #
        #   @return [Symbol, Telnyx::Models::AI::Sandbox::TerminationReason, nil]
        required :termination_reason, enum: -> { Telnyx::AI::Sandbox::TerminationReason }, nil?: true

        # @!attribute timeout
        #   Maximum lifetime in seconds; `null` means no limit.
        #
        #   @return [Integer, nil]
        required :timeout, Integer, nil?: true

        # @!attribute workdir
        #   As requested.
        #
        #   @return [String, nil]
        required :workdir, String, nil?: true

        # @!method initialize(id:, cidr_allowlist:, command:, cpu:, created_at:, disk_gib:, env:, exit_code:, gpu:, idle_timeout:, image:, log_bucket:, logs_incomplete:, logs_incomplete_reason:, memory_mib:, name:, network_mode:, queue_timeout:, readiness_probe:, ready:, resolved:, secrets:, started_at:, state:, tags:, terminated_at:, termination_message:, termination_reason:, timeout:, workdir:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AI::Sandbox} for more details.
        #
        #   A sandbox: one container image running in its own virtual machine. Terminated
        #   sandboxes stay readable for at least 30 days.
        #
        #   @param id [String] Sandbox ID (`sb-…`).
        #
        #   @param cidr_allowlist [Array<String>, nil] Allowed CIDRs, if any.
        #
        #   @param command [Array<String>, nil] As requested.
        #
        #   @param cpu [Float] CPU cores: the GPU type's per-GPU default × the GPU count.
        #
        #   @param created_at [Time] When it was created.
        #
        #   @param disk_gib [Integer] Size in GiB of `/data`, the sandbox's own disk: the GPU type's per-GPU default ×
        #
        #   @param env [Hash{Symbol=>String}] As requested.
        #
        #   @param exit_code [Integer, nil] The main process's exit code; set whenever it ran.
        #
        #   @param gpu [Telnyx::Models::AI::GPUSpec] The rented GPU type and count.
        #
        #   @param idle_timeout [Integer, nil] Idle timeout in seconds, if set.
        #
        #   @param image [Telnyx::Models::AI::ImageSpec] The container image to run. The image must be publicly pullable and have a `linu
        #
        #   @param log_bucket [String, nil] The bucket the sandbox's logs go to, the bucket created for you included; `null`
        #
        #   @param logs_incomplete [Boolean] Some output is permanently missing from the archive.
        #
        #   @param logs_incomplete_reason [Symbol, Telnyx::Models::AI::Sandbox::LogsIncompleteReason, nil] Why some of the sandbox's output is permanently missing from the archive:
        #
        #   @param memory_mib [Integer] Memory in MiB: the GPU type's per-GPU default × the GPU count.
        #
        #   @param name [String, nil] Name, if one was given.
        #
        #   @param network_mode [Symbol, Telnyx::Models::AI::Sandbox::NetworkMode] Fixed at create.
        #
        #   @param queue_timeout [Integer] Queue timeout in seconds.
        #
        #   @param readiness_probe [Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe, nil] How to tell the sandbox is ready; drives the `ready` field. Set exactly one of `
        #
        #   @param ready [Boolean] Whether the readiness probe passes. Without a probe, `true` once `running`.
        #
        #   @param resolved [Telnyx::Models::AI::Sandbox::Resolved, nil] What actually runs, resolved before the sandbox is placed. Set once the image
        #
        #   @param secrets [Array<String>] The identifiers of the integration secrets given to the sandbox as environment v
        #
        #   @param started_at [Time, nil] When it entered `running`.
        #
        #   @param state [Symbol, Telnyx::Models::AI::SandboxState] Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
        #
        #   @param tags [Hash{Symbol=>String}] Your tags.
        #
        #   @param terminated_at [Time, nil] When it entered `terminated`.
        #
        #   @param termination_message [String, nil] Why the sandbox ended, when there's more to say than `termination_reason`. Set i
        #
        #   @param termination_reason [Symbol, Telnyx::Models::AI::Sandbox::TerminationReason, nil] Why the sandbox ended. Always set once `state` is `terminated`.
        #
        #   @param timeout [Integer, nil] Maximum lifetime in seconds; `null` means no limit.
        #
        #   @param workdir [String, nil] As requested.

        # Why some of the sandbox's output is permanently missing from the archive:
        # `log_bucket_unavailable` (the log bucket couldn't be written), `node_lost` (the
        # sandbox's node was lost), `logs_missing` (output was lost on its way to the
        # archive), `logs_unverified` (the sandbox's output couldn't be counted, so the
        # archive can't be shown complete), or `size_cap_reached` (the output passed the
        # size cap).
        #
        # @see Telnyx::Models::AI::Sandbox#logs_incomplete_reason
        module LogsIncompleteReason
          extend Telnyx::Internal::Type::Enum

          LOG_BUCKET_UNAVAILABLE = :log_bucket_unavailable
          NODE_LOST = :node_lost
          LOGS_MISSING = :logs_missing
          LOGS_UNVERIFIED = :logs_unverified
          SIZE_CAP_REACHED = :size_cap_reached

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Fixed at create.
        #
        # @see Telnyx::Models::AI::Sandbox#network_mode
        module NetworkMode
          extend Telnyx::Internal::Type::Enum

          PUBLIC = :public
          BLOCKED = :blocked
          ALLOWLIST = :allowlist

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Telnyx::Models::AI::Sandbox#resolved
        class Resolved < Telnyx::Internal::Type::BaseModel
          # @!attribute command
          #   Final argv.
          #
          #   @return [Array<String>]
          required :command, Telnyx::Internal::Type::ArrayOf[String]

          # @!attribute image
          #   Image pinned by digest: `host/repo@sha256:…`.
          #
          #   @return [String]
          required :image, String

          # @!attribute workdir
          #   Final working directory.
          #
          #   @return [String]
          required :workdir, String

          # @!method initialize(command:, image:, workdir:)
          #   What actually runs, resolved before the sandbox is placed. Set once the image is
          #   resolved.
          #
          #   @param command [Array<String>] Final argv.
          #
          #   @param image [String] Image pinned by digest: `host/repo@sha256:…`.
          #
          #   @param workdir [String] Final working directory.
        end

        # Why the sandbox ended. Always set once `state` is `terminated`.
        #
        # - Before running: `queue_timeout`, `terminated_by_user` (cancelled while
        #   queued), `image_pull_failed` (the image can't be used; `termination_message`
        #   says why when it's known), `no_command` (the image has no ENTRYPOINT or CMD
        #   and no `command` was given), `secret_not_found` (a secret named in `secrets`
        #   couldn't be read when the sandbox started; `termination_message` says which),
        #   `account_suspended`, `killed_by_operator`, `spend_limit_reached`,
        #   `internal_error`.
        # - From running: `exit` (see `exit_code`), `timeout`, `idle_timeout`,
        #   `terminated_by_user`, `oom_killed`, `disk_limit_exceeded`,
        #   `account_suspended`, `killed_by_operator`, `spend_limit_reached`, `node_lost`,
        #   `internal_error`.
        #
        # `spend_limit_reached`: your account, or the API key that created the sandbox,
        # reached its Sandboxes spend limit. A sandbox ended this way isn't restarted when
        # the limit is raised.
        #
        # @see Telnyx::Models::AI::Sandbox#termination_reason
        module TerminationReason
          extend Telnyx::Internal::Type::Enum

          EXIT = :exit
          TIMEOUT = :timeout
          IDLE_TIMEOUT = :idle_timeout
          QUEUE_TIMEOUT = :queue_timeout
          TERMINATED_BY_USER = :terminated_by_user
          IMAGE_PULL_FAILED = :image_pull_failed
          NO_COMMAND = :no_command
          SECRET_NOT_FOUND = :secret_not_found
          OOM_KILLED = :oom_killed
          DISK_LIMIT_EXCEEDED = :disk_limit_exceeded
          ACCOUNT_SUSPENDED = :account_suspended
          KILLED_BY_OPERATOR = :killed_by_operator
          SPEND_LIMIT_REACHED = :spend_limit_reached
          NODE_LOST = :node_lost
          INTERNAL_ERROR = :internal_error

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
