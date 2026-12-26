# typed: strong

module Telnyx
  module Models
    class AIRetrieveSandboxGPUTypesResponse < Telnyx::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Telnyx::Models::AIRetrieveSandboxGPUTypesResponse,
            Telnyx::Internal::AnyHash
          )
        end

      sig do
        returns(
          T::Array[Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data]
        )
      end
      attr_accessor :data

      # Pagination metadata for page-number lists (`page[number]` / `page[size]`).
      sig { returns(Telnyx::SandboxesMeta) }
      attr_reader :meta

      sig { params(meta: Telnyx::SandboxesMeta::OrHash).void }
      attr_writer :meta

      sig do
        params(
          data:
            T::Array[
              Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::OrHash
            ],
          meta: Telnyx::SandboxesMeta::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        data:,
        # Pagination metadata for page-number lists (`page[number]` / `page[size]`).
        meta:
      )
      end

      sig do
        override.returns(
          {
            data:
              T::Array[Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data],
            meta: Telnyx::SandboxesMeta
          }
        )
      end
      def to_hash
      end

      class Data < Telnyx::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data,
              Telnyx::Internal::AnyHash
            )
          end

        # The GPU counts that can be requested as `gpu.count`, in ascending order. The
        # largest is the number of GPUs on a node of this type, so it rents the whole
        # node. Read `gpu.count` from this list rather than hard-coding it.
        sig { returns(T::Array[Integer]) }
        attr_accessor :allowed_counts

        # CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
        sig do
          returns(Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU)
        end
        attr_reader :cpu

        sig do
          params(
            cpu:
              Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU::OrHash
          ).void
        end
        attr_writer :cpu

        # Size in GiB of `/data`, the sandbox's own disk, per GPU: a sandbox of this type
        # gets `default` × its GPU count.
        sig { returns(Telnyx::IntRange) }
        attr_reader :disk_gib

        sig { params(disk_gib: Telnyx::IntRange::OrHash).void }
        attr_writer :disk_gib

        # Memory in MiB per GPU: a sandbox of this type gets `default` × its GPU count.
        sig { returns(Telnyx::IntRange) }
        attr_reader :memory_mib

        sig { params(memory_mib: Telnyx::IntRange::OrHash).void }
        attr_writer :memory_mib

        # Your organization's current price for this type, billed per second while a
        # sandbox runs. A sandbox costs `amount` × `gpu.count` per minute. Prices can
        # change, and a change applies to running sandboxes too. `null` when the price
        # isn't available right now; it doesn't mean the type is free.
        sig do
          returns(
            T.nilable(
              T::Array[
                Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price
              ]
            )
          )
        end
        attr_accessor :prices

        # Limit in GiB of the root filesystem: the image plus everything written outside
        # `/data`. It's for the whole sandbox, whatever its GPU count. Going past it ends
        # the sandbox with `disk_limit_exceeded`.
        sig { returns(Integer) }
        attr_accessor :root_disk_gib

        # GPU type, e.g. `B300`. Pass it as `gpu.type`.
        sig { returns(String) }
        attr_accessor :type

        # A GPU type you can rent; only types you can rent now are listed.
        sig do
          params(
            allowed_counts: T::Array[Integer],
            cpu:
              Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU::OrHash,
            disk_gib: Telnyx::IntRange::OrHash,
            memory_mib: Telnyx::IntRange::OrHash,
            prices:
              T.nilable(
                T::Array[
                  Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price::OrHash
                ]
              ),
            root_disk_gib: Integer,
            type: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The GPU counts that can be requested as `gpu.count`, in ascending order. The
          # largest is the number of GPUs on a node of this type, so it rents the whole
          # node. Read `gpu.count` from this list rather than hard-coding it.
          allowed_counts:,
          # CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
          cpu:,
          # Size in GiB of `/data`, the sandbox's own disk, per GPU: a sandbox of this type
          # gets `default` × its GPU count.
          disk_gib:,
          # Memory in MiB per GPU: a sandbox of this type gets `default` × its GPU count.
          memory_mib:,
          # Your organization's current price for this type, billed per second while a
          # sandbox runs. A sandbox costs `amount` × `gpu.count` per minute. Prices can
          # change, and a change applies to running sandboxes too. `null` when the price
          # isn't available right now; it doesn't mean the type is free.
          prices:,
          # Limit in GiB of the root filesystem: the image plus everything written outside
          # `/data`. It's for the whole sandbox, whatever its GPU count. Going past it ends
          # the sandbox with `disk_limit_exceeded`.
          root_disk_gib:,
          # GPU type, e.g. `B300`. Pass it as `gpu.type`.
          type:
        )
        end

        sig do
          override.returns(
            {
              allowed_counts: T::Array[Integer],
              cpu: Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU,
              disk_gib: Telnyx::IntRange,
              memory_mib: Telnyx::IntRange,
              prices:
                T.nilable(
                  T::Array[
                    Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price
                  ]
                ),
              root_disk_gib: Integer,
              type: String
            }
          )
        end
        def to_hash
        end

        class CPU < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU,
                Telnyx::Internal::AnyHash
              )
            end

          # Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
          sig { returns(Float) }
          attr_accessor :default

          # Equal to `default`.
          sig { returns(Float) }
          attr_accessor :max

          # CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
          sig { params(default: Float, max: Float).returns(T.attached_class) }
          def self.new(
            # Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
            default:,
            # Equal to `default`.
            max:
          )
          end

          sig { override.returns({ default: Float, max: Float }) }
          def to_hash
          end
        end

        class Price < Telnyx::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price,
                Telnyx::Internal::AnyHash
              )
            end

          # Price per unit, as a decimal string.
          sig { returns(String) }
          attr_accessor :amount

          # ISO 4217 currency code, e.g. `USD`.
          sig { returns(String) }
          attr_accessor :currency

          # Billing code the type is charged under, e.g. `SANDBOXES-B300-USA`.
          sig { returns(String) }
          attr_accessor :sku

          # What `amount` pays for: `gpu-minute`, one GPU for one minute.
          sig { returns(String) }
          attr_accessor :unit

          # What one unit of a type costs.
          sig do
            params(
              amount: String,
              currency: String,
              sku: String,
              unit: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Price per unit, as a decimal string.
            amount:,
            # ISO 4217 currency code, e.g. `USD`.
            currency:,
            # Billing code the type is charged under, e.g. `SANDBOXES-B300-USA`.
            sku:,
            # What `amount` pays for: `gpu-minute`, one GPU for one minute.
            unit:
          )
          end

          sig do
            override.returns(
              { amount: String, currency: String, sku: String, unit: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
