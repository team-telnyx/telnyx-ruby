# frozen_string_literal: true

module Telnyx
  module Models
    # @see Telnyx::Resources::AI#retrieve_sandbox_gpu_types
    class AIRetrieveSandboxGPUTypesResponse < Telnyx::Internal::Type::BaseModel
      # @!attribute data
      #
      #   @return [Array<Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data>]
      required :data,
               -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data] }

      # @!attribute meta
      #   Pagination metadata for page-number lists (`page[number]` / `page[size]`).
      #
      #   @return [Telnyx::Models::SandboxesMeta]
      required :meta, -> { Telnyx::SandboxesMeta }

      # @!method initialize(data:, meta:)
      #   @param data [Array<Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data>]
      #
      #   @param meta [Telnyx::Models::SandboxesMeta] Pagination metadata for page-number lists (`page[number]` / `page[size]`).

      class Data < Telnyx::Internal::Type::BaseModel
        # @!attribute allowed_counts
        #   The GPU counts that can be requested as `gpu.count`. Currently each type lists
        #   exactly one, its node's GPU count, so a sandbox rents the whole node. Read
        #   `gpu.count` from this list rather than hard-coding it.
        #
        #   @return [Array<Integer>]
        required :allowed_counts, Telnyx::Internal::Type::ArrayOf[Integer]

        # @!attribute cpu
        #   CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
        #
        #   @return [Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU]
        required :cpu, -> { Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU }

        # @!attribute disk_gib
        #   Size in GiB of `/data`, the sandbox's own disk, per GPU: a sandbox of this type
        #   gets `default` × its GPU count.
        #
        #   @return [Telnyx::Models::IntRange]
        required :disk_gib, -> { Telnyx::IntRange }

        # @!attribute memory_mib
        #   Memory in MiB per GPU: a sandbox of this type gets `default` × its GPU count.
        #
        #   @return [Telnyx::Models::IntRange]
        required :memory_mib, -> { Telnyx::IntRange }

        # @!attribute prices
        #   Prices, billed per second while running; `null` until published.
        #
        #   @return [Array<Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price>, nil]
        required :prices,
                 -> { Telnyx::Internal::Type::ArrayOf[Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price] },
                 nil?: true

        # @!attribute root_disk_gib
        #   Limit in GiB of the root filesystem: the image plus everything written outside
        #   `/data`. It's for the whole sandbox, whatever its GPU count. Going past it ends
        #   the sandbox with `disk_limit_exceeded`.
        #
        #   @return [Integer]
        required :root_disk_gib, Integer

        # @!attribute type
        #   GPU type, e.g. `B300`. Pass it as `gpu.type`.
        #
        #   @return [String]
        required :type, String

        # @!method initialize(allowed_counts:, cpu:, disk_gib:, memory_mib:, prices:, root_disk_gib:, type:)
        #   Some parameter documentations has been truncated, see
        #   {Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data} for more details.
        #
        #   A GPU type you can rent; only types you can rent now are listed. Currently a
        #   sandbox of this type gets a whole node.
        #
        #   @param allowed_counts [Array<Integer>] The GPU counts that can be requested as `gpu.count`. Currently each type lists e
        #
        #   @param cpu [Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::CPU] CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
        #
        #   @param disk_gib [Telnyx::Models::IntRange] Size in GiB of `/data`, the sandbox's own disk, per GPU: a sandbox of this type
        #
        #   @param memory_mib [Telnyx::Models::IntRange] Memory in MiB per GPU: a sandbox of this type gets `default` × its GPU count.
        #
        #   @param prices [Array<Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data::Price>, nil] Prices, billed per second while running; `null` until published.
        #
        #   @param root_disk_gib [Integer] Limit in GiB of the root filesystem: the image plus everything written outside `
        #
        #   @param type [String] GPU type, e.g. `B300`. Pass it as `gpu.type`.

        # @see Telnyx::Models::AIRetrieveSandboxGPUTypesResponse::Data#cpu
        class CPU < Telnyx::Internal::Type::BaseModel
          # @!attribute default
          #   Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
          #
          #   @return [Float]
          required :default, Float

          # @!attribute max
          #   Equal to `default`.
          #
          #   @return [Float]
          required :max, Float

          # @!method initialize(default:, max:)
          #   CPU cores per GPU: a sandbox of this type gets `default` × its GPU count.
          #
          #   @param default [Float] Per GPU: what a sandbox of this type gets, multiplied by its GPU count.
          #
          #   @param max [Float] Equal to `default`.
        end

        class Price < Telnyx::Internal::Type::BaseModel
          # @!attribute amount
          #   Price per unit, as a decimal string.
          #
          #   @return [String]
          required :amount, String

          # @!attribute currency
          #   ISO 4217 currency code, e.g. `USD`.
          #
          #   @return [String]
          required :currency, String

          # @!attribute sku
          #   Billing SKU, e.g. `sandbox.node.b300`.
          #
          #   @return [String]
          required :sku, String

          # @!attribute unit
          #   Billing unit, e.g. `node-second`.
          #
          #   @return [String]
          required :unit, String

          # @!method initialize(amount:, currency:, sku:, unit:)
          #   One billed unit.
          #
          #   @param amount [String] Price per unit, as a decimal string.
          #
          #   @param currency [String] ISO 4217 currency code, e.g. `USD`.
          #
          #   @param sku [String] Billing SKU, e.g. `sandbox.node.b300`.
          #
          #   @param unit [String] Billing unit, e.g. `node-second`.
        end
      end
    end
  end
end
