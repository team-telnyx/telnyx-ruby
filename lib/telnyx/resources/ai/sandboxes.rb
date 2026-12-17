# frozen_string_literal: true

module Telnyx
  module Resources
    class AI
      class Sandboxes
        # Run commands in a running sandbox.
        # @return [Telnyx::Resources::AI::Sandboxes::Execs]
        attr_reader :execs

        # Read, write, list and delete files inside a running sandbox.
        # @return [Telnyx::Resources::AI::Sandboxes::Files]
        attr_reader :files

        # Create, find, wait for, tag and terminate sandboxes, and close the main
        # process's stdin.
        # @return [Telnyx::Resources::AI::Sandboxes::Stdin]
        attr_reader :stdin

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxCreateParams} for more details.
        #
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
        #
        # @overload create(gpu:, image:, block_network: nil, cidr_allowlist: nil, command: nil, env: nil, idle_timeout: nil, log_bucket: nil, name: nil, queue_timeout: nil, readiness_probe: nil, secrets: nil, tags: nil, timeout: nil, workdir: nil, idempotency_key: nil, request_options: {})
        #
        # @param gpu [Telnyx::Models::AI::GPUSpec] Body param: The GPU type and a count from its `allowed_counts`, as listed by `GE
        #
        # @param image [Telnyx::Models::AI::ImageSpec] Body param: The container image to run. The image must be publicly pullable and
        #
        # @param block_network [Boolean] Body param: No network at all, not even DNS (network mode `blocked`). Can't be c
        #
        # @param cidr_allowlist [Array<String>, nil] Body param: Allow outbound traffic only to these CIDRs (network mode `allowlist`
        #
        # @param command [Array<String>, nil] Body param: Full argv to run, replacing the image's ENTRYPOINT and CMD. Omit it
        #
        # @param env [Hash{Symbol=>String}] Body param: Environment variables, on top of the image's. Names must be POSIX na
        #
        # @param idle_timeout [Integer, nil] Body param: End the sandbox (reason `idle_timeout`) after this many seconds of n
        #
        # @param log_bucket [String, nil] Body param: Your own Cloud Storage bucket for this sandbox's logs. It must exist
        #
        # @param name [String, nil] Body param: Optional name, unique among your non-terminated sandboxes (else `nam
        #
        # @param queue_timeout [Integer] Body param: How long to wait before placement, in seconds: resolving the image,
        #
        # @param readiness_probe [Telnyx::Models::AI::ReadinessProbe::TcpPortProbe, Telnyx::Models::AI::ReadinessProbe::ExecProbe, nil] Body param: How to tell the sandbox is ready; drives the `ready` field. Set exac
        #
        # @param secrets [Array<String>] Body param: Identifiers of integration secrets, each given to the sandbox as an
        #
        # @param tags [Hash{Symbol=>String}] Body param: Your own key/value labels, e.g. `{"project": "llm-ft"}`. At most 20
        #
        # @param timeout [Integer, nil] Body param: Maximum lifetime in seconds. Omitted: 300 s. `null`: no limit; the s
        #
        # @param workdir [String, nil] Body param: Absolute working directory (else `invalid_workdir`). Defaults to the
        #
        # @param idempotency_key [String] Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters) t
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRespData]
        #
        # @see Telnyx::Models::AI::SandboxCreateParams
        def create(params)
          parsed, options = Telnyx::AI::SandboxCreateParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :post,
            path: "ai/sandboxes",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::AI::SandboxRespData,
            options: options
          )
        end

        # Returns one sandbox: its `state`, `termination_reason`, `exit_code` and `ready`,
        # what was requested, and what was resolved. Poll it to follow a sandbox starting
        # up (`state: running`, `ready: true`).
        #
        # Terminated sandboxes stay readable for at least 30 days.
        #
        # @overload retrieve(sandbox_id, request_options: {})
        #
        # @param sandbox_id [String] Sandbox ID (`sb-…`).
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRespData]
        #
        # @see Telnyx::Models::AI::SandboxRetrieveParams
        def retrieve(sandbox_id, params = {})
          @client.request(
            method: :get,
            path: ["ai/sandboxes/%1$s", sandbox_id],
            model: Telnyx::AI::SandboxRespData,
            options: params[:request_options]
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxUpdateParams} for more details.
        #
        # Replaces the sandbox's whole tag set; `{}` clears it. Tags are the only thing
        # you can change after create; any other field is rejected. Works on terminated
        # sandboxes too.
        #
        # @overload update(sandbox_id, tags:, idempotency_key: nil, request_options: {})
        #
        # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
        #
        # @param tags [Hash{Symbol=>String}] Body param: Replaces the whole tag set; `{}` clears it. Your own key/value label
        #
        # @param idempotency_key [String] Header param: Optional client-chosen key (e.g. a UUID, at most 255 characters) t
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRespData]
        #
        # @see Telnyx::Models::AI::SandboxUpdateParams
        def update(sandbox_id, params)
          parsed, options = Telnyx::AI::SandboxUpdateParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key"}
          @client.request(
            method: :patch,
            path: ["ai/sandboxes/%1$s", sandbox_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Telnyx::AI::SandboxRespData,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxListParams} for more details.
        #
        # Lists your organization's sandboxes, newest first. Without `state`, only
        # non-terminated sandboxes are listed; add `state=terminated` for finished ones.
        # Filter by exact `name`, or by tags with `tag[<key>]=<value>`; every given tag
        # must match.
        #
        # Terminated sandboxes stay readable for at least 30 days.
        #
        # @overload list(name: nil, page_number: nil, page_size: nil, state: nil, tag: nil, request_options: {})
        #
        # @param name [String] Exact sandbox name.
        #
        # @param page_number [Integer] Page number (1-based).
        #
        # @param page_size [Integer] Number of items per page (max 100).
        #
        # @param state [Array<Symbol, Telnyx::Models::AI::SandboxState>] One or more states (repeat the parameter). Without it, only non-terminated sandb
        #
        # @param tag [Hash{Symbol=>String}] Filter by tags: `tag[<key>]=<value>`, repeatable; every given tag must match.
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Internal::DefaultFlatPagination<Telnyx::Models::AI::Sandbox>]
        #
        # @see Telnyx::Models::AI::SandboxListParams
        def list(params = {})
          parsed, options = Telnyx::AI::SandboxListParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "ai/sandboxes",
            query: query.transform_keys(page_number: "page[number]", page_size: "page[size]"),
            page: Telnyx::Internal::DefaultFlatPagination,
            model: Telnyx::AI::Sandbox,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxRetrieveLogsParams} for more details.
        #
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
        #
        # @overload retrieve_logs(sandbox_id, follow: nil, page_after: nil, page_size: nil, stream: nil, last_event_id: nil, request_options: {})
        #
        # @param sandbox_id [String] Path param: Sandbox ID (`sb-…`).
        #
        # @param follow [Boolean] Query param: `false`: one page of stored output as JSON. `true`: a Server-Sent E
        #
        # @param page_after [String] Query param: Continue after this position (`meta.next_page_after`, or an event `
        #
        # @param page_size [Integer] Query param: Entries per page (max 100); `follow=false` only.
        #
        # @param stream [Symbol, Telnyx::Models::AI::LogStream] Query param: Only `stdout` or only `stderr` (and the gaps that touch it), with e
        #
        # @param last_event_id [String] Header param: SSE resume: the last event `id` received. Same as `page[after]`, w
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRetrieveLogsResponse]
        #
        # @see Telnyx::Models::AI::SandboxRetrieveLogsParams
        def retrieve_logs(sandbox_id, params = {})
          query_params = [:follow, :page_after, :page_size, :stream]
          parsed, options = Telnyx::AI::SandboxRetrieveLogsParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :get,
            path: ["ai/sandboxes/%1$s/logs", sandbox_id],
            query: query.transform_keys(page_after: "page[after]", page_size: "page[size]"),
            headers: parsed.except(*query_params).transform_keys(last_event_id: "last-event-id"),
            model: Telnyx::Models::AI::SandboxRetrieveLogsResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxRetrieveMetricsParams} for more details.
        #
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
        #
        # @overload retrieve_metrics(sandbox_id, from: nil, to: nil, request_options: {})
        #
        # @param sandbox_id [String] Sandbox ID (`sb-…`).
        #
        # @param from [Time] Start of the range (RFC 3339, with a UTC offset). Default: 60 minutes before `to
        #
        # @param to [Time] End of the range (RFC 3339, with a UTC offset). Default: now, or the sandbox's e
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRetrieveMetricsResponse]
        #
        # @see Telnyx::Models::AI::SandboxRetrieveMetricsParams
        def retrieve_metrics(sandbox_id, params = {})
          parsed, options = Telnyx::AI::SandboxRetrieveMetricsParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["ai/sandboxes/%1$s/metrics", sandbox_id],
            query: query,
            model: Telnyx::Models::AI::SandboxRetrieveMetricsResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxRetrieveWaitParams} for more details.
        #
        # Long-poll: returns as soon as the sandbox is `terminated`, or after at most 10
        # s, whichever comes first, always with `200` and the sandbox as it is then. If
        # `state` isn't `terminated` yet, call again. This is how you wait for a
        # long-running sandbox without holding one connection open.
        #
        # @overload retrieve_wait(sandbox_id, timeout: nil, request_options: {})
        #
        # @param sandbox_id [String] Sandbox ID (`sb-…`).
        #
        # @param timeout [Integer] Seconds to wait. The server waits at most 10 s; larger values are clamped. `0` r
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRespData]
        #
        # @see Telnyx::Models::AI::SandboxRetrieveWaitParams
        def retrieve_wait(sandbox_id, params = {})
          parsed, options = Telnyx::AI::SandboxRetrieveWaitParams.dump_request(params)
          query = Telnyx::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["ai/sandboxes/%1$s/wait", sandbox_id],
            query: query,
            model: Telnyx::AI::SandboxRespData,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Telnyx::Models::AI::SandboxTerminateParams} for more details.
        #
        # Stops the sandbox. A queued or preparing sandbox is cancelled at once. A sandbox
        # that has been placed is stopped asynchronously: its processes get `SIGTERM`,
        # then `SIGKILL` if they're still running after a grace period, and it reaches
        # `terminated` with `termination_reason: terminated_by_user` and the main
        # process's `exit_code` if it ran. The response shows the sandbox as it is now;
        # use `GET /ai/sandboxes/{sandbox_id}/wait` to see it end.
        #
        # If the sandbox already ended on its own, its own reason stays. Terminating a
        # terminated sandbox succeeds and changes nothing.
        #
        # @overload terminate(sandbox_id, idempotency_key: nil, request_options: {})
        #
        # @param sandbox_id [String] Sandbox ID (`sb-…`).
        #
        # @param idempotency_key [String] Optional client-chosen key (e.g. a UUID, at most 255 characters) that makes the
        #
        # @param request_options [Telnyx::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Telnyx::Models::AI::SandboxRespData]
        #
        # @see Telnyx::Models::AI::SandboxTerminateParams
        def terminate(sandbox_id, params = {})
          parsed, options = Telnyx::AI::SandboxTerminateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["ai/sandboxes/%1$s/terminate", sandbox_id],
            headers: parsed.transform_keys(idempotency_key: "idempotency-key"),
            model: Telnyx::AI::SandboxRespData,
            options: options
          )
        end

        # @api private
        #
        # @param client [Telnyx::Client]
        def initialize(client:)
          @client = client
          @execs = Telnyx::Resources::AI::Sandboxes::Execs.new(client: client)
          @files = Telnyx::Resources::AI::Sandboxes::Files.new(client: client)
          @stdin = Telnyx::Resources::AI::Sandboxes::Stdin.new(client: client)
        end
      end
    end
  end
end
