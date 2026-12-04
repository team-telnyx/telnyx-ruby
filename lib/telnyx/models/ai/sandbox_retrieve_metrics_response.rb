# frozen_string_literal: true

module Telnyx
  module Models
    module AI
      # @see Telnyx::Resources::AI::Sandboxes#retrieve_metrics
      class SandboxRetrieveMetricsResponse < Telnyx::Internal::Type::BaseModel
        # @!attribute data
        #   Latest values plus the per-minute series for the requested range.
        #
        #   @return [Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data]
        required :data, -> { Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data }

        # @!method initialize(data:)
        #   @param data [Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data] Latest values plus the per-minute series for the requested range.

        # @see Telnyx::Models::AI::SandboxRetrieveMetricsResponse#data
        class Data < Telnyx::Internal::Type::BaseModel
          # @!attribute from
          #   Start of the range.
          #
          #   @return [Time]
          required :from, Time

          # @!attribute latest
          #   The most recent sample (taken every 15 s).
          #
          #   @return [Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest, nil]
          required :latest, -> { Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest }, nil?: true

          # @!attribute sandbox_id
          #   The sandbox.
          #
          #   @return [String]
          required :sandbox_id, String

          # @!attribute series
          #   Per-minute samples in the range; empty when none are stored.
          #
          #   @return [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series>]
          required :series,
                   -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series] }

          # @!attribute step_seconds
          #   Series resolution in seconds (always 60).
          #
          #   @return [Integer]
          required :step_seconds, Integer

          # @!attribute to
          #   End of the range.
          #
          #   @return [Time]
          required :to, Time

          # @!method initialize(from:, latest:, sandbox_id:, series:, step_seconds:, to:)
          #   Latest values plus the per-minute series for the requested range.
          #
          #   @param from [Time] Start of the range.
          #
          #   @param latest [Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest, nil] The most recent sample (taken every 15 s).
          #
          #   @param sandbox_id [String] The sandbox.
          #
          #   @param series [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series>] Per-minute samples in the range; empty when none are stored.
          #
          #   @param step_seconds [Integer] Series resolution in seconds (always 60).
          #
          #   @param to [Time] End of the range.

          # @see Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data#latest
          class Latest < Telnyx::Internal::Type::BaseModel
            # @!attribute cpu_cores
            #   Host-measured (trusted). Average since the previous sample (usually about 15 s
            #   earlier; for the first, since the sandbox started), in cores: CPU used by the
            #   whole sandbox VM, its virtualization overhead included, so a busy sandbox can
            #   read above its `cpu`, by up to 1 core. `null` when not reported for this period.
            #
            #   @return [Float, nil]
            required :cpu_cores, Float, nil?: true

            # @!attribute disk_bytes
            #   Bytes used on `/data`, the sandbox's disk, measured outside the sandbox every
            #   one to two minutes; for display only. It doesn't include the root filesystem.
            #   `null` when not measured.
            #
            #   @return [Integer, nil]
            required :disk_bytes, Integer, nil?: true

            # @!attribute gpus
            #   One entry per GPU, ordered by `index`; `null` when not reported for this period
            #   (for example, sandboxes started before GPU metrics, or images without glibc).
            #
            #   @return [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU>, nil]
            required :gpus,
                     -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU] },
                     nil?: true

            # @!attribute mem_bytes
            #   Guest-reported, display only. Memory used inside the sandbox: its processes,
            #   page cache in active use, and what it keeps in memory, such as files in
            #   `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Bytes,
            #   at the latest sample. `null` when not reported for this period.
            #
            #   @return [Integer, nil]
            required :mem_bytes, Integer, nil?: true

            # @!attribute net_rx_bytes
            #   Host-measured (trusted). Bytes received by the sandbox since the previous sample
            #   (usually about 15 s earlier; for the first, since the sandbox started). `null`
            #   when not reported.
            #
            #   @return [Integer, nil]
            required :net_rx_bytes, Integer, nil?: true

            # @!attribute net_tx_bytes
            #   Host-measured (trusted). Bytes sent from the sandbox since the previous sample
            #   (usually about 15 s earlier; for the first, since the sandbox started). `null`
            #   when not reported.
            #
            #   @return [Integer, nil]
            required :net_tx_bytes, Integer, nil?: true

            # @!attribute ts
            #   When the latest sample was taken. Each value in `latest` is from within a minute
            #   of it, except `disk_bytes`, which is refreshed every one to two minutes and
            #   shown for up to four, and `gpus`; both may be newer than `ts`.
            #
            #   @return [Time]
            required :ts, Time

            # @!method initialize(cpu_cores:, disk_bytes:, gpus:, mem_bytes:, net_rx_bytes:, net_tx_bytes:, ts:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest} for more
            #   details.
            #
            #   The most recent sample (taken every 15 s).
            #
            #   @param cpu_cores [Float, nil] Host-measured (trusted). Average since the previous sample (usually about 15 s e
            #
            #   @param disk_bytes [Integer, nil] Bytes used on `/data`, the sandbox's disk, measured outside the sandbox every on
            #
            #   @param gpus [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU>, nil] One entry per GPU, ordered by `index`; `null` when not reported for this period
            #
            #   @param mem_bytes [Integer, nil] Guest-reported, display only. Memory used inside the sandbox: its processes, pag
            #
            #   @param net_rx_bytes [Integer, nil] Host-measured (trusted). Bytes received by the sandbox since the previous sample
            #
            #   @param net_tx_bytes [Integer, nil] Host-measured (trusted). Bytes sent from the sandbox since the previous sample (
            #
            #   @param ts [Time] When the latest sample was taken. Each value in `latest` is from within a minute

            class GPU < Telnyx::Internal::Type::BaseModel
              # @!attribute index
              #   The GPU's number as `nvidia-smi` shows it inside the sandbox.
              #
              #   @return [Integer]
              required :index, Integer

              # @!attribute mem_bytes
              #   Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #   driver's own allocations included), bytes, measured in MiB. `null` when not
              #   reported.
              #
              #   @return [Integer, nil]
              required :mem_bytes, Integer, nil?: true

              # @!attribute util
              #   Guest-reported, display only. Share of time a kernel was running on the GPU,
              #   percent, averaged over the GPU driver's recent samples before the reading; not
              #   how many of the GPU's cores were busy. `null` when not reported.
              #
              #   @return [Float, nil]
              required :util, Float, nil?: true

              # @!method initialize(index:, mem_bytes:, util:)
              #   Some parameter documentations has been truncated, see
              #   {Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU} for more
              #   details.
              #
              #   One GPU in the latest sample.
              #
              #   @param index [Integer] The GPU's number as `nvidia-smi` shows it inside the sandbox.
              #
              #   @param mem_bytes [Integer, nil] Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #
              #   @param util [Float, nil] Guest-reported, display only. Share of time a kernel was running on the GPU, per
            end
          end

          class Series < Telnyx::Internal::Type::BaseModel
            # @!attribute cpu_cores_avg
            #   Host-measured (trusted). Average over the minute, in cores: CPU used by the
            #   whole sandbox VM, its virtualization overhead included, so a busy sandbox can
            #   read above its `cpu`, by up to 1 core. `null` when not reported for this period.
            #
            #   @return [Float, nil]
            required :cpu_cores_avg, Float, nil?: true

            # @!attribute cpu_cores_max
            #   Host-measured (trusted). Peak in the minute: the busiest interval between two
            #   samples (about 15 s), in cores: CPU used by the whole sandbox VM, its
            #   virtualization overhead included, so a busy sandbox can read above its `cpu`, by
            #   up to 1 core. `null` when not reported for this period.
            #
            #   @return [Float, nil]
            required :cpu_cores_max, Float, nil?: true

            # @!attribute disk_bytes
            #   Bytes used on `/data` at the minute's last measurement. `null` when not measured
            #   in that minute.
            #
            #   @return [Integer, nil]
            required :disk_bytes, Integer, nil?: true

            # @!attribute gpus
            #   One entry per GPU, ordered by `index`; `null` when not reported for this period
            #   (for example, sandboxes started before GPU metrics, or images without glibc).
            #
            #   @return [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU>, nil]
            required :gpus,
                     -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU] },
                     nil?: true

            # @!attribute mem_bytes_avg
            #   Guest-reported, display only. Memory used inside the sandbox: its processes,
            #   page cache in active use, and what it keeps in memory, such as files in
            #   `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Average
            #   of the minute's samples (about every 15 s), bytes. `null` when not reported for
            #   this period.
            #
            #   @return [Integer, nil]
            required :mem_bytes_avg, Integer, nil?: true

            # @!attribute mem_bytes_max
            #   Guest-reported, display only. Memory used inside the sandbox: its processes,
            #   page cache in active use, and what it keeps in memory, such as files in
            #   `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Highest
            #   of the minute's samples, bytes. `null` when not reported for this period.
            #
            #   @return [Integer, nil]
            required :mem_bytes_max, Integer, nil?: true

            # @!attribute net_rx_bytes
            #   Host-measured (trusted). Bytes received by the sandbox in the minute. After a
            #   gap in measurement, the gap's bytes are in the first minute measured after it.
            #   `null` when not reported.
            #
            #   @return [Integer, nil]
            required :net_rx_bytes, Integer, nil?: true

            # @!attribute net_tx_bytes
            #   Host-measured (trusted). Bytes sent from the sandbox in the minute. After a gap
            #   in measurement, the gap's bytes are in the first minute measured after it.
            #   `null` when not reported.
            #
            #   @return [Integer, nil]
            required :net_tx_bytes, Integer, nil?: true

            # @!attribute ts
            #   Start of the minute.
            #
            #   @return [Time]
            required :ts, Time

            # @!method initialize(cpu_cores_avg:, cpu_cores_max:, disk_bytes:, gpus:, mem_bytes_avg:, mem_bytes_max:, net_rx_bytes:, net_tx_bytes:, ts:)
            #   Some parameter documentations has been truncated, see
            #   {Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series} for more
            #   details.
            #
            #   One minute of usage.
            #
            #   @param cpu_cores_avg [Float, nil] Host-measured (trusted). Average over the minute, in cores: CPU used by the whol
            #
            #   @param cpu_cores_max [Float, nil] Host-measured (trusted). Peak in the minute: the busiest interval between two sa
            #
            #   @param disk_bytes [Integer, nil] Bytes used on `/data` at the minute's last measurement. `null` when not measured
            #
            #   @param gpus [Array<Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU>, nil] One entry per GPU, ordered by `index`; `null` when not reported for this period
            #
            #   @param mem_bytes_avg [Integer, nil] Guest-reported, display only. Memory used inside the sandbox: its processes, pag
            #
            #   @param mem_bytes_max [Integer, nil] Guest-reported, display only. Memory used inside the sandbox: its processes, pag
            #
            #   @param net_rx_bytes [Integer, nil] Host-measured (trusted). Bytes received by the sandbox in the minute. After a ga
            #
            #   @param net_tx_bytes [Integer, nil] Host-measured (trusted). Bytes sent from the sandbox in the minute. After a gap
            #
            #   @param ts [Time] Start of the minute.

            class GPU < Telnyx::Internal::Type::BaseModel
              # @!attribute index
              #   The GPU's number as `nvidia-smi` shows it inside the sandbox.
              #
              #   @return [Integer]
              required :index, Integer

              # @!attribute mem_bytes
              #   Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #   driver's own allocations included), measured in MiB. Average of the minute's
              #   readings, bytes. `null` when not reported for this period.
              #
              #   @return [Integer, nil]
              required :mem_bytes, Integer, nil?: true

              # @!attribute mem_bytes_max
              #   Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #   driver's own allocations included), measured in MiB. Highest of the minute's
              #   readings, bytes. `null` when not reported for this period.
              #
              #   @return [Integer, nil]
              required :mem_bytes_max, Integer, nil?: true

              # @!attribute util_avg
              #   Guest-reported, display only. Share of time a kernel was running on the GPU,
              #   percent, averaged over the GPU driver's recent samples before each reading; not
              #   how many of the GPU's cores were busy. Average of the minute's readings (about
              #   every 15 s), percent. `null` when not reported for this period.
              #
              #   @return [Float, nil]
              required :util_avg, Float, nil?: true

              # @!attribute util_max
              #   Guest-reported, display only. Share of time a kernel was running on the GPU,
              #   percent, averaged over the GPU driver's recent samples before each reading; not
              #   how many of the GPU's cores were busy. The minute's busiest reading, percent.
              #   `null` when not reported for this period.
              #
              #   @return [Float, nil]
              required :util_max, Float, nil?: true

              # @!method initialize(index:, mem_bytes:, mem_bytes_max:, util_avg:, util_max:)
              #   Some parameter documentations has been truncated, see
              #   {Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU} for more
              #   details.
              #
              #   One GPU in a per-minute sample.
              #
              #   @param index [Integer] The GPU's number as `nvidia-smi` shows it inside the sandbox.
              #
              #   @param mem_bytes [Integer, nil] Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #
              #   @param mem_bytes_max [Integer, nil] Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              #
              #   @param util_avg [Float, nil] Guest-reported, display only. Share of time a kernel was running on the GPU, per
              #
              #   @param util_max [Float, nil] Guest-reported, display only. Share of time a kernel was running on the GPU, per
            end
          end
        end
      end
    end
  end
end
