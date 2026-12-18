# typed: strong

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Run commands in a running sandbox.
        sig { returns(Telnyx::Resources::AI::Sandboxes::Execs) }
        attr_reader :execs

        # Read, write, list and delete files inside a running sandbox.
        sig { returns(Telnyx::Resources::AI::Sandboxes::Files) }
        attr_reader :files

        # Create, find, wait for, tag and terminate sandboxes, and close the main
        # process's stdin.
        sig { returns(Telnyx::Resources::AI::Sandboxes::Stdin) }
        attr_reader :stdin

        # Creates a sandbox and returns it at once in state `queued`. It then starts in
        # the background (`queued` → `preparing`, when its GPUs need preparing →
        # `scheduled` → `starting` → `running`); follow it with
        # `GET /ai/sandboxes/{sandbox_id}`, or wait for it to end with
        # `GET /ai/sandboxes/{sandbox_id}/wait`.
        #
        # Set `gpu` to a type and a count from its `allowed_counts`, as listed by
        # `GET /ai/sandbox-gpu-types`: from one GPU up to the type's largest count, which
        # is a whole GPU node. The sandbox's CPU, memory and disk are the type's per-GPU
        # sizes × the count.
        #
        # Defaults: `timeout` 300 s (send `null` for no limit), `queue_timeout` 600 s,
        # network mode `public`.
        #
        # When there's no capacity, the sandbox waits in the queue for up to
        # `queue_timeout`; queued and preparing time isn't billed. A create that would
        # take your organization over its GPU limit for the type fails at once with
        # `quota_exceeded`; contact support to raise the limit.
        #
        # Each identifier in `secrets` names one of your organization's integration
        # secrets and becomes an environment variable named by the identifier in upper
        # case (`hf_token` → `HF_TOKEN`), holding the secret's value when the sandbox
        # starts. Only `bearer` secrets whose identifiers are lowercase letters, digits
        # and `_` (not starting with a digit) can be named; anything else fails at once
        # with `invalid_env` or `unknown_secret`. A secret deleted before the sandbox
        # starts ends it with `secret_not_found`.
        #
        # Send an `Idempotency-Key`: if the response is lost, a retry with the same key
        # returns the same sandbox instead of starting (and billing) a second one.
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
          ).returns(Telnyx::AI::SandboxRespData)
        end
        def create(
          # Body param: The GPU type and a count from its `allowed_counts`, as listed by
          # `GET /ai/sandbox-gpu-types`. The sandbox gets that many GPUs of the type, with
          # the type's per-GPU CPU, memory and disk × the count.
          gpu:,
          # Body param: The container image to run. The image must be publicly pullable and
          # have a `linux/amd64` variant.
          image:,
          # Body param: No network at all, not even DNS (network mode `blocked`). Can't be
          # combined with `cidr_allowlist`.
          block_network: nil,
          # Body param: Allow outbound traffic only to these CIDRs (network mode
          # `allowlist`). Internal address ranges are always excluded; a CIDR entirely
          # inside them fails with `cidr_not_allowed`. DNS isn't included: allow your
          # resolver's addresses, or connect by IP. Can't be combined with `block_network`.
          cidr_allowlist: nil,
          # Body param: Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it
          # to run the image's own ENTRYPOINT + CMD; if the image has neither, the sandbox
          # ends with `termination_reason: no_command`.
          command: nil,
          # Body param: Environment variables, on top of the image's. Names must be POSIX
          # names and can't start with `TELNYX_SANDBOX_`; at most 256 variables, 32 KiB each
          # and 256 KiB in total (else `invalid_env`). A secret wins over a plain variable
          # of the same name.
          env: nil,
          # Body param: End the sandbox (reason `idle_timeout`) after this many seconds of
          # no activity. Activity is an exec running, starting or finishing, and stdin
          # written to an exec or to the main process. Reading output doesn't count, nor do
          # file calls (reading, writing, listing or deleting files), nor does the main
          # process's own work: a sandbox whose main process is a server, with nothing else
          # going on, ends after `idle_timeout`. Must not exceed `timeout` when that is a
          # number. Default: none.
          idle_timeout: nil,
          # Body param: Your own Cloud Storage bucket for this sandbox's logs. It must
          # exist, belong to your organization, be in the Cloud Storage region this service
          # keeps sandbox logs in, and be writable; otherwise the create fails with
          # `log_bucket_not_allowed`. Omit it to use a bucket created for you in your
          # account, with a 30-day lifecycle rule; the sandbox waits for that bucket before
          # it waits for capacity.
          log_bucket: nil,
          # Body param: Optional name, unique among your non-terminated sandboxes (else
          # `name_conflict`); reusable once the sandbox holding it is terminated. Look it up
          # with `GET /ai/sandboxes?name=…`.
          name: nil,
          # Body param: How long to wait before placement, in seconds: resolving the image,
          # waiting for capacity and preparing GPUs all count. Then the sandbox ends with
          # `queue_timeout`, so with `0` it always does. Queued and preparing time isn't
          # billed.
          queue_timeout: nil,
          # Body param: How to tell the sandbox is ready; drives the `ready` field. Set
          # exactly one of `tcp_port` or `exec`; the other may be omitted or `null`.
          readiness_probe: nil,
          # Body param: Identifiers of integration secrets, each given to the sandbox as an
          # environment variable named by the identifier in upper case (`hf_token` →
          # `HF_TOKEN`), holding the secret's value when the sandbox starts. Identifiers
          # must be lowercase letters, digits and `_`, not starting with a digit, at most
          # 253 characters; at most 32 secrets, none twice (else `invalid_env`). Only
          # `bearer` secrets of your organization can be named (else `unknown_secret`). A
          # secret wins over an `env` variable of the same name. Values are never stored or
          # returned. If a secret is deleted before the sandbox starts, the sandbox ends
          # with `secret_not_found`.
          secrets: nil,
          # Body param: Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20
          # tags; keys 1–63 characters, values up to 255. Filter on them with
          # `GET /ai/sandboxes?tag[<key>]=<value>`.
          tags: nil,
          # Body param: Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the
          # sandbox runs until it's terminated. There's no maximum. Send an explicit `null`
          # for no limit: a client that drops null fields gets the 300 s default.
          timeout: nil,
          # Body param: Absolute working directory (else `invalid_workdir`). Defaults to the
          # image's WorkingDir, then `/`. Execs default to it too.
          workdir: nil,
          # Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters)
          # that makes the call safe to retry. Within 24 h, the same key with the same
          # request returns the stored response instead of acting twice; the same key with a
          # different request fails with `idempotency_key_reused`; a request with a key
          # that's still being processed fails with `request_in_progress`.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # Returns one sandbox: its `state`, `termination_reason`, `exit_code` and `ready`,
        # what was requested, and what was resolved. Poll it to follow a sandbox starting
        # up (`state: running`, `ready: true`).
        #
        # Terminated sandboxes stay readable for at least 30 days.
        sig do
          params(
            sandbox_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::SandboxRespData)
        end
        def retrieve(
          # Sandbox ID (`sb-…`).
          sandbox_id,
          request_options: {}
        )
        end

        # Replaces the sandbox's whole tag set; `{}` clears it. Tags are the only thing
        # you can change after create; any other field is rejected. Works on terminated
        # sandboxes too.
        sig do
          params(
            sandbox_id: String,
            tags: T::Hash[Symbol, String],
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::SandboxRespData)
        end
        def update(
          # Path param: Sandbox ID (`sb-…`).
          sandbox_id,
          # Body param: Replaces the whole tag set; `{}` clears it. Your own key/value
          # labels, e.g. `{"project": "llm-ft"}`. At most 20 tags; keys 1–63 characters,
          # values up to 255. Filter on them with `GET /ai/sandboxes?tag[<key>]=<value>`.
          tags:,
          # Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters)
          # that makes the call safe to retry. Within 24 h, the same key with the same
          # request returns the stored response instead of acting twice; the same key with a
          # different request fails with `idempotency_key_reused`; a request with a key
          # that's still being processed fails with `request_in_progress`.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # Lists your organization's sandboxes, newest first. Without `state`, only
        # non-terminated sandboxes are listed; add `state=terminated` for finished ones.
        # Filter by exact `name`, or by tags with `tag[<key>]=<value>`; every given tag
        # must match.
        #
        # Terminated sandboxes stay readable for at least 30 days.
        sig do
          params(
            name: String,
            page_number: Integer,
            page_size: Integer,
            state: T::Array[Telnyx::AI::SandboxState::OrSymbol],
            tag: T::Hash[Symbol, String],
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(
            Telnyx::Internal::DefaultFlatPagination[Telnyx::AI::Sandbox]
          )
        end
        def list(
          # Exact sandbox name.
          name: nil,
          # Page number (1-based).
          page_number: nil,
          # Number of items per page (max 100).
          page_size: nil,
          # One or more states (repeat the parameter). Without it, only non-terminated
          # sandboxes are listed.
          state: nil,
          # Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
          tag: nil,
          request_options: {}
        )
        end

        # The output (stdout and stderr) of the sandbox's main process. Exec output isn't
        # included; read it through the exec attach WebSocket.
        #
        # - **`follow=false` (default):** one page of stored output as JSON, in order.
        #   Paging uses a cursor, not page numbers, because the log keeps growing: pass
        #   `meta.next_page_after` as `page[after]` for the next page.
        #   `meta.next_page_after` is `null` once you've reached the end of what's stored
        #   so far; keep your last position to poll a running sandbox.
        # - **`follow=true`:** a Server-Sent Events stream (`text/event-stream`): the
        #   output stored so far, then new output a few seconds after the sandbox prints
        #   it. Every `log` and `gap` event's `id` is a position: after a cut connection
        #   (e.g. the edge proxy's ~600 s connection limit), reconnect with
        #   `Last-Event-ID` (or `page[after]`) to continue without gaps or duplicates. A
        #   heartbeat comment arrives every 30 s. Once the sandbox has ended and every
        #   stored line was sent, an `end` event says how its log ended: `complete`,
        #   `incomplete` (with `reason`), or `settling` (a later read may return more);
        #   then the stream closes. A sandbox that hasn't ended, queued ones included,
        #   never gets `end`.
        #
        # Every line names its stream, and `stream=stdout|stderr` keeps only that stream's
        # lines (and the gaps that touch it), with either value of `follow`. Lines are in
        # the order they were stored, which closely follows the order the sandbox printed
        # them (lines a few seconds apart can interleave); each carries the time it was
        # written, to the nanosecond. Lines are cut at 256 KiB, and bytes that weren't
        # valid UTF-8 appear as U+FFFD.
        #
        # Output that isn't available is shown in place as a `gap` entry, never skipped,
        # with its reason: `expired` (past its retention, or removed or changed in your
        # bucket), `log_bucket_unavailable` (your bucket couldn't be written) or
        # `size_cap_reached`. A position that isn't one this API returned is a `422`.
        #
        # The logs are stored in your own Cloud Storage bucket (the sandbox's
        # `log_bucket`), where you can also read them with any S3 tool: under
        # `sandboxes/{sandbox_id}/`, zstd-compressed NDJSON objects, one record per line,
        # `{"ts": …, "stream": "stdout"|"stderr", "line": …}`: chunk objects
        # (`chunks/<sha256>.ndjson.zst`) while the sandbox runs, then the whole log as
        # `logs-<id>-<nnnn>.ndjson.zst`.
        sig do
          params(
            sandbox_id: String,
            follow: T::Boolean,
            page_after: String,
            page_size: Integer,
            stream: Telnyx::AI::LogStream::OrSymbol,
            last_event_id: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::SandboxRetrieveLogsResponse)
        end
        def retrieve_logs(
          # Path param: Sandbox ID (`sb-…`).
          sandbox_id,
          # Query param: `false`: one page of stored output as JSON. `true`: a Server-Sent
          # Events stream of the stored output, then new output as it's stored, until the
          # sandbox ends.
          follow: nil,
          # Query param: Continue after this position (`meta.next_page_after`, or an event
          # `id`). Omit it to start at the beginning of the retained log.
          page_after: nil,
          # Query param: Entries per page (max 100); `follow=false` only.
          page_size: nil,
          # Query param: Only `stdout` or only `stderr` (and the gaps that touch it), with
          # either value of `follow`.
          stream: nil,
          # Header param: SSE resume: the last event `id` received. Same as `page[after]`,
          # which wins when both are given.
          last_event_id: nil,
          request_options: {}
        )
        end

        # The latest values plus a per-minute series for a time range: CPU, memory, disk,
        # network, and each GPU's utilization and memory. The range defaults to the last
        # 60 minutes of the sandbox's life (up to now, or to its end) and spans at most 24
        # h; the series has one point per 60 s, is empty where nothing is stored, and is
        # kept 30 days.
        #
        # CPU, network and disk are measured on the host, outside the sandbox; disk is the
        # bytes used on `/data`, the sandbox's disk, refreshed every one to two minutes,
        # and doesn't include the root filesystem. Memory and GPU numbers are reported
        # from inside the sandbox. Memory, disk and GPU numbers are for display only. GPU
        # numbers are read inside the sandbox with `nvidia-smi` about every 15 s, so they
        # need an image with glibc. A sandbox's last few seconds, and a sandbox that lives
        # less than about 15 s, may not be measured.
        sig do
          params(
            sandbox_id: String,
            from: Time,
            to: Time,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::Models::AI::SandboxRetrieveMetricsResponse)
        end
        def retrieve_metrics(
          # Sandbox ID (`sb-…`).
          sandbox_id,
          # Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before
          # `to`, clipped to the sandbox's lifetime.
          from: nil,
          # End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's
          # end if it has ended.
          to: nil,
          request_options: {}
        )
        end

        # Long-poll: returns as soon as the sandbox is `terminated`, or after at most 10
        # s, whichever comes first, always with `200` and the sandbox as it is then. If
        # `state` isn't `terminated` yet, call again. This is how you wait for a
        # long-running sandbox without holding one connection open.
        sig do
          params(
            sandbox_id: String,
            timeout: Integer,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::SandboxRespData)
        end
        def retrieve_wait(
          # Sandbox ID (`sb-…`).
          sandbox_id,
          # Seconds to wait. The server waits at most 10 s; larger values are clamped. `0`
          # returns at once.
          timeout: nil,
          request_options: {}
        )
        end

        # Stops the sandbox. A queued or preparing sandbox is cancelled at once. A sandbox
        # that has been placed is stopped asynchronously: its processes get `SIGTERM`,
        # then `SIGKILL` if they're still running after a grace period, and it reaches
        # `terminated` with `termination_reason: terminated_by_user` and the main
        # process's `exit_code` if it ran. The response shows the sandbox as it is now;
        # use `GET /ai/sandboxes/{sandbox_id}/wait` to see it end.
        #
        # If the sandbox already ended on its own, its own reason stays. Terminating a
        # terminated sandbox succeeds and changes nothing.
        sig do
          params(
            sandbox_id: String,
            idempotency_key: String,
            request_options: Telnyx::RequestOptions::OrHash
          ).returns(Telnyx::AI::SandboxRespData)
        end
        def terminate(
          # Sandbox ID (`sb-…`).
          sandbox_id,
          # Optional client-chosen key (e.g. a UUID, at most 255 characters) that makes the
          # call safe to retry. Within 24 h, the same key with the same request returns the
          # stored response instead of acting twice; the same key with a different request
          # fails with `idempotency_key_reused`; a request with a key that's still being
          # processed fails with `request_in_progress`.
          idempotency_key: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Telnyx::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
