# typed: strong

module Telnyx
  module Models
    module AI
      class SandboxRetrieveMetricsResponse < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::AI::SandboxRetrieveMetricsResponse,
              Telnyx::Internal::AnyHash
            )
          end

        # Latest values plus the per-minute series for the requested range.
        sig do
          returns(Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data)
        end
        attr_reader :data

        sig do
          params(
            data:
              Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::OrHash
          ).void
        end
        attr_writer :data

        sig do
          params(
            data:
              Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Latest values plus the per-minute series for the requested range.
          data:
        )
        end

        sig do
          override.returns(
            { data: Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data }
          )
        end
        def to_hash
        end

        class Data < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data,
                Telnyx::Internal::AnyHash
              )
            end

          # Start of the range.
          sig { returns(Time) }
          attr_accessor :from

          # The most recent sample (taken every 15 s).
          sig do
            returns(
              T.nilable(
                Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest
              )
            )
          end
          attr_reader :latest

          sig do
            params(
              latest:
                T.nilable(
                  Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::OrHash
                )
            ).void
          end
          attr_writer :latest

          # The sandbox.
          sig { returns(String) }
          attr_accessor :sandbox_id

          # Per-minute samples in the range; empty when none are stored.
          sig do
            returns(
              T::Array[
                Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series
              ]
            )
          end
          attr_accessor :series

          # Series resolution in seconds (always 60).
          sig { returns(Integer) }
          attr_accessor :step_seconds

          # End of the range.
          sig { returns(Time) }
          attr_accessor :to

          # Latest values plus the per-minute series for the requested range.
          sig do
            params(
              from: Time,
              latest:
                T.nilable(
                  Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::OrHash
                ),
              sandbox_id: String,
              series:
                T::Array[
                  Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::OrHash
                ],
              step_seconds: Integer,
              to: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # Start of the range.
            from:,
            # The most recent sample (taken every 15 s).
            latest:,
            # The sandbox.
            sandbox_id:,
            # Per-minute samples in the range; empty when none are stored.
            series:,
            # Series resolution in seconds (always 60).
            step_seconds:,
            # End of the range.
            to:
          )
          end

          sig do
            override.returns(
              {
                from: Time,
                latest:
                  T.nilable(
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest
                  ),
                sandbox_id: String,
                series:
                  T::Array[
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series
                  ],
                step_seconds: Integer,
                to: Time
              }
            )
          end
          def to_hash
          end

          class Latest < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest,
                  Telnyx::Internal::AnyHash
                )
              end

            # Host-measured (trusted). Average since the previous sample (usually about 15 s
            # earlier; for the first, since the sandbox started), in cores: CPU used by the
            # whole sandbox VM, its virtualization overhead included, so a busy sandbox can
            # read above its `cpu`, by up to 1 core. `null` when not reported for this period.
            sig { returns(T.nilable(Float)) }
            attr_accessor :cpu_cores

            # Bytes used on `/data`, the sandbox's disk, measured outside the sandbox every
            # one to two minutes; for display only. It doesn't include the root filesystem.
            # `null` when not measured.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :disk_bytes

            # One entry per GPU, ordered by `index`; `null` when not reported for this period
            # (for example, sandboxes started before GPU metrics, or images without glibc).
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU
                  ]
                )
              )
            end
            attr_accessor :gpus

            # Guest-reported, display only. Memory used inside the sandbox: its processes,
            # page cache in active use, and what it keeps in memory, such as files in
            # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Bytes,
            # at the latest sample. `null` when not reported for this period.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :mem_bytes

            # Host-measured (trusted). Bytes received by the sandbox since the previous sample
            # (usually about 15 s earlier; for the first, since the sandbox started). `null`
            # when not reported.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :net_rx_bytes

            # Host-measured (trusted). Bytes sent from the sandbox since the previous sample
            # (usually about 15 s earlier; for the first, since the sandbox started). `null`
            # when not reported.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :net_tx_bytes

            # When the latest sample was taken. Each value in `latest` is from within a minute
            # of it, except `disk_bytes`, which is refreshed every one to two minutes and
            # shown for up to four, and `gpus`; both may be newer than `ts`.
            sig { returns(Time) }
            attr_accessor :ts

            # The most recent sample (taken every 15 s).
            sig do
              params(
                cpu_cores: T.nilable(Float),
                disk_bytes: T.nilable(Integer),
                gpus:
                  T.nilable(
                    T::Array[
                      Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU::OrHash
                    ]
                  ),
                mem_bytes: T.nilable(Integer),
                net_rx_bytes: T.nilable(Integer),
                net_tx_bytes: T.nilable(Integer),
                ts: Time
              ).returns(T.attached_class)
            end
            def self.new(
              # Host-measured (trusted). Average since the previous sample (usually about 15 s
              # earlier; for the first, since the sandbox started), in cores: CPU used by the
              # whole sandbox VM, its virtualization overhead included, so a busy sandbox can
              # read above its `cpu`, by up to 1 core. `null` when not reported for this period.
              cpu_cores:,
              # Bytes used on `/data`, the sandbox's disk, measured outside the sandbox every
              # one to two minutes; for display only. It doesn't include the root filesystem.
              # `null` when not measured.
              disk_bytes:,
              # One entry per GPU, ordered by `index`; `null` when not reported for this period
              # (for example, sandboxes started before GPU metrics, or images without glibc).
              gpus:,
              # Guest-reported, display only. Memory used inside the sandbox: its processes,
              # page cache in active use, and what it keeps in memory, such as files in
              # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Bytes,
              # at the latest sample. `null` when not reported for this period.
              mem_bytes:,
              # Host-measured (trusted). Bytes received by the sandbox since the previous sample
              # (usually about 15 s earlier; for the first, since the sandbox started). `null`
              # when not reported.
              net_rx_bytes:,
              # Host-measured (trusted). Bytes sent from the sandbox since the previous sample
              # (usually about 15 s earlier; for the first, since the sandbox started). `null`
              # when not reported.
              net_tx_bytes:,
              # When the latest sample was taken. Each value in `latest` is from within a minute
              # of it, except `disk_bytes`, which is refreshed every one to two minutes and
              # shown for up to four, and `gpus`; both may be newer than `ts`.
              ts:
            )
            end

            sig do
              override.returns(
                {
                  cpu_cores: T.nilable(Float),
                  disk_bytes: T.nilable(Integer),
                  gpus:
                    T.nilable(
                      T::Array[
                        Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU
                      ]
                    ),
                  mem_bytes: T.nilable(Integer),
                  net_rx_bytes: T.nilable(Integer),
                  net_tx_bytes: T.nilable(Integer),
                  ts: Time
                }
              )
            end
            def to_hash
            end

            class GPU < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Latest::GPU,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The GPU's number as `nvidia-smi` shows it inside the sandbox.
              sig { returns(Integer) }
              attr_accessor :index

              # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              # driver's own allocations included), bytes, measured in MiB. `null` when not
              # reported.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :mem_bytes

              # Guest-reported, display only. Share of time a kernel was running on the GPU,
              # percent, averaged over the GPU driver's recent samples before the reading; not
              # how many of the GPU's cores were busy. `null` when not reported.
              sig { returns(T.nilable(Float)) }
              attr_accessor :util

              # One GPU in the latest sample.
              sig do
                params(
                  index: Integer,
                  mem_bytes: T.nilable(Integer),
                  util: T.nilable(Float)
                ).returns(T.attached_class)
              end
              def self.new(
                # The GPU's number as `nvidia-smi` shows it inside the sandbox.
                index:,
                # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
                # driver's own allocations included), bytes, measured in MiB. `null` when not
                # reported.
                mem_bytes:,
                # Guest-reported, display only. Share of time a kernel was running on the GPU,
                # percent, averaged over the GPU driver's recent samples before the reading; not
                # how many of the GPU's cores were busy. `null` when not reported.
                util:
              )
              end

              sig do
                override.returns(
                  {
                    index: Integer,
                    mem_bytes: T.nilable(Integer),
                    util: T.nilable(Float)
                  }
                )
              end
              def to_hash
              end
            end
          end

          class Series < Telnyx::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series,
                  Telnyx::Internal::AnyHash
                )
              end

            # Host-measured (trusted). Average over the minute, in cores: CPU used by the
            # whole sandbox VM, its virtualization overhead included, so a busy sandbox can
            # read above its `cpu`, by up to 1 core. `null` when not reported for this period.
            sig { returns(T.nilable(Float)) }
            attr_accessor :cpu_cores_avg

            # Host-measured (trusted). Peak in the minute: the busiest interval between two
            # samples (about 15 s), in cores: CPU used by the whole sandbox VM, its
            # virtualization overhead included, so a busy sandbox can read above its `cpu`, by
            # up to 1 core. `null` when not reported for this period.
            sig { returns(T.nilable(Float)) }
            attr_accessor :cpu_cores_max

            # Bytes used on `/data` at the minute's last measurement. `null` when not measured
            # in that minute.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :disk_bytes

            # One entry per GPU, ordered by `index`; `null` when not reported for this period
            # (for example, sandboxes started before GPU metrics, or images without glibc).
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU
                  ]
                )
              )
            end
            attr_accessor :gpus

            # Guest-reported, display only. Memory used inside the sandbox: its processes,
            # page cache in active use, and what it keeps in memory, such as files in
            # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Average
            # of the minute's samples (about every 15 s), bytes. `null` when not reported for
            # this period.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :mem_bytes_avg

            # Guest-reported, display only. Memory used inside the sandbox: its processes,
            # page cache in active use, and what it keeps in memory, such as files in
            # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Highest
            # of the minute's samples, bytes. `null` when not reported for this period.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :mem_bytes_max

            # Host-measured (trusted). Bytes received by the sandbox in the minute. After a
            # gap in measurement, the gap's bytes are in the first minute measured after it.
            # `null` when not reported.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :net_rx_bytes

            # Host-measured (trusted). Bytes sent from the sandbox in the minute. After a gap
            # in measurement, the gap's bytes are in the first minute measured after it.
            # `null` when not reported.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :net_tx_bytes

            # Start of the minute.
            sig { returns(Time) }
            attr_accessor :ts

            # One minute of usage.
            sig do
              params(
                cpu_cores_avg: T.nilable(Float),
                cpu_cores_max: T.nilable(Float),
                disk_bytes: T.nilable(Integer),
                gpus:
                  T.nilable(
                    T::Array[
                      Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU::OrHash
                    ]
                  ),
                mem_bytes_avg: T.nilable(Integer),
                mem_bytes_max: T.nilable(Integer),
                net_rx_bytes: T.nilable(Integer),
                net_tx_bytes: T.nilable(Integer),
                ts: Time
              ).returns(T.attached_class)
            end
            def self.new(
              # Host-measured (trusted). Average over the minute, in cores: CPU used by the
              # whole sandbox VM, its virtualization overhead included, so a busy sandbox can
              # read above its `cpu`, by up to 1 core. `null` when not reported for this period.
              cpu_cores_avg:,
              # Host-measured (trusted). Peak in the minute: the busiest interval between two
              # samples (about 15 s), in cores: CPU used by the whole sandbox VM, its
              # virtualization overhead included, so a busy sandbox can read above its `cpu`, by
              # up to 1 core. `null` when not reported for this period.
              cpu_cores_max:,
              # Bytes used on `/data` at the minute's last measurement. `null` when not measured
              # in that minute.
              disk_bytes:,
              # One entry per GPU, ordered by `index`; `null` when not reported for this period
              # (for example, sandboxes started before GPU metrics, or images without glibc).
              gpus:,
              # Guest-reported, display only. Memory used inside the sandbox: its processes,
              # page cache in active use, and what it keeps in memory, such as files in
              # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Average
              # of the minute's samples (about every 15 s), bytes. `null` when not reported for
              # this period.
              mem_bytes_avg:,
              # Guest-reported, display only. Memory used inside the sandbox: its processes,
              # page cache in active use, and what it keeps in memory, such as files in
              # `/dev/shm` and the kept output of its execs. Not the sandbox VM's total. Highest
              # of the minute's samples, bytes. `null` when not reported for this period.
              mem_bytes_max:,
              # Host-measured (trusted). Bytes received by the sandbox in the minute. After a
              # gap in measurement, the gap's bytes are in the first minute measured after it.
              # `null` when not reported.
              net_rx_bytes:,
              # Host-measured (trusted). Bytes sent from the sandbox in the minute. After a gap
              # in measurement, the gap's bytes are in the first minute measured after it.
              # `null` when not reported.
              net_tx_bytes:,
              # Start of the minute.
              ts:
            )
            end

            sig do
              override.returns(
                {
                  cpu_cores_avg: T.nilable(Float),
                  cpu_cores_max: T.nilable(Float),
                  disk_bytes: T.nilable(Integer),
                  gpus:
                    T.nilable(
                      T::Array[
                        Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU
                      ]
                    ),
                  mem_bytes_avg: T.nilable(Integer),
                  mem_bytes_max: T.nilable(Integer),
                  net_rx_bytes: T.nilable(Integer),
                  net_tx_bytes: T.nilable(Integer),
                  ts: Time
                }
              )
            end
            def to_hash
            end

            class GPU < Telnyx::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Telnyx::Models::AI::SandboxRetrieveMetricsResponse::Data::Series::GPU,
                    Telnyx::Internal::AnyHash
                  )
                end

              # The GPU's number as `nvidia-smi` shows it inside the sandbox.
              sig { returns(Integer) }
              attr_accessor :index

              # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              # driver's own allocations included), measured in MiB. Average of the minute's
              # readings, bytes. `null` when not reported for this period.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :mem_bytes

              # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
              # driver's own allocations included), measured in MiB. Highest of the minute's
              # readings, bytes. `null` when not reported for this period.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :mem_bytes_max

              # Guest-reported, display only. Share of time a kernel was running on the GPU,
              # percent, averaged over the GPU driver's recent samples before each reading; not
              # how many of the GPU's cores were busy. Average of the minute's readings (about
              # every 15 s), percent. `null` when not reported for this period.
              sig { returns(T.nilable(Float)) }
              attr_accessor :util_avg

              # Guest-reported, display only. Share of time a kernel was running on the GPU,
              # percent, averaged over the GPU driver's recent samples before each reading; not
              # how many of the GPU's cores were busy. The minute's busiest reading, percent.
              # `null` when not reported for this period.
              sig { returns(T.nilable(Float)) }
              attr_accessor :util_max

              # One GPU in a per-minute sample.
              sig do
                params(
                  index: Integer,
                  mem_bytes: T.nilable(Integer),
                  mem_bytes_max: T.nilable(Integer),
                  util_avg: T.nilable(Float),
                  util_max: T.nilable(Float)
                ).returns(T.attached_class)
              end
              def self.new(
                # The GPU's number as `nvidia-smi` shows it inside the sandbox.
                index:,
                # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
                # driver's own allocations included), measured in MiB. Average of the minute's
                # readings, bytes. `null` when not reported for this period.
                mem_bytes:,
                # Guest-reported, display only. GPU memory in use, as `nvidia-smi` reports it (the
                # driver's own allocations included), measured in MiB. Highest of the minute's
                # readings, bytes. `null` when not reported for this period.
                mem_bytes_max:,
                # Guest-reported, display only. Share of time a kernel was running on the GPU,
                # percent, averaged over the GPU driver's recent samples before each reading; not
                # how many of the GPU's cores were busy. Average of the minute's readings (about
                # every 15 s), percent. `null` when not reported for this period.
                util_avg:,
                # Guest-reported, display only. Share of time a kernel was running on the GPU,
                # percent, averaged over the GPU driver's recent samples before each reading; not
                # how many of the GPU's cores were busy. The minute's busiest reading, percent.
                # `null` when not reported for this period.
                util_max:
              )
              end

              sig do
                override.returns(
                  {
                    index: Integer,
                    mem_bytes: T.nilable(Integer),
                    mem_bytes_max: T.nilable(Integer),
                    util_avg: T.nilable(Float),
                    util_max: T.nilable(Float)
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
  end
end
