# typed: strong

module Telnyx
  module Models
    module AI
      class Sandbox < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias { T.any(Telnyx::AI::Sandbox, Telnyx::Internal::AnyHash) }

        # Sandbox ID (`sb-…`).
        sig { returns(String) }
        attr_accessor :id

        # Allowed CIDRs, if any.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :cidr_allowlist

        # As requested.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :command

        # CPU cores: the GPU type's per-GPU default × the GPU count.
        sig { returns(Float) }
        attr_accessor :cpu

        # When it was created.
        sig { returns(Time) }
        attr_accessor :created_at

        # Size in GiB of `/data`, the sandbox's own disk: the GPU type's per-GPU default ×
        # the GPU count. Writing past it fails with "no space left on device", and the
        # sandbox keeps running. Everything written outside `/data` counts against the
        # root filesystem's separate limit (`root_disk_gib` in the GPU types list); going
        # past that ends the sandbox with `disk_limit_exceeded`.
        sig { returns(Integer) }
        attr_accessor :disk_gib

        # As requested.
        sig { returns(T::Hash[Symbol, String]) }
        attr_accessor :env

        # The main process's exit code; set whenever it ran.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :exit_code

        # The rented GPU type and count.
        sig { returns(Telnyx::AI::GPUSpec) }
        attr_reader :gpu

        sig { params(gpu: Telnyx::AI::GPUSpec::OrHash).void }
        attr_writer :gpu

        # Idle timeout in seconds, if set.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :idle_timeout

        # The container image to run. The image must be publicly pullable and have a
        # `linux/amd64` variant.
        sig { returns(Telnyx::AI::ImageSpec) }
        attr_reader :image

        sig { params(image: Telnyx::AI::ImageSpec::OrHash).void }
        attr_writer :image

        # The bucket the sandbox's logs go to, the bucket created for you included; `null`
        # until it's known.
        sig { returns(T.nilable(String)) }
        attr_accessor :log_bucket

        # Some output is permanently missing from the archive.
        sig { returns(T::Boolean) }
        attr_accessor :logs_incomplete

        # Why some of the sandbox's output is permanently missing from the archive:
        # `log_bucket_unavailable` (the log bucket couldn't be written), `node_lost` (the
        # sandbox's node was lost), `logs_missing` (output was lost on its way to the
        # archive), `logs_unverified` (the sandbox's output couldn't be counted, so the
        # archive can't be shown complete), or `size_cap_reached` (the output passed the
        # size cap).
        sig do
          returns(
            T.nilable(Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol)
          )
        end
        attr_accessor :logs_incomplete_reason

        # Memory in MiB: the GPU type's per-GPU default × the GPU count.
        sig { returns(Integer) }
        attr_accessor :memory_mib

        # Name, if one was given.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Fixed at create.
        sig { returns(Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol) }
        attr_accessor :network_mode

        # Queue timeout in seconds.
        sig { returns(Integer) }
        attr_accessor :queue_timeout

        # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
        # `tcp_port` or `exec`; the other may be omitted or `null`.
        sig { returns(T.nilable(Telnyx::AI::ReadinessProbe::Variants)) }
        attr_accessor :readiness_probe

        # Whether the readiness probe passes. Without a probe, `true` once `running`.
        sig { returns(T::Boolean) }
        attr_accessor :ready

        # What actually runs, resolved before the sandbox is placed. Set once the image is
        # resolved.
        sig { returns(T.nilable(Telnyx::AI::Sandbox::Resolved)) }
        attr_reader :resolved

        sig do
          params(
            resolved: T.nilable(Telnyx::AI::Sandbox::Resolved::OrHash)
          ).void
        end
        attr_writer :resolved

        # The identifiers of the integration secrets given to the sandbox as environment
        # variables. Values are never shown.
        sig { returns(T::Array[String]) }
        attr_accessor :secrets

        # When it entered `running`.
        sig { returns(T.nilable(Time)) }
        attr_accessor :started_at

        # Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
        # `scheduled` → `starting` (pulling the image) → `running` → `terminated`. Any
        # non-terminal state can go straight to `terminated`, which is final.
        sig { returns(Telnyx::AI::SandboxState::TaggedSymbol) }
        attr_accessor :state

        # Your tags.
        sig { returns(T::Hash[Symbol, String]) }
        attr_accessor :tags

        # When it entered `terminated`.
        sig { returns(T.nilable(Time)) }
        attr_accessor :terminated_at

        # Why the sandbox ended, when there's more to say than `termination_reason`. Set
        # in three cases only. With `image_pull_failed`, before the sandbox ran: the
        # registry's own message, or what Telnyx's checks of the image found (the
        # reference, the image's platform, ENTRYPOINT/CMD, WorkingDir or User). Text from
        # your registry is shown as received, cleaned of control characters. With
        # `internal_error`: a short reason from Telnyx, such as the sandbox's disk not
        # being ready. With `secret_not_found`: which secret couldn't be read, and why.
        sig { returns(T.nilable(String)) }
        attr_accessor :termination_message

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
        sig do
          returns(
            T.nilable(Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol)
          )
        end
        attr_accessor :termination_reason

        # Maximum lifetime in seconds; `null` means no limit.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :timeout

        # As requested.
        sig { returns(T.nilable(String)) }
        attr_accessor :workdir

        # A sandbox: one container image running in its own virtual machine. Terminated
        # sandboxes stay readable for at least 30 days.
        sig do
          params(
            id: String,
            cidr_allowlist: T.nilable(T::Array[String]),
            command: T.nilable(T::Array[String]),
            cpu: Float,
            created_at: Time,
            disk_gib: Integer,
            env: T::Hash[Symbol, String],
            exit_code: T.nilable(Integer),
            gpu: Telnyx::AI::GPUSpec::OrHash,
            idle_timeout: T.nilable(Integer),
            image: Telnyx::AI::ImageSpec::OrHash,
            log_bucket: T.nilable(String),
            logs_incomplete: T::Boolean,
            logs_incomplete_reason:
              T.nilable(Telnyx::AI::Sandbox::LogsIncompleteReason::OrSymbol),
            memory_mib: Integer,
            name: T.nilable(String),
            network_mode: Telnyx::AI::Sandbox::NetworkMode::OrSymbol,
            queue_timeout: Integer,
            readiness_probe:
              T.nilable(
                T.any(
                  Telnyx::AI::ReadinessProbe::TcpPortProbe::OrHash,
                  Telnyx::AI::ReadinessProbe::ExecProbe::OrHash
                )
              ),
            ready: T::Boolean,
            resolved: T.nilable(Telnyx::AI::Sandbox::Resolved::OrHash),
            secrets: T::Array[String],
            started_at: T.nilable(Time),
            state: Telnyx::AI::SandboxState::OrSymbol,
            tags: T::Hash[Symbol, String],
            terminated_at: T.nilable(Time),
            termination_message: T.nilable(String),
            termination_reason:
              T.nilable(Telnyx::AI::Sandbox::TerminationReason::OrSymbol),
            timeout: T.nilable(Integer),
            workdir: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Sandbox ID (`sb-…`).
          id:,
          # Allowed CIDRs, if any.
          cidr_allowlist:,
          # As requested.
          command:,
          # CPU cores: the GPU type's per-GPU default × the GPU count.
          cpu:,
          # When it was created.
          created_at:,
          # Size in GiB of `/data`, the sandbox's own disk: the GPU type's per-GPU default ×
          # the GPU count. Writing past it fails with "no space left on device", and the
          # sandbox keeps running. Everything written outside `/data` counts against the
          # root filesystem's separate limit (`root_disk_gib` in the GPU types list); going
          # past that ends the sandbox with `disk_limit_exceeded`.
          disk_gib:,
          # As requested.
          env:,
          # The main process's exit code; set whenever it ran.
          exit_code:,
          # The rented GPU type and count.
          gpu:,
          # Idle timeout in seconds, if set.
          idle_timeout:,
          # The container image to run. The image must be publicly pullable and have a
          # `linux/amd64` variant.
          image:,
          # The bucket the sandbox's logs go to, the bucket created for you included; `null`
          # until it's known.
          log_bucket:,
          # Some output is permanently missing from the archive.
          logs_incomplete:,
          # Why some of the sandbox's output is permanently missing from the archive:
          # `log_bucket_unavailable` (the log bucket couldn't be written), `node_lost` (the
          # sandbox's node was lost), `logs_missing` (output was lost on its way to the
          # archive), `logs_unverified` (the sandbox's output couldn't be counted, so the
          # archive can't be shown complete), or `size_cap_reached` (the output passed the
          # size cap).
          logs_incomplete_reason:,
          # Memory in MiB: the GPU type's per-GPU default × the GPU count.
          memory_mib:,
          # Name, if one was given.
          name:,
          # Fixed at create.
          network_mode:,
          # Queue timeout in seconds.
          queue_timeout:,
          # How to tell the sandbox is ready; drives the `ready` field. Set exactly one of
          # `tcp_port` or `exec`; the other may be omitted or `null`.
          readiness_probe:,
          # Whether the readiness probe passes. Without a probe, `true` once `running`.
          ready:,
          # What actually runs, resolved before the sandbox is placed. Set once the image is
          # resolved.
          resolved:,
          # The identifiers of the integration secrets given to the sandbox as environment
          # variables. Values are never shown.
          secrets:,
          # When it entered `running`.
          started_at:,
          # Lifecycle state: `queued` → `preparing` (GPU preparation, when needed) →
          # `scheduled` → `starting` (pulling the image) → `running` → `terminated`. Any
          # non-terminal state can go straight to `terminated`, which is final.
          state:,
          # Your tags.
          tags:,
          # When it entered `terminated`.
          terminated_at:,
          # Why the sandbox ended, when there's more to say than `termination_reason`. Set
          # in three cases only. With `image_pull_failed`, before the sandbox ran: the
          # registry's own message, or what Telnyx's checks of the image found (the
          # reference, the image's platform, ENTRYPOINT/CMD, WorkingDir or User). Text from
          # your registry is shown as received, cleaned of control characters. With
          # `internal_error`: a short reason from Telnyx, such as the sandbox's disk not
          # being ready. With `secret_not_found`: which secret couldn't be read, and why.
          termination_message:,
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
          termination_reason:,
          # Maximum lifetime in seconds; `null` means no limit.
          timeout:,
          # As requested.
          workdir:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              cidr_allowlist: T.nilable(T::Array[String]),
              command: T.nilable(T::Array[String]),
              cpu: Float,
              created_at: Time,
              disk_gib: Integer,
              env: T::Hash[Symbol, String],
              exit_code: T.nilable(Integer),
              gpu: Telnyx::AI::GPUSpec,
              idle_timeout: T.nilable(Integer),
              image: Telnyx::AI::ImageSpec,
              log_bucket: T.nilable(String),
              logs_incomplete: T::Boolean,
              logs_incomplete_reason:
                T.nilable(
                  Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
                ),
              memory_mib: Integer,
              name: T.nilable(String),
              network_mode: Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol,
              queue_timeout: Integer,
              readiness_probe: T.nilable(Telnyx::AI::ReadinessProbe::Variants),
              ready: T::Boolean,
              resolved: T.nilable(Telnyx::AI::Sandbox::Resolved),
              secrets: T::Array[String],
              started_at: T.nilable(Time),
              state: Telnyx::AI::SandboxState::TaggedSymbol,
              tags: T::Hash[Symbol, String],
              terminated_at: T.nilable(Time),
              termination_message: T.nilable(String),
              termination_reason:
                T.nilable(Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol),
              timeout: T.nilable(Integer),
              workdir: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # Why some of the sandbox's output is permanently missing from the archive:
        # `log_bucket_unavailable` (the log bucket couldn't be written), `node_lost` (the
        # sandbox's node was lost), `logs_missing` (output was lost on its way to the
        # archive), `logs_unverified` (the sandbox's output couldn't be counted, so the
        # archive can't be shown complete), or `size_cap_reached` (the output passed the
        # size cap).
        module LogsIncompleteReason
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::Sandbox::LogsIncompleteReason)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOG_BUCKET_UNAVAILABLE =
            T.let(
              :log_bucket_unavailable,
              Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
            )
          NODE_LOST =
            T.let(
              :node_lost,
              Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
            )
          LOGS_MISSING =
            T.let(
              :logs_missing,
              Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
            )
          LOGS_UNVERIFIED =
            T.let(
              :logs_unverified,
              Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
            )
          SIZE_CAP_REACHED =
            T.let(
              :size_cap_reached,
              Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::AI::Sandbox::LogsIncompleteReason::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Fixed at create.
        module NetworkMode
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Telnyx::AI::Sandbox::NetworkMode) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PUBLIC =
            T.let(:public, Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol)
          BLOCKED =
            T.let(:blocked, Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol)
          ALLOWLIST =
            T.let(:allowlist, Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Telnyx::AI::Sandbox::NetworkMode::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class Resolved < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Telnyx::AI::Sandbox::Resolved, Telnyx::Internal::AnyHash)
            end

          # Final argv.
          sig { returns(T::Array[String]) }
          attr_accessor :command

          # Image pinned by digest: `host/repo@sha256:…`.
          sig { returns(String) }
          attr_accessor :image

          # Final working directory.
          sig { returns(String) }
          attr_accessor :workdir

          # What actually runs, resolved before the sandbox is placed. Set once the image is
          # resolved.
          sig do
            params(
              command: T::Array[String],
              image: String,
              workdir: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Final argv.
            command:,
            # Image pinned by digest: `host/repo@sha256:…`.
            image:,
            # Final working directory.
            workdir:
          )
          end

          sig do
            override.returns(
              { command: T::Array[String], image: String, workdir: String }
            )
          end
          def to_hash
          end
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
        module TerminationReason
          extend Telnyx::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Telnyx::AI::Sandbox::TerminationReason)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EXIT =
            T.let(:exit, Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol)
          TIMEOUT =
            T.let(
              :timeout,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          IDLE_TIMEOUT =
            T.let(
              :idle_timeout,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          QUEUE_TIMEOUT =
            T.let(
              :queue_timeout,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          TERMINATED_BY_USER =
            T.let(
              :terminated_by_user,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          IMAGE_PULL_FAILED =
            T.let(
              :image_pull_failed,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          NO_COMMAND =
            T.let(
              :no_command,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          SECRET_NOT_FOUND =
            T.let(
              :secret_not_found,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          OOM_KILLED =
            T.let(
              :oom_killed,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          DISK_LIMIT_EXCEEDED =
            T.let(
              :disk_limit_exceeded,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          ACCOUNT_SUSPENDED =
            T.let(
              :account_suspended,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          KILLED_BY_OPERATOR =
            T.let(
              :killed_by_operator,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          SPEND_LIMIT_REACHED =
            T.let(
              :spend_limit_reached,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          NODE_LOST =
            T.let(
              :node_lost,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )
          INTERNAL_ERROR =
            T.let(
              :internal_error,
              Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Telnyx::AI::Sandbox::TerminationReason::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
